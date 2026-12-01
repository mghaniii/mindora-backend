import { createHash, randomBytes } from 'node:crypto';
import pool from '../config/database.js';
import { updateUserPassword } from './user.model.js';

const RESET_COOLDOWN_MS = 60 * 1000;

const hashToken = (token) => createHash('sha256').update(token).digest('hex');

export const createPasswordReset = async (userId) => {
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    const [users] = await connection.query(
      'SELECT id FROM users WHERE id = ? LIMIT 1 FOR UPDATE',
      [userId],
    );
    if (users.length === 0) {
      await connection.commit();
      return null;
    }

    const [recent] = await connection.query(
      'SELECT created_at FROM password_resets WHERE user_id = ? ORDER BY created_at DESC LIMIT 1',
      [userId],
    );
    if (recent[0] && Date.now() - new Date(recent[0].created_at).getTime() < RESET_COOLDOWN_MS) {
      await connection.commit();
      return null;
    }

    const token = randomBytes(32).toString('base64url');
    const expiresAt = new Date(Date.now() + 30 * 60 * 1000);
    await connection.query('DELETE FROM password_resets WHERE user_id = ? AND used_at IS NULL', [userId]);
    await connection.query(
      'INSERT INTO password_resets (user_id, token_hash, expires_at) VALUES (?, ?, ?)',
      [userId, hashToken(token), expiresAt],
    );
    await connection.commit();
    return { token, expiresAt };
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};

export const resetPasswordWithToken = async ({ token, passwordHash }) => {
  if (typeof token !== 'string' || token.length < 20 || token.length > 200) return false;

  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    const [rows] = await connection.query(
      `SELECT pr.id, pr.user_id
       FROM password_resets pr
       WHERE pr.token_hash = ? AND pr.used_at IS NULL AND pr.expires_at > NOW()
       LIMIT 1
       FOR UPDATE`,
      [hashToken(token)],
    );
    if (rows.length === 0) {
      await connection.commit();
      return false;
    }

    const reset = rows[0];
    const [users] = await connection.query(
      'SELECT id FROM users WHERE id = ? LIMIT 1 FOR UPDATE',
      [reset.user_id],
    );
    if (users.length === 0) {
      await connection.rollback();
      return false;
    }

    await updateUserPassword(reset.user_id, passwordHash, connection);
    await connection.query('UPDATE password_resets SET used_at = NOW() WHERE id = ?', [reset.id]);
    await connection.query(
      'DELETE FROM password_resets WHERE user_id = ? AND id <> ? AND used_at IS NULL',
      [reset.user_id, reset.id],
    );
    await connection.commit();
    return true;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};

export const deletePasswordResetsForUser = async (userId, database = pool) => {
  await database.query('DELETE FROM password_resets WHERE user_id = ? AND used_at IS NULL', [userId]);
};
