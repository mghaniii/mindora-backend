import pool from '../config/database.js';
import { createUser } from './user.model.js';

export const findOAuthIdentity = async (provider, subject, database = pool) => {
  const [rows] = await database.query(
    `SELECT user_id, provider, subject
     FROM user_oauth_identities
     WHERE provider = ? AND subject = ?
     LIMIT 1`,
    [provider, subject],
  );
  return rows[0] || null;
};

export const findOAuthIdentityForUser = async (userId, provider, database = pool) => {
  const [rows] = await database.query(
    `SELECT user_id, provider, subject
     FROM user_oauth_identities
     WHERE user_id = ? AND provider = ?
     LIMIT 1`,
    [userId, provider],
  );
  return rows[0] || null;
};

export const createOAuthIdentity = async ({ userId, provider, subject, database = pool }) => {
  await database.query(
    `INSERT INTO user_oauth_identities (provider, subject, user_id)
     VALUES (?, ?, ?)`,
    [provider, subject, userId],
  );
};

export const createGoogleUserWithIdentity = async ({ name, email, subject }) => {
  const connection = await pool.getConnection();

  try {
    await connection.beginTransaction();

    const userId = await createUser({
      name,
      email,
      passwordHash: null,
      database: connection,
    });
    await createOAuthIdentity({
      userId,
      provider: 'google',
      subject,
      database: connection,
    });

    await connection.commit();
    return userId;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};
