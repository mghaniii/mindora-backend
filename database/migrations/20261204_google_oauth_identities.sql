-- Non-destructive migration for Google OAuth identities.
-- Run with the target database already selected.

SET @google_oauth_identity_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users'
     AND COLUMN_NAME = 'password' AND IS_NULLABLE = 'NO') = 1,
  'ALTER TABLE users MODIFY COLUMN password VARCHAR(255) NULL',
  'SELECT 1'
);
PREPARE google_oauth_identity_stmt FROM @google_oauth_identity_sql;
EXECUTE google_oauth_identity_stmt;
DEALLOCATE PREPARE google_oauth_identity_stmt;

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
