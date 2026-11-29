import pool from '../config/database.js';

export const DIAGNOSTIC_ACTIVITY_PAGE_SIZE = 4;

export const getLatestDiagnosticRow = async (userId) => {
  const [rows] = await pool.query(
    `SELECT score, status_level, created_at
     FROM diagnostic_history
     WHERE user_id = ?
     ORDER BY created_at DESC, id DESC
     LIMIT 1`,
    [userId]
  );

  return rows[0] || null;
};

export const getTopicMasteryRows = async (userId) => {
  const [rows] = await pool.query(
    `SELECT
       e.topic_slug,
       e.topic_label,
       ROUND(AVG(a.accuracy_percent)) AS percent,
       COUNT(*) AS attempt_count
     FROM user_quiz_attempts a
     JOIN exercises e ON e.id = a.exercise_id
     WHERE a.user_id = ? AND a.status = 'completed'
     GROUP BY e.topic_slug, e.topic_label
     ORDER BY percent DESC, e.topic_label ASC`,
    [userId]
  );

  return rows;
};

export const getDiagnosticActivityRows = async ({ userId, page, category }) => {
  const categoryClause = category === 'all' ? '' : 'AND category COLLATE utf8mb4_unicode_ci = ?';
  const filterParams = category === 'all' ? [userId] : [userId, category];
  const offset = (page - 1) * DIAGNOSTIC_ACTIVITY_PAGE_SIZE;

  const [activityResult, countResult] = await Promise.all([
    pool.query(
      `SELECT id, source_type, icon_type, title, subtitle, category,
              score_value, score_max, finished_at
       FROM v_user_activities
       WHERE user_id = ? ${categoryClause}
       ORDER BY finished_at DESC, id DESC
       LIMIT ? OFFSET ?`,
      [...filterParams, DIAGNOSTIC_ACTIVITY_PAGE_SIZE, offset]
    ),
    pool.query(
      `SELECT COUNT(*) AS total
       FROM v_user_activities
       WHERE user_id = ? ${categoryClause}`,
      filterParams
    ),
  ]);

  return {
    items: activityResult[0],
    total: Number(countResult[0][0]?.total || 0),
  };
};
