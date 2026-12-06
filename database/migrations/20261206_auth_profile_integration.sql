-- Idempotent migration for auth, OAuth, profile, and password reset integration.
-- Run with the target database already selected.

SET @auth_integration_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'password' AND IS_NULLABLE = 'NO') = 1,
  'ALTER TABLE users MODIFY COLUMN password VARCHAR(255) NULL',
  'SELECT 1'
);
PREPARE auth_integration_stmt FROM @auth_integration_sql;
EXECUTE auth_integration_stmt;
DEALLOCATE PREPARE auth_integration_stmt;

SET @auth_integration_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'bio') = 0,
  'ALTER TABLE users ADD COLUMN bio TEXT NULL AFTER avatar',
  'SELECT 1'
);
PREPARE auth_integration_stmt FROM @auth_integration_sql;
EXECUTE auth_integration_stmt;
DEALLOCATE PREPARE auth_integration_stmt;

SET @auth_integration_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'reminder_enabled') = 0,
  'ALTER TABLE users ADD COLUMN reminder_enabled TINYINT(1) NOT NULL DEFAULT 0 AFTER daily_goal_minutes',
  'SELECT 1'
);
PREPARE auth_integration_stmt FROM @auth_integration_sql;
EXECUTE auth_integration_stmt;
DEALLOCATE PREPARE auth_integration_stmt;

SET @auth_integration_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'reminder_time') = 0,
  "ALTER TABLE users ADD COLUMN reminder_time VARCHAR(5) NOT NULL DEFAULT '16:00' AFTER reminder_enabled",
  'SELECT 1'
);
PREPARE auth_integration_stmt FROM @auth_integration_sql;
EXECUTE auth_integration_stmt;
DEALLOCATE PREPARE auth_integration_stmt;

SET @auth_integration_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'token_version') = 0,
  'ALTER TABLE users ADD COLUMN token_version INT UNSIGNED NOT NULL DEFAULT 0 AFTER reminder_time',
  'SELECT 1'
);
PREPARE auth_integration_stmt FROM @auth_integration_sql;
EXECUTE auth_integration_stmt;
DEALLOCATE PREPARE auth_integration_stmt;

CREATE TABLE IF NOT EXISTS user_oauth_identities (
  provider   VARCHAR(32) NOT NULL,
  subject    VARCHAR(255) COLLATE utf8mb4_bin NOT NULL,
  user_id    INT UNSIGNED NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (provider, subject),
  UNIQUE KEY uk_uoi_user_provider (user_id, provider),
  CONSTRAINT fk_uoi_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS password_reset_tokens (
  user_id    INT UNSIGNED NOT NULL,
  token_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at DATETIME NOT NULL,
  used_at    DATETIME NULL,
  PRIMARY KEY (user_id),
  UNIQUE KEY uk_prt_token_hash (token_hash),
  CONSTRAINT fk_prt_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
