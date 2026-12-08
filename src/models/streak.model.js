import pool from '../config/database.js';
import { httpError } from '../utils/activityValidation.js';

export const streakUserExists = async (userId) => {
  const [rows] = await pool.query('SELECT 1 FROM users WHERE id = ? LIMIT 1', [userId]);
  return rows.length > 0;
};

/**
 * Tanggal hari ini menurut server database (.CURDATE()). Seluruh logika streak
 * mengikuti tanggal server agar konsisten dengan pembaruan streak_days.
 */
export const getServerDate = async () => {
  const [rows] = await pool.query('SELECT CURDATE() AS server_date');
  return rows[0]?.server_date ?? null;
};

/**
 * Ringkasan streak: hitungan hari beruntun, target menit harian, dan XP mingguan.
 */
export const getStreakOverviewRow = async (userId) => {
  const [rows] = await pool.query(
    `SELECT
       u.id,
       u.name,
       u.streak_days,
       u.last_activity_date,
       u.daily_goal_minutes,
       u.kelas,
       COALESCE((
         SELECT SUM(a.time_spent_seconds)
         FROM user_quiz_attempts a
         WHERE a.user_id = u.id
           AND a.status = 'completed'
           AND a.completed_at >= CURDATE()
           AND a.completed_at < CURDATE() + INTERVAL 1 DAY
       ), 0) AS today_seconds,
       COALESCE((
         SELECT SUM(a.xp_earned)
         FROM user_quiz_attempts a
         WHERE a.user_id = u.id
           AND a.status = 'completed'
           AND YEARWEEK(a.completed_at, 1) = YEARWEEK(CURDATE(), 1)
       ), 0) AS week_xp
     FROM users u
     WHERE u.id = ?`,
    [userId]
  );

  return rows[0] || null;
};

/**
 * Total XP mingguan semua pengguna satu kelas, dipakai untuk menghitung persentil
 * konsistensi pembanding pada banner.
 */
export const getClassWeeklyXpRows = async (kelas) => {
  if (!kelas) return [];
  const [rows] = await pool.query(
    `SELECT
       u.id,
       COALESCE(SUM(
         CASE
           WHEN a.status = 'completed'
            AND YEARWEEK(a.completed_at, 1) = YEARWEEK(CURDATE(), 1)
           THEN a.xp_earned
           ELSE 0
         END
       ), 0) AS week_xp
     FROM users u
     LEFT JOIN user_quiz_attempts a ON a.user_id = u.id
     WHERE u.kelas = ?
     GROUP BY u.id`,
    [kelas]
  );
  return rows;
};

/**
 * Aktivitas 7 hari terakhir (Sen-Minggu). Hari dengan aktivitas completed
 * ditandai aktif; hari ini ditandai terpisah agar frontend bisa menyorot.
 */
export const getStreakWeeklyRows = async (userId) => {
  const [rows] = await pool.query(
    `SELECT
       DATE(a.completed_at) AS activity_date,
       COUNT(*) AS activity_count
     FROM user_quiz_attempts a
     WHERE a.user_id = ?
       AND a.status = 'completed'
       AND a.completed_at >= CURDATE() - INTERVAL 6 DAY
       AND a.completed_at < CURDATE() + INTERVAL 1 DAY
     GROUP BY DATE(a.completed_at)
     ORDER BY activity_date ASC`,
    [userId]
  );

  return rows;
};
