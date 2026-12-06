-- Non-destructive profile, preference, and auth hardening migration.
-- Run with the target database already selected.

SET @profile_auth_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'bio') = 0,
  'ALTER TABLE users ADD COLUMN bio TEXT NULL AFTER avatar',
  'SELECT 1'
);
PREPARE profile_auth_stmt FROM @profile_auth_sql;
EXECUTE profile_auth_stmt;
DEALLOCATE PREPARE profile_auth_stmt;

SET @profile_auth_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'reminder_enabled') = 0,
  'ALTER TABLE users ADD COLUMN reminder_enabled TINYINT(1) NOT NULL DEFAULT 0 AFTER daily_goal_minutes',
  'SELECT 1'
);
PREPARE profile_auth_stmt FROM @profile_auth_sql;
EXECUTE profile_auth_stmt;
DEALLOCATE PREPARE profile_auth_stmt;

SET @profile_auth_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'reminder_time') = 0,
  "ALTER TABLE users ADD COLUMN reminder_time VARCHAR(5) NOT NULL DEFAULT '16:00' AFTER reminder_enabled",
  'SELECT 1'
);
PREPARE profile_auth_stmt FROM @profile_auth_sql;
EXECUTE profile_auth_stmt;
DEALLOCATE PREPARE profile_auth_stmt;

SET @profile_auth_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'token_version') = 0,
  'ALTER TABLE users ADD COLUMN token_version INT UNSIGNED NOT NULL DEFAULT 0 AFTER reminder_time',
  'SELECT 1'
);
PREPARE profile_auth_stmt FROM @profile_auth_sql;
EXECUTE profile_auth_stmt;
DEALLOCATE PREPARE profile_auth_stmt;

CREATE TABLE IF NOT EXISTS password_resets (
  id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id    INT UNSIGNED NOT NULL,
  token_hash CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  used_at    DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_password_resets_token (token_hash),
  KEY idx_password_resets_user (user_id, created_at),
  CONSTRAINT fk_password_resets_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
