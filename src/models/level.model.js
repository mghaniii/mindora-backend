import pool from '../config/database.js';
import { httpError } from '../utils/activityValidation.js';

const normalizeLevels = (rows) => rows
  .map((row) => ({
    level: Number(row.level),
    minXp: Number(row.min_xp),
    title: row.title,
  }))
  .filter((row) => Number.isSafeInteger(row.level) && Number.isFinite(row.minXp))
  .sort((left, right) => left.minXp - right.minXp || left.level - right.level);

export const calculateLevelProgress = (totalXp, levelRows) => {
  const levels = normalizeLevels(levelRows);
  if (levels.length === 0) {
    throw httpError(500, 'Konfigurasi level belum tersedia.');
  }

  const numericTotalXp = Number(totalXp);
  const safeTotalXp = Number.isFinite(numericTotalXp)
    ? Math.max(0, numericTotalXp)
    : 0;

  let currentIndex = -1;
  for (let index = levels.length - 1; index >= 0; index -= 1) {
    if (safeTotalXp >= levels[index].minXp) {
      currentIndex = index;
      break;
    }
  }
  currentIndex = Math.max(0, currentIndex);

  const current = levels[currentIndex];
  const next = levels
    .slice(currentIndex + 1)
    .find((level) => level.minXp > current.minXp) || null;
  const levelSpan = next ? next.minXp - current.minXp : 0;
  const progressPercent = next && levelSpan > 0
    ? Math.min(100, Math.max(0, Math.floor(((safeTotalXp - current.minXp) / levelSpan) * 100)))
    : 100;

  return {
    total_xp: safeTotalXp,
    level: current.level,
    title: current.title,
    current_level_xp: current.minXp,
    next_level_xp: next ? next.minXp : null,
    next_level: next ? next.level : null,
    progress_percent: progressPercent,
    is_max_level: !next,
  };
};

export const getUserLevelProgress = async (userId, database = pool) => {
  const [xpRows] = await database.query(
    `SELECT COALESCE(SUM(xp_earned), 0) AS total_xp
     FROM user_quiz_attempts
     WHERE user_id = ? AND status = 'completed'`,
    [userId]
  );
  const [levels] = await database.query(
    'SELECT level, min_xp, title FROM levels ORDER BY min_xp ASC, level ASC'
  );

  return calculateLevelProgress(xpRows[0]?.total_xp ?? 0, levels);
};
