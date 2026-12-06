import pool from '../config/database.js';

export const assertPasswordResetStorageAvailable = async () => {
  await pool.query('SELECT 1 FROM password_reset_tokens LIMIT 0');
};

export const isValidPasswordResetToken = async (tokenHash) => {
  const [rows] = await pool.query(
    `SELECT user_id
     FROM password_reset_tokens
     WHERE token_hash = ? AND used_at IS NULL AND expires_at > NOW()
     LIMIT 1`,
    [tokenHash],
  );
  return Boolean(rows[0]);
};

export const storePasswordResetToken = async ({ userId, tokenHash }) => {
  const connection = await pool.getConnection();
  let transactionStarted = false;

  try {
    await connection.beginTransaction();
    transactionStarted = true;
    const [rows] = await connection.query(
      `SELECT created_at > DATE_SUB(NOW(), INTERVAL 60 SECOND) AS is_recent
       FROM password_reset_tokens
       WHERE user_id = ?
       FOR UPDATE`,
      [userId],
    );
    if (rows[0] && Number(rows[0].is_recent) === 1) {
      await connection.rollback();
      transactionStarted = false;
      return false;
    }

    if (rows[0]) {
      await connection.query(
        `UPDATE password_reset_tokens
         SET token_hash = ?,
             created_at = NOW(),
             expires_at = DATE_ADD(NOW(), INTERVAL 30 MINUTE),
             used_at = NULL
         WHERE user_id = ?`,
        [tokenHash, userId],
      );
    } else {
      await connection.query(
        `INSERT INTO password_reset_tokens (user_id, token_hash, created_at, expires_at)
         VALUES (?, ?, NOW(), DATE_ADD(NOW(), INTERVAL 30 MINUTE))`,
        [userId, tokenHash],
      );
    }

    await connection.commit();
    transactionStarted = false;
    return true;
  } catch (error) {
    if (transactionStarted) await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};

export const consumePasswordResetToken = async ({ tokenHash, passwordHash }) => {
  const connection = await pool.getConnection();
  let transactionStarted = false;

  try {
    await connection.beginTransaction();
    transactionStarted = true;

    const [rows] = await connection.query(
      `SELECT user_id
       FROM password_reset_tokens
       WHERE token_hash = ? AND used_at IS NULL AND expires_at > NOW()
       FOR UPDATE`,
      [tokenHash],
    );
    const resetToken = rows[0];
    if (!resetToken) {
      await connection.rollback();
      transactionStarted = false;
      return false;
    }

    const [userResult] = await connection.query(
      'UPDATE users SET password = ?, token_version = token_version + 1, updated_at = NOW() WHERE id = ?',
      [passwordHash, resetToken.user_id],
    );
    if (userResult.affectedRows !== 1) {
      throw new Error('Password reset user update failed.');
    }

    const [tokenResult] = await connection.query(
      `UPDATE password_reset_tokens
       SET used_at = NOW()
       WHERE user_id = ? AND token_hash = ? AND used_at IS NULL`,
      [resetToken.user_id, tokenHash],
    );
    if (tokenResult.affectedRows !== 1) {
      throw new Error('Password reset token could not be consumed.');
    }

    await connection.commit();
    transactionStarted = false;
    return true;
  } catch (error) {
    if (transactionStarted) await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};

export const deletePasswordResetTokensForUser = async (userId, database = pool) => {
  await database.query(
    'DELETE FROM password_reset_tokens WHERE user_id = ? AND used_at IS NULL',
    [userId],
  );
};
