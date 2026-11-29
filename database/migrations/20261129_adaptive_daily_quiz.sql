-- Non-destructive migration for adaptive daily quiz assignments.
-- Run with the target database already selected.

CREATE TABLE IF NOT EXISTS daily_quiz_assignments (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id          INT UNSIGNED NOT NULL,
  quiz_date        DATE NOT NULL,
  exercise_id      VARCHAR(40) NOT NULL,
  topic_slug       VARCHAR(40) NOT NULL,
  topic_label      VARCHAR(80) NOT NULL,
  question_ids     JSON NOT NULL,
  difficulty_mix   JSON NOT NULL,
  selection_reason VARCHAR(180) NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_dqa_user_date_exercise (user_id, quiz_date, exercise_id),
  KEY idx_dqa_quiz_date (quiz_date),
  CONSTRAINT fk_dqa_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_dqa_exercise
    FOREIGN KEY (exercise_id) REFERENCES exercises (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
