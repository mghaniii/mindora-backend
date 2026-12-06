import pool from '../config/database.js';

const USER_COLUMNS = `
  u.id, u.name, u.email, u.kelas, u.avatar, u.bio,
  u.daily_goal_target, u.daily_goal_minutes,
  u.reminder_enabled, u.reminder_time, u.token_version,
  u.streak_days, u.last_activity_date,
  (u.password IS NOT NULL) AS has_password,
  EXISTS(SELECT 1 FROM diagnostic_history dh WHERE dh.user_id = u.id) AS has_completed_diagnostic,
  EXISTS(SELECT 1 FROM user_oauth_identities uoi WHERE uoi.user_id = u.id AND uoi.provider = 'google') AS is_google_linked
`;
const USER_SELECT = `SELECT ${USER_COLUMNS} FROM users u`;
const AUTH_USER_SELECT = `SELECT ${USER_COLUMNS}, u.password FROM users u`;

export const findUserByEmail = async (email) => {
  const [rows] = await pool.query(`${USER_SELECT} WHERE u.email = ? LIMIT 1`, [email]);
  return rows[0] || null;
};

export const findUserByEmailWithPassword = async (email) => {
  const [rows] = await pool.query(
    `${AUTH_USER_SELECT} WHERE u.email = ? LIMIT 1`,
    [email],
  );
  return rows[0] || null;
};

export const findUserById = async (id) => {
  const [rows] = await pool.query(`${USER_SELECT} WHERE u.id = ? LIMIT 1`, [id]);
  return rows[0] || null;
};

export const findUserByIdWithPassword = async (id) => {
  const [rows] = await pool.query(
    `${AUTH_USER_SELECT} WHERE u.id = ? LIMIT 1`,
    [id],
  );
  return rows[0] || null;
};

// kelas sengaja dihilangkan dari INSERT saat tidak dikirim, supaya
// DEFAULT 'Kelas 2 SMA' di database yang dipakai (INSERT eksplisit NULL
// akan menyimpan NULL, bukan default).
export const createUser = async ({ name, email, passwordHash, kelas, database = pool }) => {
  if (kelas === undefined || kelas === null || kelas === '') {
    const [result] = await database.query(
      'INSERT INTO users (name, email, password, created_at) VALUES (?, ?, ?, NOW())',
      [name, email, passwordHash],
    );
    return result.insertId;
  }
  const [result] = await database.query(
    'INSERT INTO users (name, email, password, kelas, created_at) VALUES (?, ?, ?, ?, NOW())',
    [name, email, passwordHash, kelas],
  );
  return result.insertId;
};

export const updateUserProfile = async (userId, { name, email, kelas, bio }) => {
  await pool.query(
    'UPDATE users SET name = ?, email = ?, kelas = ?, bio = ?, updated_at = NOW() WHERE id = ?',
    [name, email, kelas, bio, userId],
  );
  return findUserById(userId);
};

export const updateUserPreferences = async (userId, preferences) => {
  await pool.query(
    `UPDATE users SET daily_goal_target = ?, daily_goal_minutes = ?,
                      reminder_enabled = ?, reminder_time = ?, updated_at = NOW()
     WHERE id = ?`,
    [
      preferences.dailyGoalTarget,
      preferences.dailyGoalMinutes,
      preferences.reminderEnabled ? 1 : 0,
      preferences.reminderTime,
      userId,
    ],
  );
  return findUserById(userId);
};

export const updateUserPassword = async (userId, passwordHash, database = pool) => {
  await database.query(
    'UPDATE users SET password = ?, token_version = token_version + 1, updated_at = NOW() WHERE id = ?',
    [passwordHash, userId],
  );
};

export const bumpTokenVersion = async (userId, database = pool) => {
  await database.query(
    'UPDATE users SET token_version = token_version + 1, updated_at = NOW() WHERE id = ?',
    [userId],
  );
};
