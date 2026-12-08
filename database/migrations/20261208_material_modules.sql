-- Tabel sub-bab berkonten untuk halaman detail materi (Fase 1).
-- Setiap baris = satu pelajaran: judul, ringkasan, rumus kunci,
-- contoh soal, dan pembahasan. Diisi oleh database/seed_material_modules.sql.
-- Run with the target database already selected.
CREATE TABLE IF NOT EXISTS material_modules (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  material_id      VARCHAR(40) NOT NULL,
  module_index     TINYINT UNSIGNED NOT NULL,
  title            VARCHAR(120) NOT NULL,
  summary          TEXT NOT NULL,
  key_formula      VARCHAR(255) NULL,
  example_problem  TEXT NOT NULL,
  example_solution TEXT NOT NULL,
  duration_minutes TINYINT UNSIGNED NOT NULL DEFAULT 5,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_mm_material_module (material_id, module_index),
  CONSTRAINT fk_mm_material
    FOREIGN KEY (material_id) REFERENCES materials (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
