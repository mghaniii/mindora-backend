import pool from '../config/database.js';

export const getProfileStats = async (userId) => {
  const [attemptRows] = await pool.query(
    `SELECT COUNT(*) AS attempt_count,
            COALESCE(SUM(correct_count), 0) AS correct_count,
            COALESCE(SUM(total_questions), 0) AS total_questions,
            COALESCE(SUM(xp_earned), 0) AS total_xp,
            (SELECT CASE
                      WHEN u.last_activity_date >= DATE_SUB(CURDATE(), INTERVAL 1 DAY)
                      THEN u.streak_days ELSE 0
                    END
             FROM users u WHERE u.id = ?) AS active_streak_days
     FROM user_quiz_attempts
     WHERE user_id = ? AND status = 'completed'`,
    [userId, userId],
  );
  const [diagnosticRows] = await pool.query(
    `SELECT score, created_at
     FROM diagnostic_history
     WHERE user_id = ?
     ORDER BY created_at DESC, id DESC
     LIMIT 1`,
    [userId],
  );

  const attempts = attemptRows[0];
  const totalQuestions = Number(attempts.total_questions);
  const latestDiagnostic = diagnosticRows[0];

  return {
    totalXp: Number(attempts.total_xp),
    totalAttempts: Number(attempts.attempt_count),
    accuracyPercent: totalQuestions > 0
      ? Math.round(Number(attempts.correct_count) * 100 / totalQuestions)
      : null,
    streakDays: Number(attempts.active_streak_days ?? 0),
    latestDiagnostic: latestDiagnostic
      ? { score: Number(latestDiagnostic.score), completedAt: latestDiagnostic.created_at }
      : null,
  };
};
