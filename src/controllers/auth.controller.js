import bcrypt from 'bcrypt';
import { createHash, randomBytes } from 'node:crypto';
import pool from '../config/database.js';
import {
  bumpTokenVersion,
  createUser,
  findUserByEmail,
  findUserByEmailWithPassword,
  findUserById,
  updateUserPassword,
} from '../models/user.model.js';
import {
  createGoogleUserWithIdentity,
  createOAuthIdentity,
  findOAuthIdentity,
  findOAuthIdentityForUser,
} from '../models/oauth-identity.model.js';
import {
  assertPasswordResetStorageAvailable,
  consumePasswordResetToken,
  deletePasswordResetTokensForUser,
  isValidPasswordResetToken,
  storePasswordResetToken,
} from '../models/password-reset.model.js';
import { createPasswordResetMailer } from '../services/email.service.js';
import { verifyGoogleAuthorizationCode } from '../services/googleOAuth.service.js';
import { signToken } from '../utils/jwtHelper.js';
import { toUserDTO } from '../utils/userDto.js';
import { httpError, isDuplicateKeyError } from '../utils/activityValidation.js';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const DUMMY_PASSWORD_HASH = '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy';
const GOOGLE_PROVIDER = 'google';
const RESET_TOKEN_PATTERN = /^[a-f0-9]{64}$/;
const RESET_TOKEN_INVALID = {
  success: false,
  code: 'INVALID_RESET_TOKEN',
  message: 'Tautan reset tidak valid, kedaluwarsa, atau sudah digunakan. Minta tautan baru.',
};

const normalizeEmail = (email) => String(email || '').trim().toLowerCase();

const validatePassword = (password, message = 'Password harus berisi 8-72 byte.') => {
  if (typeof password !== 'string' || password.length < 8 || Buffer.byteLength(password, 'utf8') > 72) {
    throw httpError(400, message);
  }
};

const issueSession = (user) => ({
  token: signToken({ id: Number(user.id), tv: Number(user.token_version) }),
  user: toUserDTO(user),
});

function googleEmailConflict(res) {
  return res.status(409).json({
    success: false,
    message: 'Email ini sudah terdaftar. Masuk dengan akun lama sebelum menghubungkan Google.',
  });
}

function googleIdentityConflict(res) {
  return res.status(409).json({
    success: false,
    message: 'Identitas Google sudah terhubung ke akun Mindora lain.',
  });
}

function googleLoginSuccess(res, user, message = 'Login Google berhasil!') {
  return res.status(200).json({
    success: true,
    message,
    ...issueSession(user),
  });
}

export const register = async (req, res, next) => {
  try {
    const name = String(req.body?.name || '').trim().replace(/\s+/g, ' ');
    const email = normalizeEmail(req.body?.email);
    const password = typeof req.body?.password === 'string' ? req.body.password : '';
    const rawKelas = req.body?.kelas;
    const kelas = rawKelas === undefined || rawKelas === null ? '' : String(rawKelas).trim();

    if (!name || name.length > 80) {
      return res.status(400).json({ success: false, field: 'name', message: 'Nama harus berisi 1-80 karakter.' });
    }
    if (!EMAIL_PATTERN.test(email) || email.length > 160) {
      return res.status(400).json({ success: false, field: 'email', message: 'Format email tidak valid.' });
    }
    if (kelas.length > 40) {
      return res.status(400).json({ success: false, field: 'kelas', message: 'Kelas maksimal 40 karakter.' });
    }
    validatePassword(password);

    const existing = await findUserByEmail(email);
    if (existing) {
      return res.status(409).json({ success: false, field: 'email', message: 'Email ini sudah terdaftar. Silakan masuk.' });
    }

    const passwordHash = await bcrypt.hash(password, 10);
    const userId = await createUser({
      name,
      email,
      passwordHash,
      kelas: kelas || undefined,
    });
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
    // Pesan sengaja sama untuk email tidak ada, user OAuth-only, & password salah.
    if (!user || !user.password || !isMatch) {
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

export const loginWithGoogle = async (req, res, next) => {
  try {
    const googleProfile = await verifyGoogleAuthorizationCode(req.body?.code);
    const identity = await findOAuthIdentity(GOOGLE_PROVIDER, googleProfile.subject);

    if (identity) {
      const user = await findUserById(identity.user_id);
      if (!user) {
        return res.status(401).json({
          success: false,
          message: 'Akun Google tidak lagi terhubung ke akun Mindora yang valid.',
        });
      }
      return googleLoginSuccess(res, user);
    }

    const existingUser = await findUserByEmail(googleProfile.email);
    if (existingUser) return googleEmailConflict(res);

    let userId;
    try {
      userId = await createGoogleUserWithIdentity(googleProfile);
    } catch (error) {
      if (!isDuplicateKeyError(error)) throw error;

      const concurrentIdentity = await findOAuthIdentity(GOOGLE_PROVIDER, googleProfile.subject);
      if (concurrentIdentity) {
        const user = await findUserById(concurrentIdentity.user_id);
        if (user) return googleLoginSuccess(res, user);
      }

      const concurrentEmailUser = await findUserByEmail(googleProfile.email);
      if (concurrentEmailUser) return googleEmailConflict(res);
      throw error;
    }

    const user = await findUserById(userId);
    if (!user) throw new Error('Google user was created but could not be loaded.');
    return googleLoginSuccess(res, user);
  } catch (error) {
    next(error);
  }
};

export const linkGoogleAccount = async (req, res, next) => {
  let googleSubject;
  try {
    const googleProfile = await verifyGoogleAuthorizationCode(req.body?.code);
    googleSubject = googleProfile.subject;
    const user = await findUserById(req.user.id);
    if (!user) {
      return res.status(401).json({
        success: false,
        message: 'Sesi tidak valid. Silakan login kembali.',
      });
    }

    const existingIdentity = await findOAuthIdentity(GOOGLE_PROVIDER, googleProfile.subject);
    if (existingIdentity) {
      if (Number(existingIdentity.user_id) !== Number(user.id)) {
        return googleIdentityConflict(res);
      }
      return res.status(200).json({
        success: true,
        message: 'Akun Google sudah terhubung.',
        ...issueSession(user),
      });
    }

    const userWithEmail = await findUserByEmail(googleProfile.email);
    if (userWithEmail && Number(userWithEmail.id) !== Number(user.id)) {
      return googleEmailConflict(res);
    }

    const userIdentity = await findOAuthIdentityForUser(user.id, GOOGLE_PROVIDER);
    if (userIdentity && userIdentity.subject !== googleProfile.subject) {
      return res.status(409).json({
        success: false,
        message: 'Akun Mindora ini sudah memiliki identitas Google lain.',
      });
    }

    await createOAuthIdentity({
      userId: user.id,
      provider: GOOGLE_PROVIDER,
      subject: googleProfile.subject,
    });

    const updatedUser = await findUserById(user.id);
    return res.status(200).json({
      success: true,
      message: 'Akun Google berhasil dihubungkan.',
      ...issueSession(updatedUser),
    });
  } catch (error) {
    if (isDuplicateKeyError(error)) {
      try {
        const identity = await findOAuthIdentity(GOOGLE_PROVIDER, googleSubject);
        if (identity && Number(identity.user_id) === Number(req.user.id)) {
          const user = await findUserById(req.user.id);
          if (user) {
            return res.status(200).json({
              success: true,
              message: 'Akun Google sudah terhubung.',
              ...issueSession(user),
            });
          }
        }
      } catch (lookupError) {
        return next(lookupError);
      }
      return googleIdentityConflict(res);
    }
    next(error);
  }
};

export const logout = async (req, res, next) => {
  try {
    await bumpTokenVersion(req.user.id);
    return res.status(200).json({
      success: true,
      message: 'Logout berhasil.',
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

export const createPassword = async (req, res, next) => {
  const connection = await pool.getConnection();
  let transactionStarted = false;
  try {
    const password = typeof req.body?.password === 'string' ? req.body.password : '';
    const confirmPassword = req.body?.confirmPassword;

    validatePassword(password);
    if (confirmPassword !== undefined && confirmPassword !== password) {
      throw httpError(400, 'Konfirmasi password tidak cocok.');
    }

    await connection.beginTransaction();
    transactionStarted = true;
    const [rows] = await connection.query(
      'SELECT id, password FROM users WHERE id = ? LIMIT 1 FOR UPDATE',
      [req.user.id],
    );
    const user = rows[0];
    if (!user) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
    if (user.password !== null) {
      throw httpError(400, 'Akun sudah memiliki password. Gunakan fitur ubah password.');
    }

    const passwordHash = await bcrypt.hash(password, 10);
    await updateUserPassword(user.id, passwordHash, connection);
    await deletePasswordResetTokensForUser(user.id, connection);
    await connection.commit();
    transactionStarted = false;

    const updated = await findUserById(user.id);
    return res.status(200).json({
      success: true,
      message: 'Password berhasil dibuat.',
      ...issueSession(updated),
    });
  } catch (error) {
    if (transactionStarted) await connection.rollback();
    next(error);
  } finally {
    connection.release();
  }
};

export const changePassword = async (req, res, next) => {
  const connection = await pool.getConnection();
  let transactionStarted = false;
  try {
    const currentPassword = String(req.body?.currentPassword || '');
    const newPassword = typeof req.body?.newPassword === 'string' ? req.body.newPassword : '';
    validatePassword(newPassword, 'Password baru harus berisi 8-72 byte.');

    await connection.beginTransaction();
    transactionStarted = true;
    const [rows] = await connection.query(
      'SELECT id, password FROM users WHERE id = ? LIMIT 1 FOR UPDATE',
      [req.user.id],
    );
    const user = rows[0];
    if (!user) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
    if (user.password === null) {
      throw httpError(400, 'Akun belum memiliki password. Silakan buat password terlebih dahulu.');
    }
    if (!currentPassword || !(await bcrypt.compare(currentPassword, user.password))) {
      throw httpError(401, 'Password saat ini salah.');
    }
    if (currentPassword === newPassword) {
      throw httpError(400, 'Password baru harus berbeda dari password lama.');
    }

    const passwordHash = await bcrypt.hash(newPassword, 10);
    await updateUserPassword(user.id, passwordHash, connection);
    await deletePasswordResetTokensForUser(user.id, connection);
    await connection.commit();
    transactionStarted = false;

    const updated = await findUserById(user.id);
    return res.status(200).json({
      success: true,
      message: 'Password berhasil diperbarui. Sesi lain telah keluar.',
      ...issueSession(updated),
    });
  } catch (error) {
    if (transactionStarted) await connection.rollback();
    next(error);
  } finally {
    connection.release();
  }
};

export const requestPasswordReset = async (req, res, next) => {
  const email = normalizeEmail(req.body?.email);
  if (!EMAIL_PATTERN.test(email) || email.length > 160) {
    return res.status(400).json({
      success: false,
      field: 'email',
      message: 'Masukkan alamat email yang valid.',
    });
  }

  let sendPasswordResetEmail;
  try {
    sendPasswordResetEmail = createPasswordResetMailer();
  } catch (error) {
    if (error.status === 503) {
      return res.status(503).json({
        success: false,
        message: 'Layanan reset password belum dikonfigurasi. Hubungi administrator.',
      });
    }
    return next(error);
  }

  try {
    await assertPasswordResetStorageAvailable();
  } catch (error) {
    if (error.code === 'ER_NO_SUCH_TABLE') {
      return res.status(503).json({
        success: false,
        message: 'Reset password belum siap. Administrator perlu menerapkan migration database.',
      });
    }
    return next(error);
  }

  try {
    const user = await findUserByEmail(email);
    if (user) {
      const token = randomBytes(32).toString('hex');
      const tokenHash = createHash('sha256').update(token).digest('hex');
      try {
        const stored = await storePasswordResetToken({ userId: user.id, tokenHash });
        if (stored) await sendPasswordResetEmail({ email: user.email, token });
      } catch (error) {
        process.stderr.write(
          `[Password Reset] Token storage or email delivery failed: ${error?.code || error?.name || 'UNKNOWN'}\n`,
        );
      }
    }

    return res.status(202).json({
      success: true,
      message: 'Jika email terdaftar, permintaan reset akan diproses. Periksa email Anda atau coba lagi nanti.',
    });
  } catch (error) {
    if (error.code === 'ER_NO_SUCH_TABLE') {
      return res.status(503).json({
        success: false,
        message: 'Reset password belum siap. Administrator perlu menerapkan migration database.',
      });
    }
    return next(error);
  }
};

export const resetPassword = async (req, res, next) => {
  const token = typeof req.body?.token === 'string' ? req.body.token.trim() : '';
  const password = typeof req.body?.password === 'string' ? req.body.password : '';

  if (!RESET_TOKEN_PATTERN.test(token)) {
    return res.status(400).json(RESET_TOKEN_INVALID);
  }
  if (password.length < 8 || Buffer.byteLength(password, 'utf8') > 72) {
    return res.status(400).json({
      success: false,
      field: 'password',
      message: 'Password baru harus minimal 8 karakter dan maksimal 72 byte.',
    });
  }

  try {
    const tokenHash = createHash('sha256').update(token).digest('hex');
    if (!(await isValidPasswordResetToken(tokenHash))) {
      return res.status(400).json(RESET_TOKEN_INVALID);
    }

    const passwordHash = await bcrypt.hash(password, 10);
    const consumed = await consumePasswordResetToken({ tokenHash, passwordHash });
    if (!consumed) {
      return res.status(400).json(RESET_TOKEN_INVALID);
    }

    return res.status(200).json({
      success: true,
      message: 'Password berhasil diperbarui. Silakan masuk dengan password baru.',
    });
  } catch (error) {
    if (error.code === 'ER_NO_SUCH_TABLE') {
      return res.status(503).json({
        success: false,
        message: 'Reset password belum siap. Administrator perlu menerapkan migration database.',
      });
    }
    return next(error);
  }
};
