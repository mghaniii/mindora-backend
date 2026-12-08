import {
  streakUserExists,
  getStreakOverviewRow,
  getClassWeeklyXpRows,
  getStreakWeeklyRows,
  getServerDate,
} from '../models/streak.model.js';
import {
  toStreakOverviewDTO,
  toStreakWeeklyDTO,
  toStreakAchievementsDTO,
} from '../utils/streakDto.js';
import { httpError } from '../utils/activityValidation.js';

const ensureUser = async (res, userId) => {
  if (!(await streakUserExists(userId))) {
    throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
  }
  return userId;
};

export const getStreakOverview = async (req, res, next) => {
  try {
    const userId = await ensureUser(res, req.user.id);
    const row = await getStreakOverviewRow(userId);
    if (!row) {
      throw httpError(404, 'Data streak tidak ditemukan.');
    }
    const classRows = await getClassWeeklyXpRows(row.kelas);

    return res.status(200).json({
      success: true,
      data: toStreakOverviewDTO(row, classRows, userId),
    });
  } catch (error) {
    next(error);
  }
};

export const getStreakWeekly = async (req, res, next) => {
  try {
    const userId = await ensureUser(res, req.user.id);
    const rows = await getStreakWeeklyRows(userId);
    const serverDate = await getServerDate();

    return res.status(200).json({
      success: true,
      data: toStreakWeeklyDTO(rows, serverDate),
    });
  } catch (error) {
    next(error);
  }
};

export const getStreakAchievements = async (req, res, next) => {
  try {
    const userId = await ensureUser(res, req.user.id);
    const row = await getStreakOverviewRow(userId);
    if (!row) {
      throw httpError(404, 'Data streak tidak ditemukan.');
    }

    return res.status(200).json({
      success: true,
      data: toStreakAchievementsDTO(row.streak_days),
    });
  } catch (error) {
    next(error);
  }
};
