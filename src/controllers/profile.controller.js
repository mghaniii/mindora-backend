import {
  findUserById,
  updateUserPreferences,
  updateUserProfile,
} from '../models/user.model.js';
import { getProfileStats } from '../models/profile.model.js';
import { toUserDTO } from '../utils/userDto.js';
import { httpError, isDuplicateKeyError } from '../utils/activityValidation.js';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const normalizeEmail = (email) => String(email || '').trim().toLowerCase();

const requireUser = async (userId) => {
  const user = await findUserById(userId);
  if (!user) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
  return user;
};

const requireIntegerInRange = (value, field, min, max) => {
  const number = Number(value);
  if (!Number.isInteger(number) || number < min || number > max) {
    throw httpError(400, `${field} harus berupa angka bulat ${min}-${max}.`);
  }
  return number;
};

export const getProfile = async (req, res, next) => {
  try {
    const user = await requireUser(req.user.id);
    const stats = await getProfileStats(req.user.id);
    return res.status(200).json({ success: true, data: { user: toUserDTO(user), stats } });
  } catch (error) {
    next(error);
  }
};

export const patchProfile = async (req, res, next) => {
  try {
    const currentUser = await requireUser(req.user.id);
    const name = String(req.body?.name ?? currentUser.name).trim().replace(/\s+/g, ' ');
    const email = normalizeEmail(req.body?.email ?? currentUser.email);
    const kelas = String(req.body?.kelas ?? currentUser.kelas ?? '').trim();
    const bio = String(req.body?.bio ?? currentUser.bio ?? '').trim();

    if (!name || name.length > 80) throw httpError(400, 'Nama harus berisi 1-80 karakter.');
    if (!EMAIL_PATTERN.test(email) || email.length > 160) throw httpError(400, 'Format email tidak valid.');
    if (kelas.length > 40) throw httpError(400, 'Kelas maksimal 40 karakter.');
    if (bio.length > 2000) throw httpError(400, 'Bio maksimal 2.000 karakter.');

    const updated = await updateUserProfile(req.user.id, { name, email, kelas, bio });
    return res.status(200).json({ success: true, data: { user: toUserDTO(updated) } });
  } catch (error) {
    if (isDuplicateKeyError(error)) {
      return res.status(409).json({
        success: false,
        field: 'email',
        message: 'Email ini sudah digunakan akun lain.',
      });
    }
    next(error);
  }
};

export const patchPreferences = async (req, res, next) => {
  try {
    const currentUser = await requireUser(req.user.id);
    const preferences = {
      dailyGoalTarget: req.body?.dailyGoalTarget === undefined
        ? Number(currentUser.daily_goal_target)
        : requireIntegerInRange(req.body.dailyGoalTarget, 'Target soal harian', 1, 100),
      dailyGoalMinutes: req.body?.dailyGoalMinutes === undefined
        ? Number(currentUser.daily_goal_minutes)
        : requireIntegerInRange(req.body.dailyGoalMinutes, 'Target menit harian', 1, 240),
      reminderEnabled: req.body?.reminderEnabled === undefined
        ? Boolean(currentUser.reminder_enabled)
        : req.body.reminderEnabled,
      reminderTime: req.body?.reminderTime === undefined
        ? currentUser.reminder_time
        : String(req.body.reminderTime),
    };

    if (typeof preferences.reminderEnabled !== 'boolean') {
      throw httpError(400, 'reminderEnabled harus bernilai boolean.');
    }
    if (!/^([01]\d|2[0-3]):[0-5]\d$/.test(preferences.reminderTime)) {
      throw httpError(400, 'Waktu pengingat harus berformat HH:MM.');
    }

    const updated = await updateUserPreferences(req.user.id, preferences);
    return res.status(200).json({ success: true, data: { user: toUserDTO(updated) } });
  } catch (error) {
    next(error);
  }
};
