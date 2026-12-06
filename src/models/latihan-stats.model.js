import pool from '../config/database.js';
import { httpError } from '../utils/activityValidation.js';

const toNumber = (value) => {
  const number = Number(value);
  return Number.isFinite(number) ? number : 0;
};

export const getLatihanCatalogRows = async () => {
  const [rows] = await pool.query(
    `SELECT id, exercise_type, topic_slug, topic_label, title, description,
            questions_count, questions_label, duration_minutes, xp_reward,
            tag_label, tag_variant, icon_type, phase, created_at
     FROM exercises
     WHERE is_active = 1
     ORDER BY CASE exercise_type WHEN 'latihan' THEN 0 ELSE 1 END, id ASC`
  );
  return rows;
};

export const getLatihanDailyStatsRow = async (userId) => {
  const [rows] = await pool.query(
    `SELECT u.daily_goal_target, u.streak_days, u.last_activity_date,
            CASE
              WHEN u.last_activity_date >= DATE_SUB(CURDATE(), INTERVAL 1 DAY)
              THEN u.streak_days
              ELSE 0
            END AS active_streak_days,
            COALESCE(SUM(
              CASE
                WHEN a.status = 'completed'
                 AND a.completed_at >= CURDATE()
                 AND a.completed_at < CURDATE() + INTERVAL 1 DAY
                THEN a.answered_count
                ELSE 0
              END
            ), 0) AS today_answered,
            COALESCE(SUM(
              CASE
                WHEN a.status = 'completed'
                 AND a.completed_at >= CURDATE()
                 AND a.completed_at < CURDATE() + INTERVAL 1 DAY
                THEN a.xp_earned
                ELSE 0
              END
            ), 0) AS today_xp
     FROM users u
     LEFT JOIN user_quiz_attempts a ON a.user_id = u.id
     WHERE u.id = ?
     GROUP BY u.id, u.daily_goal_target, u.streak_days, u.last_activity_date`,
    [userId]
  );

  if (rows.length === 0) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
  const row = rows[0];
  return {
    dailyCompleted: toNumber(row.today_answered),
    dailyTarget: toNumber(row.daily_goal_target),
    streakDays: toNumber(row.active_streak_days),
    todayXp: toNumber(row.today_xp),
  };
};

export const getLatihanPerformanceRows = async (userId) => {
  const [users] = await pool.query('SELECT id FROM users WHERE id = ? LIMIT 1', [userId]);
  if (users.length === 0) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');

  const [rows] = await pool.query(
    `SELECT e.topic_slug, e.topic_label,
            COUNT(*) AS attempt_count,
            SUM(a.total_questions) AS total_questions,
            SUM(a.answered_count) AS answered_count,
            SUM(a.correct_count) AS correct_questions,
            SUM(a.time_spent_seconds) AS total_time_spent_seconds,
            ROUND(
              SUM(a.correct_count) * 100 / NULLIF(SUM(a.total_questions), 0)
            ) AS accuracy_percent,
            ROUND(
              SUM(a.time_spent_seconds) / NULLIF(SUM(a.answered_count), 0)
            ) AS average_seconds_per_question
     FROM user_quiz_attempts a
     JOIN exercises e ON e.id = a.exercise_id
     WHERE a.user_id = ? AND a.status = 'completed'
     GROUP BY e.topic_slug, e.topic_label
     ORDER BY accuracy_percent DESC, e.topic_label ASC`,
    [userId]
  );

  return rows.map((row) => ({
    id: row.topic_slug,
    label: row.topic_label,
    attemptCount: toNumber(row.attempt_count),
    totalQuestions: toNumber(row.total_questions),
    answeredCount: toNumber(row.answered_count),
    correctQuestions: toNumber(row.correct_questions),
    totalTimeSpentSeconds: toNumber(row.total_time_spent_seconds),
    accuracyPercent: toNumber(row.accuracy_percent),
    averageSecondsPerQuestion: toNumber(row.average_seconds_per_question),
  }));
};
