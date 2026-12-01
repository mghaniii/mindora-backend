import bcrypt from 'bcrypt';
import pool from '../config/database.js';
import {
  createUser,
  findUserByEmail,
  findUserByEmailWithPassword,
  findUserById,
  findUserByIdWithPassword,
  updateUserPassword,
} from '../models/user.model.js';
import {
  createPasswordReset,
  deletePasswordResetsForUser,
  resetPasswordWithToken,
} from '../models/password-reset.model.js';
import { sendPasswordResetEmail } from '../services/mail.service.js';
import { signToken } from '../utils/jwtHelper.js';
import { toUserDTO } from '../utils/userDto.js';
import { httpError, isDuplicateKeyError } from '../utils/activityValidation.js';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const DUMMY_PASSWORD_HASH = '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy';
const normalizeEmail = (email) => String(email || '').trim().toLowerCase();
const validatePassword = (password) => {
  if (password.length < 8 || password.length > 72) {
    throw httpError(400, 'Password harus berisi 8-72 karakter.');
  }
};

const issueSession = (user) => ({
  token: signToken({ id: Number(user.id), tokenVersion: Number(user.token_version) }),
  user: toUserDTO(user),
});

export const register = async (req, res, next) => {
  try {
    const name = String(req.body?.name || '').trim().replace(/\s+/g, ' ');
    const email = normalizeEmail(req.body?.email);
    const password = String(req.body?.password || '');

    if (!name || name.length > 80) {
      return res.status(400).json({ success: false, field: 'name', message: 'Nama harus berisi 1-80 karakter.' });
    }
    if (!EMAIL_PATTERN.test(email) || email.length > 160) {
      return res.status(400).json({ success: false, field: 'email', message: 'Format email tidak valid.' });
    }
    validatePassword(password);

    const existing = await findUserByEmail(email);
    if (existing) {
      return res.status(409).json({ success: false, field: 'email', message: 'Email ini sudah terdaftar. Silakan masuk.' });
    }

    const passwordHash = await bcrypt.hash(password, 10);
    const userId = await createUser({ name, email, passwordHash });
    const user = await findUserById(userId);
    return res.status(201).json({
      success: true,
      message: 'Registrasi berhasil!',
      ...issueSession(user),
    });
  } catch (error) {
    if (isDuplicateKeyError(error)) {
      return res.status(409).json({ success: false, field: 'email', message: 'Email ini sudah terdaftar. Silakan masuk.' });
    }
    next(error);
  }
};

export const login = async (req, res, next) => {
  try {
    const email = normalizeEmail(req.body?.email);
    const password = String(req.body?.password || '');

    if (!email || !password) {
      return res.status(400).json({ success: false, message: 'Email dan password wajib diisi.' });
    }

    const user = await findUserByEmailWithPassword(email);
    const isMatch = await bcrypt.compare(password, user?.password || DUMMY_PASSWORD_HASH);
    if (!user || !isMatch) {
      return res.status(401).json({ success: false, message: 'Email atau password salah.' });
    }

    return res.status(200).json({
      success: true,
      message: 'Login berhasil!',
      ...issueSession(user),
    });
  } catch (error) {
    next(error);
  }
};

export const me = async (req, res, next) => {
  try {
    const user = await findUserById(req.user.id);
    if (!user) {
      return res.status(401).json({ success: false, message: 'Sesi tidak valid. Silakan login kembali.' });
    }
    return res.status(200).json({ success: true, user: toUserDTO(user) });
  } catch (error) {
    next(error);
  }
};

export const changePassword = async (req, res, next) => {
  const connection = await pool.getConnection();
  try {
    const currentPassword = String(req.body?.currentPassword || '');
    const newPassword = String(req.body?.newPassword || '');
    validatePassword(newPassword);

    await connection.beginTransaction();
    const [rows] = await connection.query(
      'SELECT id, password FROM users WHERE id = ? LIMIT 1 FOR UPDATE',
      [req.user.id],
    );
    const user = rows[0];
    if (!user) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
    if (!currentPassword || !await bcrypt.compare(currentPassword, user.password)) {
      throw httpError(401, 'Password saat ini salah.');
    }
    if (currentPassword === newPassword) {
      throw httpError(400, 'Password baru harus berbeda dari password lama.');
    }

    const passwordHash = await bcrypt.hash(newPassword, 10);
    await updateUserPassword(user.id, passwordHash, connection);
    await deletePasswordResetsForUser(user.id, connection);
    await connection.commit();

    const updated = await findUserById(user.id);
    return res.status(200).json({
      success: true,
      message: 'Password berhasil diperbarui. Sesi lain telah keluar.',
      ...issueSession(updated),
    });
  } catch (error) {
    await connection.rollback();
    next(error);
  } finally {
    connection.release();
  }
};

export const forgotPassword = async (req, res, next) => {
  try {
    const email = normalizeEmail(req.body?.email);
    if (!EMAIL_PATTERN.test(email)) {
      return res.status(400).json({ success: false, message: 'Format email tidak valid.' });
    }

    const devConsoleDelivery = !process.env.SMTP_HOST && process.env.NODE_ENV !== 'production';
    const user = await findUserByEmail(email);
    if (user) {
      const reset = await createPasswordReset(user.id);
      if (reset) {
        try {
          await sendPasswordResetEmail({ email: user.email, name: user.name, token: reset.token });
        } catch (mailError) {
          console.error('[Auth] Gagal mengirim email reset:', mailError.message);
        }
      }
    }

    return res.status(202).json({
      success: true,
      message: devConsoleDelivery
        ? 'Permintaan diterima. Mode pengembangan: tautan reset dicatat di console backend.'
        : 'Permintaan diterima. Jika email terdaftar, periksa email untuk tautan reset password.',
    });
  } catch (error) {
    next(error);
  }
};

export const resetPassword = async (req, res, next) => {
  try {
    const token = String(req.body?.token || '');
    const password = String(req.body?.password || '');
    validatePassword(password);
    const passwordHash = await bcrypt.hash(password, 10);
    const success = await resetPasswordWithToken({ token, passwordHash });

    if (!success) {
      throw httpError(400, 'Tautan reset tidak valid atau sudah kedaluwarsa.');
    }
    return res.status(200).json({
      success: true,
      message: 'Password berhasil direset. Silakan login dengan password baru.',
    });
  } catch (error) {
    next(error);
  }
};
