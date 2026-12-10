-- ============================================================
--  MINDORA — SEED PRODUCTION (KONTEN SAJA)
--
--  Versi seed.sql TANPA akun demo dan TANPA data user.
--  Isi: levels, materials, exercises, quiz_questions,
--  diagnostic_questions, dan material_modules (34 sub-bab).
--  COCOK UNTUK DATABASE PRODUCTION yang lumayan bersih —
--  user asli mendaftar sendiri lewat aplikasi.
--
--  Cara pakai:
--    mysql -u root -p mindora_db < seed_production.sql
--    atau phpMyAdmin -> Import. Aman dijalankan ulang
--    (menggunakan ON DUPLICATE KEY UPDATE / DELETE+INSERT
--    hanya pada tabel konten; tabel user TIDAK disentuh).
--
--  Prasyarat: schema.sql + seluruh migrations/ sudah diimpor.
-- ============================================================

USE mindora_db;

SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM materials;
DELETE FROM diagnostic_questions;
DELETE FROM levels;

-- ------------------------------------------------------------
-- 1. LEVEL (tabel lookup gamifikasi)
-- ------------------------------------------------------------
INSERT INTO levels (level, min_xp, title) VALUES
  (1, 0,    'Pemula Penasaran'),
  (2, 200,  'Pelajar Konsisten'),
  (3, 500,  'Siswa Adaptif Mandiri'),
  (4, 900,  'Explorer Andal'),
  (5, 1400, 'Master Matematika');

-- ------------------------------------------------------------
-- 2. MATERIALS (katalog materi)
-- ------------------------------------------------------------
INSERT INTO materials
  (id, title, category, category_filter, description, chapter,
   total_modules, exercises_count, duration_minutes, xp_reward,
   prerequisite_id, required_level, sort_order)
VALUES
  ('mat-1', 'Operasi Pecahan Campuran', 'Bilangan Rasional', 'bilangan',
   'Mengenal pecahan campuran, menyamakan penyebut, lalu menyelesaikan penjumlahan, pengurangan, perkalian, pembagian, dan soal cerita pecahan.',
   'Bab 4 • Bilangan Rasional', 5, 2, 31, 100, NULL, NULL, 1),
  ('mat-2', 'Bilangan Bulat & Garis Bilangan', 'Bilangan Bulat', 'bilangan',
   'Memahami nilai bilangan bulat dan posisinya pada garis bilangan.',
   'Bab 2 • Bilangan Bulat', 6, 2, 20, 80, NULL, NULL, 2),
  ('mat-3', 'Pengenalan Variabel & Bentuk Aljabar', 'Aljabar Dasar', 'aljabar',
   'Mengenal variabel, suku sejenis, dan model matematika sederhana.',
   'Bab 5 • Aljabar', 5, 10, 35, 120, NULL, NULL, 3),
  ('mat-4', 'Persamaan Linear Satu Variabel', 'Aljabar Lanjutan', 'aljabar',
   'Menyelesaikan persamaan linear satu variabel dengan operasi pada kedua ruas.',
   'Bab 6 • Aljabar', 6, 8, 30, 100, 'mat-3', NULL, 4),
  ('mat-5', 'Keliling & Luas Bangun Datar', 'Geometri Spasial', 'geometri',
   'Menghitung keliling dan luas bangun datar: persegi, persegi panjang, segitiga, dan lingkaran.',
   'Bab 8 • Geometri', 7, 12, 40, 120, 'mat-3', NULL, 5),
  ('mat-6', 'Penyajian Data & Diagram Batang', 'Statistika', 'statistika',
   'Membaca dan menyajikan data dalam diagram batang, garis, dan tabel.',
   'Bab 10 • Statistika', 5, 8, 30, 100, NULL, 4, 6);

-- ------------------------------------------------------------
-- 3. EXERCISES + QUIZ QUESTIONS (9 exercise, 56 soal)
--    INSERT idempoten agar bank soal lama diperbarui tanpa dihapus.
-- ------------------------------------------------------------
INSERT INTO exercises
  (id, exercise_type, topic_slug, topic_label, title, description,
   questions_count, questions_label, duration_minutes, xp_reward,
   tag_label, tag_variant, icon_type, formula_title, formula_expression,
   phase, is_active)
VALUES
  ('lat-1', 'latihan', 'matriks', 'Matriks & Sistem Persamaan Linier (SPLDV)',
   'Penjumlahan & Perkalian Skalar Matriks',
   'Pondasi ordo matriks, elemen seletak, serta sifat asosiatif dasar.',
   6, NULL, 8, 40, NULL, NULL, 'matrix-grid',
   'Sifat Perkalian Skalar', 'k·(A + B) = k·A + k·B',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-2', 'latihan', 'matriks', 'Matriks & Sistem Persamaan Linier (SPLDV)',
   'Determinan & Invers Matriks 2×2',
   'Perhitungan determinan, sifat matriks singular, dan rumus invers.',
   8, NULL, 12, 60, NULL, NULL, 'matrix-determinant',
   'Rumus Determinan 2×2', 'det(M) = (a·d) - (b·c)',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-3', 'latihan', 'matriks', 'Matriks & Sistem Persamaan Linier (SPLDV)',
   'Aplikasi Matriks dalam SPLDV & Ekonomi',
   'Pemodelan konteks toko belanja dan sistem persamaan dua variabel.',
   5, NULL, 15, 75, NULL, NULL, 'chart-trend',
   'Solusi SPLDV Matriks', 'AX = B  ⇒  X = A⁻¹·B',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-4', 'latihan', 'matriks', 'Matriks & Sistem Persamaan Linier (SPLDV)',
   'Evaluasi Kesalahan Tanda Negatif Invers',
   'Kaji ulang kesalahan peletakan tanda minus diagonal samping.',
   3, '3 Soal Ulang', 5, NULL, 'Remediasi', 'danger', 'warning-refresh',
   'Rumus Invers 2×2', 'A⁻¹ = (1/det)·[d -b; -c a]',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-5', 'latihan', 'pecahan-campuran', 'Operasi Pecahan Campuran',
   'Mengubah & Menyamakan Pecahan Campuran',
   'Mengubah pecahan campuran ke pecahan biasa dan menyamakan penyebut.',
   6, NULL, 8, 40, NULL, NULL, 'pecahan-campuran',
   'Mengubah Pecahan Campuran', 'a b/c = (a·c + b)/c',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-6', 'latihan', 'pecahan-campuran', 'Operasi Pecahan Campuran',
   'Operasi & Soal Cerita Pecahan Campuran',
   'Penjumlahan, pengurangan, perkalian, pembagian, dan soal cerita pecahan.',
   6, NULL, 8, 40, NULL, NULL, 'pecahan-campuran',
   'Operasi Pecahan Campuran', 'a/b × c/d = (a·c)/(b·d); a/b ÷ c/d = a/b × d/c',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-7', 'latihan', 'bilangan-bulat', 'Bilangan Bulat & Garis Bilangan',
   'Bilangan Bulat & Garis Bilangan',
   'Membandingkan bilangan bulat, posisi pada garis bilangan, dan konteks sehari-hari.',
   6, NULL, 8, 40, NULL, NULL, 'bilangan-bulat',
   'Urutan pada Garis Bilangan', 'a < b ⇔ a berada di kiri b',
   'Fase F SMA • Matematika Wajib', 1),
  ('lat-8', 'latihan', 'bilangan-bulat', 'Bilangan Bulat & Garis Bilangan',
   'Operasi Bilangan Bulat & Nilai Mutlak',
   'Penjumlahan, pengurangan, perkalian, pembagian, dan nilai mutlak bilangan bulat.',
   6, NULL, 8, 40, NULL, NULL, 'bilangan-bulat',
   'Aturan Tanda & Nilai Mutlak', '(-a) × (-b) = ab; |a| = jarak a dari 0',
   'Fase F SMA • Matematika Wajib', 1),
  ('kuis-harian', 'kuis_harian', 'matriks', 'Matriks & Sistem Persamaan Linier (SPLDV)',
   'Kuis Harian: Matriks & Determinan 2×2',
   'Evaluasi pemahaman matriks dan determinan 2×2.',
   10, NULL, 15, 100, NULL, NULL, 'matrix-grid',
   'Rumus Determinan 2×2', 'det(M) = (a·d) - (b·c)',
   'Fase F SMA • Matematika Wajib', 1)
ON DUPLICATE KEY UPDATE
  exercise_type = VALUES(exercise_type),
  topic_slug = VALUES(topic_slug),
  topic_label = VALUES(topic_label),
  title = VALUES(title),
  description = VALUES(description),
  questions_count = VALUES(questions_count),
  questions_label = VALUES(questions_label),
  duration_minutes = VALUES(duration_minutes),
  xp_reward = VALUES(xp_reward),
  tag_label = VALUES(tag_label),
  tag_variant = VALUES(tag_variant),
  icon_type = VALUES(icon_type),
  formula_title = VALUES(formula_title),
  formula_expression = VALUES(formula_expression),
  phase = VALUES(phase),
  is_active = VALUES(is_active);

INSERT INTO quiz_questions
  (id, exercise_id, question_no, difficulty, points, text, options, correct_option, visual)
VALUES
  ('l1-1', 'lat-1', 1, 'mudah', 5,
   'Diketahui matriks {A} dan {B} seperti di bawah. Elemen baris ke-2 kolom ke-1 dari {A + B} adalah…',
   '[{"id":"A","label":"2"},{"id":"B","label":"3"},{"id":"C","label":"4"},{"id":"D","label":"9"}]', 'B',
   '{"matrices":[{"label":"A","rows":[[2,3],[1,4]]},{"label":"B","rows":[[1,0],[2,5]]}],"operator":"+"}'),
  ('l1-2', 'lat-1', 2, 'mudah', 5,
   'Hasil perkalian skalar {3A} memiliki elemen baris ke-1 kolom ke-2 sebesar…',
   '[{"id":"A","label":"-3"},{"id":"B","label":"3"},{"id":"C","label":"-1"},{"id":"D","label":"12"}]', 'A',
   '{"matrices":[{"label":"A","rows":[[2,-1],[0,4]]}]}'),
  ('l1-3', 'lat-1', 3, 'menengah', 10,
   'Jumlah elemen diagonal utama (trace) dari {A + B} adalah…',
   '[{"id":"A","label":"4"},{"id":"B","label":"5"},{"id":"C","label":"6"},{"id":"D","label":"10"}]', 'B',
   '{"matrices":[{"label":"A","rows":[[1,2],[3,4]]},{"label":"B","rows":[[0,1],[1,0]]}],"operator":"+"}'),
  ('l1-4', 'lat-1', 4, 'menengah', 10,
   'Elemen baris ke-2 kolom ke-2 dari {2A − B} adalah…',
   '[{"id":"A","label":"3"},{"id":"B","label":"2"},{"id":"C","label":"4"},{"id":"D","label":"5"}]', 'A',
   '{"matrices":[{"label":"A","rows":[[3,1],[2,2]]},{"label":"B","rows":[[1,0],[1,1]]}],"operator":"−"}'),
  ('l1-5', 'lat-1', 5, 'menengah', 10,
   'Sifat {(A + B) + C = A + (B + C)} pada penjumlahan matriks disebut sifat…',
   '[{"id":"A","label":"Komutatif"},{"id":"B","label":"Asosiatif"},{"id":"C","label":"Distributif"},{"id":"D","label":"Identitas"}]', 'B', NULL),
  ('l1-6', 'lat-1', 6, 'sulit', 15,
   'Jika {A = B}, maka nilai {x + y} adalah…',
   '[{"id":"A","label":"3"},{"id":"B","label":"4"},{"id":"C","label":"5"},{"id":"D","label":"6"}]', 'C',
   '{"matrices":[{"label":"A","rows":[["x",2],[3,4]]},{"label":"B","rows":[[1,2],[3,"y"]]}],"operator":"="}'),

  ('l2-1', 'lat-2', 1, 'mudah', 5,
   'Determinan dari matriks {M} adalah…',
   '[{"id":"A","label":"5"},{"id":"B","label":"6"},{"id":"C","label":"11"},{"id":"D","label":"-5"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[2,1],[3,4]]}]}'),
  ('l2-2', 'lat-2', 2, 'mudah', 5,
   'Matriks {M} disebut singular karena determinannya bernilai…',
   '[{"id":"A","label":"0"},{"id":"B","label":"1"},{"id":"C","label":"20"},{"id":"D","label":"40"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[5,2],[10,4]]}]}'),
  ('l2-3', 'lat-2', 3, 'menengah', 10,
   'Diketahui matriks {P} dan matriks {Q} di bawah ini. Jika determinan dari matriks hasil penjumlahan (P + Q) adalah ~k~, berapakah nilai dari {2k}?',
   '[{"id":"A","label":"30"},{"id":"B","label":"60"},{"id":"C","label":"54"},{"id":"D","label":"72"}]', 'B',
   '{"matrices":[{"label":"P","rows":[[4,-2],[3,1]]},{"label":"Q","rows":[[1,2],[0,5]]}],"operator":"+"}'),
  ('l2-4', 'lat-2', 4, 'menengah', 10,
   'Elemen baris ke-1 kolom ke-2 dari {M⁻¹} adalah…',
   '[{"id":"A","label":"1"},{"id":"B","label":"-1"},{"id":"C","label":"2"},{"id":"D","label":"-2"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[4,2],[3,1]]}]}'),
  ('l2-5', 'lat-2', 5, 'menengah', 10,
   'Determinan dari matriks {M} adalah…',
   '[{"id":"A","label":"10"},{"id":"B","label":"12"},{"id":"C","label":"14"},{"id":"D","label":"16"}]', 'C',
   '{"matrices":[{"label":"M","rows":[[3,-2],[1,4]]}]}'),
  ('l2-6', 'lat-2', 6, 'sulit', 15,
   'Jika {det(A) = 3} dan {det(B) = 4}, maka {det(AB)} sama dengan…',
   '[{"id":"A","label":"7"},{"id":"B","label":"12"},{"id":"C","label":"1"},{"id":"D","label":"81"}]', 'B', NULL),
  ('l2-7', 'lat-2', 7, 'sulit', 15,
   'Matriks {M} tidak memiliki invers (singular). Nilai {x} yang memenuhi adalah…',
   '[{"id":"A","label":"1"},{"id":"B","label":"2"},{"id":"C","label":"3"},{"id":"D","label":"6"}]', 'A',
   '{"matrices":[{"label":"M","rows":[["2x",3],[4,6]]}]}'),
  ('l2-8', 'lat-2', 8, 'sulit', 15,
   'Elemen baris ke-2 kolom ke-1 dari {M⁻¹} adalah…',
   '[{"id":"A","label":"2"},{"id":"B","label":"-2"},{"id":"C","label":"5"},{"id":"D","label":"-5"}]', 'B',
   '{"matrices":[{"label":"M","rows":[[1,2],[2,5]]}]}'),

  ('l3-1', 'lat-3', 1, 'menengah', 10,
   'Harga {2 buku + 1 pensil} adalah Rp8.000, sedangkan {1 buku + 2 pensil} Rp7.000. Jika dimodelkan sebagai {AX = B}, harga satu buku adalah…',
   '[{"id":"A","label":"Rp2.000"},{"id":"B","label":"Rp3.000"},{"id":"C","label":"Rp4.000"},{"id":"D","label":"Rp5.000"}]', 'B', NULL),
  ('l3-2', 'lat-3', 2, 'menengah', 10,
   'Determinan matriks koefisien dari sistem {2x + y = 8.000} dan {x + 2y = 7.000} adalah…',
   '[{"id":"A","label":"1"},{"id":"B","label":"2"},{"id":"C","label":"3"},{"id":"D","label":"5"}]', 'C', NULL),
  ('l3-3', 'lat-3', 3, 'sulit', 15,
   'Toko roti menjual paket {3 roti + 2 susu} seharga Rp24.000 dan {1 roti + 3 susu} seharga Rp22.000. Harga satu susu adalah…',
   '[{"id":"A","label":"Rp4.000"},{"id":"B","label":"Rp5.000"},{"id":"C","label":"Rp6.000"},{"id":"D","label":"Rp7.000"}]', 'C', NULL),
  ('l3-4', 'lat-3', 4, 'sulit', 15,
   'Sistem {AX = B} dengan matriks {A} di bawah dan {B} = [5; 1] memiliki solusi {x} dan {y}. Nilai {x · y} adalah…',
   '[{"id":"A","label":"5"},{"id":"B","label":"6"},{"id":"C","label":"8"},{"id":"D","label":"9"}]', 'B',
   '{"matrices":[{"label":"A","rows":[[1,1],[2,-1]]}]}'),
  ('l3-5', 'lat-3', 5, 'menengah', 10,
   'Sistem persamaan linear {AX = B} memiliki solusi tunggal jika dan hanya jika…',
   '[{"id":"A","label":"det(A) = 0"},{"id":"B","label":"det(A) ≠ 0"},{"id":"C","label":"A matriks nol"},{"id":"D","label":"B matriks nol"}]', 'B', NULL),

  ('l4-1', 'lat-4', 1, 'mudah', 5,
   'Pada invers matriks {M}, elemen baris ke-1 kolom ke-2 bernilai…',
   '[{"id":"A","label":"-3/5"},{"id":"B","label":"3/5"},{"id":"C","label":"-1/5"},{"id":"D","label":"4/5"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[2,3],[1,4]]}]}'),
  ('l4-2', 'lat-4', 2, 'menengah', 10,
   'Rumus invers {A⁻¹ = (1/det(A))·adj(A)}. Untuk {A} = [a b; c d], elemen diagonal samping pada adj(A) bertanda…',
   '[{"id":"A","label":"Positif keduanya"},{"id":"B","label":"Negatif keduanya"},{"id":"C","label":"a positif, d negatif"},{"id":"D","label":"b positif, c negatif"}]', 'B', NULL),
  ('l4-3', 'lat-4', 3, 'menengah', 10,
   'Elemen baris ke-1 kolom ke-2 dari {M⁻¹} adalah…',
   '[{"id":"A","label":"3"},{"id":"B","label":"-3"},{"id":"C","label":"7"},{"id":"D","label":"-2"}]', 'B',
   '{"matrices":[{"label":"M","rows":[[1,3],[2,7]]}]}'),

  ('l5-1', 'lat-5', 1, 'mudah', 5,
   'Bentuk pecahan biasa dari {2 3/4} adalah…',
   '[{"id":"A","label":"9/4"},{"id":"B","label":"11/4"},{"id":"C","label":"8/4"},{"id":"D","label":"5/4"}]', 'B', NULL),
  ('l5-2', 'lat-5', 2, 'mudah', 5,
   'Bentuk pecahan campuran dari {17/5} adalah…',
   '[{"id":"A","label":"3 1/5"},{"id":"B","label":"2 2/5"},{"id":"C","label":"3 2/5"},{"id":"D","label":"2 3/5"}]', 'C', NULL),
  ('l5-3', 'lat-5', 3, 'mudah', 5,
   'KPK dari penyebut {4} dan {6} adalah…',
   '[{"id":"A","label":"10"},{"id":"B","label":"12"},{"id":"C","label":"18"},{"id":"D","label":"24"}]', 'B', NULL),
  ('l5-4', 'lat-5', 4, 'menengah', 10,
   'Hasil dari {1/4 + 2/3} adalah…',
   '[{"id":"A","label":"3/7"},{"id":"B","label":"8/12"},{"id":"C","label":"11/12"},{"id":"D","label":"3/12"}]', 'C', NULL),
  ('l5-5', 'lat-5', 5, 'menengah', 10,
   'Perbandingan yang benar antara {3/4} dan {5/6} adalah…',
   '[{"id":"A","label":"3/4 > 5/6"},{"id":"B","label":"3/4 < 5/6"},{"id":"C","label":"3/4 = 5/6"},{"id":"D","label":"Tidak dapat dibandingkan"}]', 'B', NULL),
  ('l5-6', 'lat-5', 6, 'sulit', 15,
   'Urutan dari terkecil ke terbesar untuk {2 1/2}, {7/3}, dan {2 2/5} adalah…',
   '[{"id":"A","label":"2 1/2, 2 2/5, 7/3"},{"id":"B","label":"7/3, 2 1/2, 2 2/5"},{"id":"C","label":"7/3, 2 2/5, 2 1/2"},{"id":"D","label":"2 2/5, 7/3, 2 1/2"}]', 'C', NULL),

  ('l6-1', 'lat-6', 1, 'mudah', 5,
   'Hasil dari {1 1/2 + 2 1/2} adalah…',
   '[{"id":"A","label":"3 1/2"},{"id":"B","label":"4"},{"id":"C","label":"4 1/2"},{"id":"D","label":"3"}]', 'B', NULL),
  ('l6-2', 'lat-6', 2, 'mudah', 5,
   'Hasil dari {3/4 × 2/5} adalah…',
   '[{"id":"A","label":"5/9"},{"id":"B","label":"6/9"},{"id":"C","label":"3/10"},{"id":"D","label":"5/20"}]', 'C', NULL),
  ('l6-3', 'lat-6', 3, 'menengah', 10,
   'Hasil dari {2 1/3 + 1 1/6} adalah…',
   '[{"id":"A","label":"3 1/6"},{"id":"B","label":"3 1/3"},{"id":"C","label":"3 1/2"},{"id":"D","label":"4"}]', 'C', NULL),
  ('l6-4', 'lat-6', 4, 'menengah', 10,
   'Hasil dari {3 1/2 − 1 3/4} adalah…',
   '[{"id":"A","label":"1 1/4"},{"id":"B","label":"1 1/2"},{"id":"C","label":"1 3/4"},{"id":"D","label":"2 1/4"}]', 'C', NULL),
  ('l6-5', 'lat-6', 5, 'sulit', 15,
   'Hasil dari {2/3 ÷ 4/9} adalah…',
   '[{"id":"A","label":"8/27"},{"id":"B","label":"1 1/2"},{"id":"C","label":"2/3"},{"id":"D","label":"3"}]', 'B', NULL),
  ('l6-6', 'lat-6', 6, 'sulit', 15,
   'Ibu memiliki {3/4} kg gula lalu memakai {1/3} kg. Sisa gula ibu adalah…',
   '[{"id":"A","label":"1/12 kg"},{"id":"B","label":"1/3 kg"},{"id":"C","label":"5/12 kg"},{"id":"D","label":"1/2 kg"}]', 'C', NULL),

  ('l7-1', 'lat-7', 1, 'mudah', 5,
   'Bilangan bulat terkecil di antara pilihan berikut adalah…',
   '[{"id":"A","label":"-5"},{"id":"B","label":"-2"},{"id":"C","label":"0"},{"id":"D","label":"3"}]', 'A', NULL),
  ('l7-2', 'lat-7', 2, 'mudah', 5,
   'Urutan bilangan {-2}, {0}, dan {3} dari yang terkecil adalah…',
   '[{"id":"A","label":"-2, 0, 3"},{"id":"B","label":"0, -2, 3"},{"id":"C","label":"3, 0, -2"},{"id":"D","label":"-2, 3, 0"}]', 'A', NULL),
  ('l7-3', 'lat-7', 3, 'mudah', 5,
   'Lawan dari bilangan {-7} adalah…',
   '[{"id":"A","label":"-7"},{"id":"B","label":"0"},{"id":"C","label":"7"},{"id":"D","label":"14"}]', 'C', NULL),
  ('l7-4', 'lat-7', 4, 'menengah', 10,
   'Suhu ruangan {5°C} lalu turun {9°C}. Suhu akhir ruangan adalah…',
   '[{"id":"A","label":"4°C"},{"id":"B","label":"-4°C"},{"id":"C","label":"14°C"},{"id":"D","label":"-14°C"}]', 'B', NULL),
  ('l7-5', 'lat-7', 5, 'menengah', 10,
   'Pada garis bilangan, bilangan {-3} berada di … bilangan {2}.',
   '[{"id":"A","label":"kanan"},{"id":"B","label":"kiri"},{"id":"C","label":"tepat di"},{"id":"D","label":"Tidak dapat ditentukan"}]', 'B', NULL),
  ('l7-6', 'lat-7', 6, 'sulit', 15,
   'Sebuah titik berada {5} satuan di kiri angka {2} pada garis bilangan. Bilangan tersebut adalah…',
   '[{"id":"A","label":"-7"},{"id":"B","label":"-3"},{"id":"C","label":"3"},{"id":"D","label":"7"}]', 'B', NULL),

  ('l8-1', 'lat-8', 1, 'mudah', 5,
   'Hasil dari {(-6) + 9} adalah…',
   '[{"id":"A","label":"-15"},{"id":"B","label":"-3"},{"id":"C","label":"3"},{"id":"D","label":"15"}]', 'C', NULL),
  ('l8-2', 'lat-8', 2, 'mudah', 5,
   'Hasil dari {7 − (-4)} adalah…',
   '[{"id":"A","label":"3"},{"id":"B","label":"-11"},{"id":"C","label":"11"},{"id":"D","label":"-3"}]', 'C', NULL),
  ('l8-3', 'lat-8', 3, 'menengah', 10,
   'Hasil dari {(-5) × 4} adalah…',
   '[{"id":"A","label":"20"},{"id":"B","label":"-20"},{"id":"C","label":"-9"},{"id":"D","label":"9"}]', 'B', NULL),
  ('l8-4', 'lat-8', 4, 'menengah', 10,
   'Hasil dari {(-24) ÷ (-6)} adalah…',
   '[{"id":"A","label":"-4"},{"id":"B","label":"4"},{"id":"C","label":"18"},{"id":"D","label":"-18"}]', 'B', NULL),
  ('l8-5', 'lat-8', 5, 'sulit', 15,
   'Hasil dari {|-9| + |3|} adalah…',
   '[{"id":"A","label":"-12"},{"id":"B","label":"-6"},{"id":"C","label":"6"},{"id":"D","label":"12"}]', 'D', NULL),
  ('l8-6', 'lat-8', 6, 'sulit', 15,
   'Jika {|x| = 4}, nilai {x} yang mungkin adalah…',
   '[{"id":"A","label":"hanya 4"},{"id":"B","label":"hanya -4"},{"id":"C","label":"-4 dan 4"},{"id":"D","label":"0 dan 4"}]', 'C', NULL),

  ('kh-1', 'kuis-harian', 1, 'mudah', 5,
   'Ordo dari matriks {M} di bawah adalah…',
   '[{"id":"A","label":"2×2"},{"id":"B","label":"2×3"},{"id":"C","label":"3×2"},{"id":"D","label":"3×3"}]', 'B',
   '{"matrices":[{"label":"M","rows":[[2,3,1],[4,0,5]]}]}'),
  ('kh-2', 'kuis-harian', 2, 'mudah', 5,
   'Determinan dari matriks {M} adalah…',
   '[{"id":"A","label":"10"},{"id":"B","label":"12"},{"id":"C","label":"14"},{"id":"D","label":"2"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[3,1],[2,4]]}]}'),
  ('kh-3', 'kuis-harian', 3, 'menengah', 10,
   'Diketahui matriks {P} dan matriks {Q} di bawah ini. Jika determinan dari matriks hasil penjumlahan (P + Q) adalah ~k~, berapakah nilai dari {2k}?',
   '[{"id":"A","label":"30"},{"id":"B","label":"60"},{"id":"C","label":"54"},{"id":"D","label":"72"}]', 'B',
   '{"matrices":[{"label":"P","rows":[[4,-2],[3,1]]},{"label":"Q","rows":[[1,2],[0,5]]}],"operator":"+"}'),
  ('kh-4', 'kuis-harian', 4, 'menengah', 10,
   'Jumlah elemen diagonal utama (trace) dari {A + B} adalah…',
   '[{"id":"A","label":"4"},{"id":"B","label":"5"},{"id":"C","label":"6"},{"id":"D","label":"10"}]', 'B',
   '{"matrices":[{"label":"A","rows":[[1,2],[3,4]]},{"label":"B","rows":[[0,1],[1,0]]}],"operator":"+"}'),
  ('kh-5', 'kuis-harian', 5, 'menengah', 10,
   'Elemen baris ke-1 kolom ke-2 dari {M⁻¹} adalah…',
   '[{"id":"A","label":"1"},{"id":"B","label":"-1"},{"id":"C","label":"2"},{"id":"D","label":"-2"}]', 'A',
   '{"matrices":[{"label":"M","rows":[[4,2],[3,1]]}]}'),
  ('kh-6', 'kuis-harian', 6, 'sulit', 15,
   'Matriks {M} tidak memiliki invers (singular). Nilai {x} yang memenuhi adalah…',
   '[{"id":"A","label":"1"},{"id":"B","label":"2"},{"id":"C","label":"3"},{"id":"D","label":"6"}]', 'A',
   '{"matrices":[{"label":"M","rows":[["2x",3],[4,6]]}]}'),
  ('kh-7', 'kuis-harian', 7, 'menengah', 10,
   'Harga {2 buku + 1 pensil} adalah Rp8.000, sedangkan {1 buku + 2 pensil} Rp7.000. Jika dimodelkan sebagai {AX = B}, harga satu buku adalah…',
   '[{"id":"A","label":"Rp2.000"},{"id":"B","label":"Rp3.000"},{"id":"C","label":"Rp4.000"},{"id":"D","label":"Rp5.000"}]', 'B', NULL),
  ('kh-8', 'kuis-harian', 8, 'mudah', 5,
   'Hasil perkalian skalar {3A} memiliki elemen baris ke-1 kolom ke-2 sebesar…',
   '[{"id":"A","label":"-3"},{"id":"B","label":"3"},{"id":"C","label":"-1"},{"id":"D","label":"12"}]', 'A',
   '{"matrices":[{"label":"A","rows":[[2,-1],[0,4]]}]}'),
  ('kh-9', 'kuis-harian', 9, 'sulit', 15,
   'Jika {det(A) = 3} dan {det(B) = 4}, maka {det(AB)} sama dengan…',
   '[{"id":"A","label":"7"},{"id":"B","label":"12"},{"id":"C","label":"1"},{"id":"D","label":"81"}]', 'B', NULL),
  ('kh-10', 'kuis-harian', 10, 'menengah', 10,
   'Elemen baris ke-1 kolom ke-2 dari {M⁻¹} adalah…',
   '[{"id":"A","label":"3"},{"id":"B","label":"-3"},{"id":"C","label":"7"},{"id":"D","label":"-2"}]', 'B',
   '{"matrices":[{"label":"M","rows":[[1,3],[2,7]]}]}')
ON DUPLICATE KEY UPDATE
  exercise_id = VALUES(exercise_id),
  question_no = VALUES(question_no),
  difficulty = VALUES(difficulty),
  points = VALUES(points),
  text = VALUES(text),
  options = VALUES(options),
  correct_option = VALUES(correct_option),
  visual = VALUES(visual);

-- ------------------------------------------------------------
-- 4. SOAL DIAGNOSTIK (10 soal terbaru)
--    id dibuat eksplisit (1-10) supaya import ulang tidak
--    menggeser id — frontend mengirim questionId numerik yang
--    harus cocok dengan id ini.
--    Kunci jawaban: B, C, C, C, C, C, B, C, C, C
-- ------------------------------------------------------------
INSERT INTO diagnostic_questions
  (id, no_soal, topik, category, pertanyaan, options, jawaban_benar,
   instruction, alert_message, steps_header, steps_badge, steps, final_result, hint, hint_tag)
VALUES
  (1, 1, 'Penjumlahan', 'PENJUMLAHAN', 'Hasil dari 25 + 35 adalah ...',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '50', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '60', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'C', 'label', '65', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'D', 'label', '70', 'isCorrect', FALSE)),
   'B',
   'Pilih satu jawaban yang paling tepat untuk operasi penjumlahan di atas.',
   'Jumlahkan digit satuan terlebih dahulu, lalu puluhan beserta simpanannya.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Kolom Satuan', 'formula', '5 + 5',
       'description', 'Hitung digit satuan: 5 + 5 = 10. Tulis 0 pada kolom satuan, simpan 1 di kolom puluhan.'),
     JSON_OBJECT('step', 2, 'title', 'Kolom Puluhan Bersama Simpanan', 'formula', '1 + 2 + 3',
       'description', 'Jumlahkan simpanan bersama digit puluhan: 1 + 2 + 3 = 6. Tulis 6 pada kolom puluhan.'),
     JSON_OBJECT('step', 3, 'title', 'Gabungkan Hasil', 'formula', '60 + 0',
       'description', 'Gabungkan nilai puluhan dan satuan: 60 + 0 = 60.')),
   JSON_OBJECT('equation', '25 + 35 = 60', 'correctOptionLabel', 'Jawaban Benar: Opsi B'),
   'Pisahkan nilai tempat: (20 + 30) + (5 + 5) = 50 + 10 = 60.',
   'Dekomposisi Nilai Tempat'),

  (2, 2, 'Pengurangan', 'PENGURANGAN', 'Hasil dari 100 − 45 adalah ...',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '45', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '50', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '55', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '65', 'isCorrect', FALSE)),
   'C',
   'Tentukan hasil pengurangan bilangan di atas dengan teliti.',
   'Perhatikan teknik meminjam saat digit satuan lebih kecil dari pengurang.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Kurangkan Satuan dengan Pinjaman', 'formula', '10 − 5',
       'description', 'Satuan 0 tidak dapat dikurangi 5, pinjam 1 puluhan: 10 − 5 = 5.'),
     JSON_OBJECT('step', 2, 'title', 'Kurangkan Puluhan Setelah Dipinjam', 'formula', '9 − 4',
       'description', 'Puluhan 10 berkurang 1 menjadi 9: 9 − 4 = 5.'),
     JSON_OBJECT('step', 3, 'title', 'Periksa Ratusan', 'formula', '1 − 1 = 0',
       'description', 'Ratusan 1 habis dipinjam sehingga menjadi 0. Hasil akhir 55.')),
   JSON_OBJECT('equation', '100 − 45 = 55', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   '100 − 45 = 100 − 40 − 5 = 60 − 5 = 55.',
   'Pengurangan Bertahap'),

  (3, 3, 'Perkalian', 'PERKALIAN', 'Jika satu barang berharga Rp5.000, berapa harga 4 barang?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', 'Rp10.000', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', 'Rp15.000', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', 'Rp20.000', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', 'Rp25.000', 'isCorrect', FALSE)),
   'C',
   'Hitung total harga dengan mengalikan harga satuan dan jumlah barang.',
   'Total harga = harga satu barang × banyak barang.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Identifikasi Harga Satuan', 'formula', 'Rp5.000',
       'description', 'Harga satu barang adalah Rp5.000.'),
     JSON_OBJECT('step', 2, 'title', 'Kalikan dengan Jumlah Barang', 'formula', '5.000 × 4',
       'description', 'Total harga = harga satuan × jumlah barang: 5.000 × 4 = 20.000.')),
   JSON_OBJECT('equation', '5.000 × 4 = 20.000', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   '5.000 × 4 = 5 × 4 ribu = 20 ribu.',
   'Perkalian Ribuan'),

  (4, 4, 'Perkalian', 'PERKALIAN', 'Hasil dari 12 × 8 adalah ...',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '86', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '92', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '96', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '108', 'isCorrect', FALSE)),
   'C',
   'Hitunglah hasil perkalian bilangan di atas.',
   'Uraikan 12 menjadi 10 + 2 sebelum mengalikan.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Kalikan Nilai Puluhan', 'formula', '10 × 8',
       'description', 'Kalikan digit puluhan dengan pengali: 10 × 8 = 80.'),
     JSON_OBJECT('step', 2, 'title', 'Kalikan Nilai Satuan', 'formula', '2 × 8',
       'description', 'Kalikan digit satuan dengan pengali: 2 × 8 = 16.'),
     JSON_OBJECT('step', 3, 'title', 'Jumlahkan Kedua Hasil', 'formula', '80 + 16',
       'description', 'Jumlahkan hasil perkalian puluhan dan satuan: 80 + 16 = 96.')),
   JSON_OBJECT('equation', '12 × 8 = 96', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   '(10 × 8) + (2 × 8) = 80 + 16 = 96.',
   'Distributif Perkalian'),

  (5, 5, 'Pembagian', 'PEMBAGIAN', 'Hasil dari 144 ÷ 12 adalah ...',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '10', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '11', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '12', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '14', 'isCorrect', FALSE)),
   'C',
   'Tentukan hasil pembagian di atas.',
   'Gunakan hubungan kebalikan antara perkalian dan pembagian.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Cari Faktor Pengali', 'formula', '12 × ? = 144',
       'description', 'Pembagian adalah kebalikan perkalian: cari angka yang jika dikali 12 menghasilkan 144.'),
     JSON_OBJECT('step', 2, 'title', 'Uji Perkalian', 'formula', '12 × 12',
       'description', '12 × 12 = 144, maka 144 ÷ 12 = 12.')),
   JSON_OBJECT('equation', '144 ÷ 12 = 12', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   'Ingat kuadrat: 12 × 12 = 144.',
   'Kebalikan Perkalian'),

  (6, 6, 'Pengurangan', 'PENGURANGAN', 'Jika terdapat 50 data dan 20 data dihapus, berapa data yang tersisa?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '20', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '25', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '30', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '35', 'isCorrect', FALSE)),
   'C',
   'Terjemahkan cerita menjadi operasi pengurangan lalu hitung hasilnya.',
   'Data yang dihapus mengurangi jumlah data awal.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Model Matematika', 'formula', '50 − 20',
       'description', 'Data tersisa = data awal − data yang dihapus.'),
     JSON_OBJECT('step', 2, 'title', 'Hitung Selisih', 'formula', '50 − 20 = 30',
       'description', '50 − 20 = 30, jadi data yang tersisa 30.')),
   JSON_OBJECT('equation', '50 − 20 = 30', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   'Kurangi puluhan: 5 puluh − 2 puluh = 3 puluh.',
   'Pengurangan Puluhan'),

  (7, 7, 'Penjumlahan Pecahan', 'PECAHAN', 'Berapa hasil dari ¾ + ¼?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '½', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '1', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'C', 'label', '1½', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'D', 'label', '2', 'isCorrect', FALSE)),
   'B',
   'Jumlahkan kedua pecahan di atas.',
   'Jika penyebut sudah sama, jumlahkan pembilangnya saja.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Periksa Penyebut', 'formula', '3/4 + 1/4',
       'description', 'Kedua pecahan sudah berpenyebut sama (4), sehingga pembilang dapat langsung dijumlahkan.'),
     JSON_OBJECT('step', 2, 'title', 'Jumlahkan Pembilang', 'formula', '(3 + 1)/4',
       'description', '3 + 1 = 4, sehingga hasilnya 4/4.'),
     JSON_OBJECT('step', 3, 'title', 'Sederhanakan', 'formula', '4/4 = 1',
       'description', 'Pecahan dengan pembilang dan penyebut sama bernilai 1.')),
   JSON_OBJECT('equation', '¾ + ¼ = 1', 'correctOptionLabel', 'Jawaban Benar: Opsi B'),
   'Penyebut sama: jumlahkan pembilang saja, (3 + 1)/4 = 4/4 = 1.',
   'Penyebut Sama'),

  (8, 8, 'Rata-rata', 'STATISTIKA', 'Jika nilai 70, 80, dan 90 dijumlahkan lalu dibagi 3, berapa rata-ratanya?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '70', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '75', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '80', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '85', 'isCorrect', FALSE)),
   'C',
   'Hitung rata-rata dengan menjumlahkan nilai lalu membaginya dengan banyak data.',
   'Rata-rata = total nilai ÷ jumlah data.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Jumlahkan Semua Nilai', 'formula', '70 + 80 + 90',
       'description', '70 + 80 + 90 = 240.'),
     JSON_OBJECT('step', 2, 'title', 'Bagi dengan Banyak Data', 'formula', '240 ÷ 3',
       'description', '240 ÷ 3 = 80, jadi rata-ratanya 80.')),
   JSON_OBJECT('equation', '(70 + 80 + 90) ÷ 3 = 80', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   'Rata-rata = jumlah nilai ÷ banyak data = 240 ÷ 3 = 80.',
   'Rumus Rata-rata'),

  (9, 9, 'Persentase', 'PERSENTASE', 'Sebuah database menyimpan 200 data mahasiswa. Jika 25% merupakan mahasiswa semester 4, berapa jumlahnya?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '25', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '40', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '50', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '75', 'isCorrect', FALSE)),
   'C',
   'Hitung 25% dari 200 data mahasiswa.',
   'Persen berarti per seratus: 25% = 25/100.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Ubah Persen Menjadi Pecahan', 'formula', '25% = 25/100',
       'description', '25% = 25/100 = 1/4.'),
     JSON_OBJECT('step', 2, 'title', 'Kalikan dengan Total Data', 'formula', '1/4 × 200',
       'description', '1/4 × 200 = 50, jadi mahasiswa semester 4 sebanyak 50.')),
   JSON_OBJECT('equation', '25% × 200 = 50', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   '25% itu seperempat: 200 ÷ 4 = 50.',
   'Persen ke Pecahan'),

  (10, 10, 'Perkalian', 'PERKALIAN', 'Jika terdapat 5 kelompok dan setiap kelompok memiliki 12 anggota, berapa total anggotanya?',
   JSON_ARRAY(
     JSON_OBJECT('id', 'A', 'label', '50', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'B', 'label', '55', 'isCorrect', FALSE),
     JSON_OBJECT('id', 'C', 'label', '60', 'isCorrect', TRUE),
     JSON_OBJECT('id', 'D', 'label', '65', 'isCorrect', FALSE)),
   'C',
   'Hitung total anggota dengan mengalikan banyak kelompok dan anggota tiap kelompok.',
   'Total = banyak kelompok × anggota per kelompok.',
   'CARA PENYELESAIAN BERSUSUN', 'Langkah demi Langkah',
   JSON_ARRAY(
     JSON_OBJECT('step', 1, 'title', 'Model Perkalian', 'formula', '5 × 12',
       'description', 'Total anggota = banyak kelompok × anggota per kelompok.'),
     JSON_OBJECT('step', 2, 'title', 'Hitung Hasil', 'formula', '5 × 12 = 60',
       'description', '5 × 12 = 60, jadi total anggota 60.')),
   JSON_OBJECT('equation', '5 × 12 = 60', 'correctOptionLabel', 'Jawaban Benar: Opsi C'),
   '5 × 12 = 5 × 10 + 5 × 2 = 50 + 10 = 60.',
   'Distributif Perkalian');

SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- 5. SUB-BAB MATERI (material_modules, 34 sub-bab)
-- ------------------------------------------------------------
DELETE FROM material_modules;
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES
  ('mat-1', 1, 'Apa Itu Pecahan Campuran?',
   'Bayangkan kamu sedang belanja. Resep kue meminta 1 1/2 kg gula, perjalanan ke rumah teman memakan waktu 2 1/4 jam, dan kain yang dibeli panjangnya 3 2/5 meter. Kalau ditulis 3/2 atau 9/4, orang lain perlu menghitung dulu. Bentuk “satu setengah” atau “dua seperempat” jauh lebih cepat dipahami. Dari kebiasaan inilah lahir pecahan campuran.
Jadi, pecahan campuran adalah gabungan bilangan bulat dan pecahan biasa. Angka 2 1/3 dibaca “dua dan sepertiga”, artinya 2 + 1/3, bukan 2 × 1/3. Karena itu 1 1/2 kg sama dengan 1 kg ditambah 1/2 kg.
Rumus a b/c = (a·c + b)/c sebenarnya hanya cara cepat menuliskannya. Satu bilangan bulat a sama dengan a·c/c, jadi a + b/c = a·c/c + b/c = (a·c + b)/c. Sebaliknya, kalau pembilang dibagi penyebut, hasil baginya menjadi bilangan bulat dan sisanya menjadi pembilang pecahan. Contoh, 2 1/3 = (2·3 + 1)/3 = 7/3, dan 7 ÷ 3 = 2 sisa 1, sehingga kembali menjadi 2 1/3. Keduanya bilangan yang sama, hanya ditulis dengan dua cara.',
   'a b/c = (a·c + b)/c',
   'Tuliskan 3 2/5 dalam bentuk pecahan biasa, lalu kembalikan 17/4 menjadi pecahan campuran.',
   '3 2/5 = 3 + 2/5. Karena 3 = 15/5, maka 3 2/5 = 15/5 + 2/5 = 17/5.
17 dibagi 4 = 4 bersisa 1. Bagian bulatnya 4, sedangkan sisa 1 menjadi pembilang, sehingga 17/4 = 4 1/4.',
   6),
  ('mat-1', 2, 'Menyamakan Penyebut Pecahan',
   'Bayangkan kamu punya 1/4 kue dan temanmu membawa 2/3 kue. Keduanya tidak bisa langsung dijumlah seperti 3 apel ditambah 2 jeruk, karena ukuran potongannya berbeda. Penyebut pada pecahan menunjukkan ukuran potongan itu.
Jadi, pecahan baru bisa dijumlahkan atau dikurangkan setelah penyebutnya sama. Menyamakan penyebut artinya memotong ulang kedua bagian dengan ukuran yang sama, tanpa mengurangi atau menambah jumlah kue. Setelah ukurannya sama, pembilangnya tinggal dijumlahkan atau dikurangkan.
Mengapa memakai KPK? KPK adalah kelipatan terkecil yang sama-sama dimiliki kedua penyebut, sehingga potongan yang dibuat paling sedikit dan angkanya tidak terlalu besar. Nilai pecahan tidak berubah karena mengalikan pembilang dan penyebut dengan bilangan yang sama artinya mengalikan dengan 1. Misalnya 1/4 = (1·3)/(4·3) = 3/12, dan 2/3 = (2·4)/(3·4) = 8/12. Jadi 1/4 + 2/3 = 3/12 + 8/12 = 11/12.',
   'a/b ± c/d = (a·(K/b) ± c·(K/d))/K, dengan K = KPK(b, d)',
   'Hitung 1/4 + 2/3.',
   'KPK(4, 3) = 12. Karena 12/4 = 3, maka 1/4 = (1·3)/(4·3) = 3/12. Karena 12/3 = 4, maka 2/3 = (2·4)/(3·4) = 8/12. Penyebutnya kini sama, jadi jumlahkan pembilangnya: 3/12 + 8/12 = 11/12. Nilai pecahan tidak berubah karena masing-masing dikalikan 3/3 dan 4/4, yang sama dengan 1.',
   6),
  ('mat-1', 3, 'Penjumlahan & Pengurangan Pecahan Campuran',
   'Bayangkan ibu membeli 2 1/3 kg gula, lalu menambah 1 1/6 kg. Di bengkel, sebatang kayu 3 1/2 m dipotong 1 3/4 m. Angka-angka seperti ini muncul di timbangan dan meteran, jadi kita perlu bisa menjumlahkan dan menguranginya.
Jadi, karena 2 1/3 berarti 2 + 1/3, kita bisa menghitung bagian bulat dan bagian pecahannya secara terpisah, lalu menggabungkannya lagi. Cara lain adalah mengubah semuanya menjadi pecahan biasa lebih dulu. Kedua cara hasilnya sama karena urutan dan pengelompokan penjumlahan tidak mengubah hasil. Memisahkan bagian bulat biasanya lebih cepat karena angkanya tetap kecil.
Rumus a b/c ± d e/f = (a ± d) + (b/c ± e/f) bekerja dengan cara itu: bilangan bulat dikumpulkan dengan bilangan bulat, pecahan dengan pecahan. Penyebut pecahan disamakan lebih dulu. Kalau hasil pecahannya negatif, pinjam 1 dari bagian bulat, sama seperti meminjam 1 puluhan saat mengurangi bilangan bulat. Contoh: 2 1/3 + 1 1/6 = (2 + 1) + (2/6 + 1/6) = 3 + 3/6 = 3 1/2.',
   'a b/c ± d e/f = (a ± d) + (b/c ± e/f), setelah penyebut disamakan',
   'Hitung 2 1/3 + 1 1/6.',
   'KPK(3, 6) = 6, sehingga 1/3 = 2/6. Bagian bulat: 2 + 1 = 3. Bagian pecahan: 1/3 + 1/6 = 2/6 + 1/6 = 3/6 = 1/2. Satukan kembali: 3 + 1/2 = 3 1/2.
Bisa juga melalui pecahan biasa: 2 1/3 = 7/3 = 14/6 dan 1 1/6 = 7/6, sehingga 14/6 + 7/6 = 21/6 = 3 3/6 = 3 1/2. Kedua jalan memberi hasil sama karena bentuk campuran dan pecahan biasa hanyalah dua cara menulis bilangan yang sama.',
   7),
  ('mat-1', 4, 'Perkalian & Pembagian Pecahan',
   'Bayangkan kamu membuat setengah dari resep yang sudah memakai setengah loyang. Berarti kamu mengambil setengah dari setengah. Contoh lain: 1/3 dari 3/4 lahan ditanami, atau diskon 1/4 dari harga. Semua kalimat itu berarti “sebagian dari sebagian”, dan itulah arti perkalian pecahan.
Jadi, a/b × c/d artinya mengambil a bagian dari b potongan, lalu mengambil c bagian dari d potongan lagi. Hasilnya (a·c) bagian dari (b·d) potongan. Karena itu penyebut tidak perlu disamakan: perkalian tidak menggabungkan potongan yang berbeda ukuran, tetapi menghitung sebagian dari suatu bagian. Kalau kedua pecahan kurang dari 1, hasilnya justru lebih kecil, karena yang diambil hanya sebagian dari sebagian.
Pembagian pecahan menjawab pertanyaan berbeda: ada berapa kelompok berukuran c/d di dalam a/b? Karena c/d × d/c = 1, membagi dengan c/d sama dengan mengalikan dengan kebalikannya, yaitu d/c. Jadi a/b ÷ c/d = a/b × d/c. Contoh: 3/5 ÷ 10/9 = 3/5 × 9/10 = 27/50.',
   'a/b × c/d = (a·c)/(b·d);  a/b ÷ c/d = a/b × d/c',
   'Hitung 3/5 ÷ 10/9.',
   '3/5 ÷ 10/9 bertanya: ada berapa kelompok 10/9 dalam 3/5? Karena 10/9 × 9/10 = 1, membagi dengan 10/9 sama dengan mengalikan dengan 9/10. Maka 3/5 ÷ 10/9 = 3/5 × 9/10 = (3·9)/(5·10) = 27/50.',
   6),
  ('mat-1', 5, 'Soal Cerita Pecahan',
   'Bayangkan di kelas Toni memakan 1/4 kue dan Riani memakan 2/4 kue. Lalu guru bertanya, “Berapa sisa kue?” Soal seperti ini tidak datang dalam bentuk simbol, tetapi dalam kalimat sehari-hari. Karena itu, langkah pertama adalah menerjemahkan ceritanya.
Jadi, soal cerita pecahan lebih mudah diselesaikan dalam empat langkah: tentukan apa yang ditanyakan; ubah bagian penting menjadi pecahan; pilih operasi yang sesuai; hitung, lalu kembalikan hasilnya ke cerita. Kata “dari” biasanya berarti perkalian karena menunjukkan sebagian dari suatu bagian. Kata “sisa” berarti pengurangan dari keseluruhan, dan keseluruhan ditulis 1. Kata “digabung” berarti penjumlahan, sedangkan “dibagi rata” berarti pembagian.
Mengapa langkahnya perlu ditulis? Karena kesalahan tersering bukan pada hitungan, tetapi pada pemilihan operasi. Misalnya, 1/4 + 1/2 dianggap 2/6 karena penyebutnya ikut dijumlahkan. Kalau digambar, kue yang sama memperlihatkan bahwa 1/4 + 1/2 = 3/4, sehingga operasi yang benar jadi lebih jelas.',
   '“dari” → ×;  “sisa” → 1 − bagian terpakai;  “digabung” → +;  “dibagi rata” → ÷',
   'Toni memakan 1/4 bagian kue dan Riani memakan 2/4 bagian. Berapa sisa kue?',
   'Langkah 1: yang ditanyakan adalah sisa kue. Langkah 2: Toni memakan 1/4 dan Riani memakan 2/4. Langkah 3: sisa berarti pengurangan dari keseluruhan, sehingga sisa = 1 − (1/4 + 2/4). Langkah 4: bagian yang dimakan = 3/4, maka sisa = 1 − 3/4 = 1/4 bagian kue. Periksa dengan model: satu kue utuh dipotong menjadi 4 bagian, 3 bagian dimakan, tersisa 1 bagian, yaitu 1/4.',
   6),
  ('mat-2', 1, 'Mengenal Bilangan Bulat',
   'Bilangan bulat adalah gabungan bilangan cacah dengan lawan-lawannya, yaitu bilangan yang jika dijumlahkan dengan bilangan semula menghasilkan 0. Himpunan bilangan bulat ditulis B = {..., -3, -2, -1, 0, 1, 2, 3, ...}. Kata "bulat" menegaskan bahwa anggotanya tidak memiliki bagian pecahan, berbeda dengan 1/2 atau 2,5.
Premis pertama: setiap bilangan cacah memiliki lawan. Lawan dari 3 adalah -3 karena 3 + (-3) = 0. Dari kebutuhan mencatat keadaan di bawah titik acuan lahirlah bilangan negatif: suhu di bawah 0, saldo utang, dan kedalaman di bawah permukaan laut. Karena itu 0 menempati kedudukan khusus: ia bukan positif dan bukan negatif, melainkan batas atau titik acuan.
Setiap bilangan bulat menempati satu titik pada garis bilangan. Jarak titik ke 0 menyatakan besar bilangan, sedangkan posisi kiri-kanan menyatakan arah. Miskonsepsi umum: -5 dianggap lebih besar dari -1 karena 5 > 1. Padahal tanda minus membalik arah, sehingga makin besar angkanya di belakang tanda minus, makin jauh ke kiri. Jadi -5 < -1.',
   'B = {..., -3, -2, -1, 0, 1, 2, 3, ...}',
   'Sebutkan tiga bilangan bulat negatif.',
   'Contoh: -1, -5, dan -100. Bilangan negatif berada di sebelah kiri nol pada garis bilangan.',
   6),
  ('mat-2', 2, 'Bilangan Bulat dalam Kehidupan',
   'Bilangan bulat dipakai karena banyak keadaan memerlukan dua arah dari satu titik acuan. Suhu diukur dari 0 derajat Celsius: 24 berarti 24 derajat di atas titik beku, sedangkan -18 berarti 18 derajat di bawahnya. Utang Rp50.000 dapat ditulis -50.000, dan kedalaman 8 meter di bawah permukaan laut ditulis -8.
Premisnya: tanda + dan - menyatakan arah, sedangkan angkanya menyatakan besar atau jarak dari titik acuan. Selisih dua keadaan dihitung dengan pengurangan. Mengurangi bilangan negatif sama dengan menambah lawannya, karena menghapus 18 satuan di bawah nol berarti naik 18 satuan. Maka 24 - (-18) = 24 + 18 = 42 derajat Celsius.
Aturan ini konsisten untuk semua konteks. Jika kedalaman berubah dari -8 m menjadi -3 m, perubahannya adalah -3 - (-8) = -3 + 8 = 5 m, yaitu naik 5 meter. Jika utang -50.000 dilunasi, saldo berubah sebanyak 0 - (-50.000) = +50.000. Jadi tanda negatif bukan sekadar hiasan, melainkan informasi arah yang wajib diperhitungkan saat menghitung selisih.',
   '',
   'Suhu kamar 24 derajat Celsius dan suhu freezer -18 derajat Celsius. Berapa selisihnya?',
   '24 - (-18) = 24 + 18 = 42 derajat Celsius.',
   6),
  ('mat-2', 3, 'Menggambar Garis Bilangan',
   'Garis bilangan adalah gambar dari aturan urutan bilangan bulat. Premisnya sederhana: pilih satu titik sebagai 0, tetapkan satu satuan panjang, lalu letakkan bilangan positif ke kanan dan bilangan negatif ke kiri dengan jarak sesuai besarnya. Bergerak ke kanan berarti bertambah, bergerak ke kiri berarti berkurang.
Dari aturan itu muncul cara membandingkan: a < b tepat ketika a berada di sebelah kiri b. Karena itu -3 < 2 bukan disebabkan 3 > 2, melainkan karena -3 berada di kiri 0 dan 2 berada di kanan 0. Untuk dua bilangan negatif, yang lebih ke kiri lebih kecil: -7 < -2 karena -7 lebih jauh ke kiri daripada -2.
Jarak sebuah titik ke 0 disebut nilai mutlak. Bilangan yang berlawanan, misalnya -3 dan 3, berjarak sama dari 0 tetapi arahnya berbeda. Miskonsepsi yang sering terjadi adalah mengurutkan bilangan hanya berdasarkan angkanya tanpa memperhatikan tanda dan posisi pada garis bilangan.',
   '',
   'Letakkan -3 dan 2 pada garis bilangan, lalu bandingkan.',
   '-3 berada tiga satuan di kiri 0, sedangkan 2 dua satuan di kanan 0. Karena -3 di kiri 2, maka -3 < 2.',
   6),
  ('mat-2', 4, 'Penjumlahan & Pengurangan Bilangan Bulat',
   'Penjumlahan bilangan bulat dapat dibaca sebagai perpindahan pada garis bilangan. Premisnya: menambah bilangan positif berarti melangkah ke kanan, sedangkan menambah bilangan negatif berarti melangkah ke kiri. Dari aturan ini, 7 + (-10) berarti mulai dari 7 lalu melangkah 10 satuan ke kiri sehingga berakhir di -3.
Karena setiap bilangan memiliki lawan yang jumlahnya 0, menambahkan -b sama dengan mengurangi b: a + (-b) = a - b. Sebaliknya, pengurangan adalah penjumlahan dengan lawan: a - b = a + (-b). Inilah alasan 5 - (-3) = 5 + 3 = 8, sebab mengurangi 3 satuan ke kiri sama dengan menambah 3 satuan ke kanan.
Untuk bilangan berlawanan tanda, hasil mengikuti selisih nilai mutlak dan memakai tanda bilangan yang lebih besar, karena perpindahan yang lebih panjang menentukan posisi akhir. Untuk tanda yang sama, besar bilangan dijumlahkan dan tandanya dipertahankan, misalnya (-4) + (-6) = -10. Kedua aturan ini bukan hafalan baru, melainkan konsekuensi langsung dari arah perpindahan pada garis bilangan.',
   'a + (-b) = a - b;  a - b = a + (-b)',
   'Hitung 7 + (-10).',
   'Mulai dari 7, lalu melangkah 10 satuan ke kiri sehingga berakhir di -3. Atau dengan aturan selisih: |7| = 7 dan |-10| = 10, selisihnya 10 - 7 = 3, dan tanda mengikuti bilangan dengan nilai mutlak lebih besar (negatif), maka hasilnya -3.',
   7),
  ('mat-2', 5, 'Perkalian & Pembagian Bilangan Bulat',
   'Perkalian bilangan bulat berawal dari penjumlahan berulang: 3 × 4 = 4 + 4 + 4. Pola ini menjelaskan aturan tanda. Perhatikan 3 × 2 = 6, 3 × 1 = 3, dan 3 × 0 = 0; setiap kali pengali turun 1, hasilnya berkurang 3. Melanjutkan pola tersebut memberi 3 × (-1) = -3 dan 3 × (-2) = -6, sehingga bilangan positif dikali bilangan negatif menghasilkan bilangan negatif.
Mengapa negatif dikali negatif menghasilkan positif? Gunakan sifat distributif dan premis bahwa bilangan ditambah lawannya sama dengan 0: (-3) × (2 + (-2)) = (-3) × 0 = 0. Di sisi lain, (-3) × 2 + (-3) × (-2) = -6 + (-3) × (-2). Agar jumlahnya 0, hasil (-3) × (-2) harus +6. Jadi (-a) × (-b) = ab.
Pembagian adalah kebalikan perkalian: a ÷ b = c berarti c × b = a. Karena itu aturan tandanya sama dengan perkalian: tanda sama menghasilkan positif, tanda berbeda menghasilkan negatif. Contoh: (-24) ÷ (-6) = 4 dan (-24) ÷ 6 = -4. Pembagian dengan 0 tidak terdefinisi karena tidak ada bilangan yang jika dikalikan 0 menghasilkan bilangan bukan nol.',
   '(-a) × (-b) = ab;  (-a) × b = -ab',
   'Hitung (-6) × 4 dan (-6) × (-4).',
   '(-6) × 4 = -24 karena tandanya berbeda. (-6) × (-4) = 24 karena tandanya sama.',
   6),
  ('mat-2', 6, 'Nilai Mutlak Bilangan Bulat',
   'Nilai mutlak |a| adalah jarak bilangan a dari 0 pada garis bilangan. Karena jarak tidak pernah negatif, berlaku |a| ≥ 0 untuk semua bilangan bulat. Inilah premis utamanya: nilai mutlak mengukur seberapa jauh bilangan dari 0, bukan ke arah mana bilangan itu berada.
Untuk a ≥ 0, jaraknya sama dengan bilangan itu sendiri sehingga |a| = a. Untuk a < 0, bilangan itu sudah negatif, sehingga lawannya -a justru positif: |-9| = -(-9) = 9. Jadi rumus |a| = -a pada a < 0 tidak berarti hasilnya negatif; -a di sini adalah bilangan positif yang menyatakan jarak.
Konsekuensinya, persamaan |x| = 3 memiliki dua penyelesaian, yaitu x = 3 dan x = -3, karena keduanya berjarak 3 dari 0. Miskonsepsi umum adalah menganggap nilai mutlak sekadar menghapus tanda minus. Yang benar, nilai mutlak memberi jarak, dan jarak itulah yang selalu lebih besar dari atau sama dengan nol.',
   '|a| = a untuk a ≥ 0; |a| = -a untuk a < 0',
   'Hitung |-9| + |3|.',
   '|-9| = 9 karena -9 berjarak 9 satuan dari 0, dan |3| = 3. Maka 9 + 3 = 12.',
   6),
  ('mat-3', 1, 'Variabel & Konstanta', 'Variabel adalah simbol pengganti nilai yang belum diketahui, sedangkan konstanta memiliki nilai tetap.', '', 'Pada bentuk 3x + 5, sebutkan variabel, koefisien, dan konstanta.', 'Variabelnya x, koefisiennya 3, dan konstantanya 5.', 6),
  ('mat-3', 2, 'Suku dalam Bentuk Aljabar', 'Bentuk aljabar terdiri dari suku-suku yang dipisahkan oleh tanda tambah atau kurang.', '', 'Tentukan banyaknya suku pada 2x² - 5x + 7.', 'Bentuk tersebut memiliki tiga suku, yaitu 2x², -5x, dan 7.', 6),
  ('mat-3', 3, 'Penjumlahan & Pengurangan Bentuk Aljabar', 'Hanya suku-suku sejenis (sama variabel dan pangkatnya) yang dapat digabungkan.', 'ax + bx = (a + b)x', 'Sederhanakan 3x + 5 - 2x + 7.', 'Suku sejenis: 3x - 2x = x. Konstanta: 5 + 7 = 12. Maka hasilnya x + 12.', 6),
  ('mat-3', 4, 'Perkalian Bentuk Aljabar', 'Perkalian suku dengan bentuk aljabar menggunakan sifat distributif.', 'a(b + c) = ab + ac', 'Tentukan hasil dari 4(x + 3).', '4(x + 3) = 4·x + 4·3 = 4x + 12.', 6),
  ('mat-3', 5, 'Soal Cerita Bentuk Aljabar', 'Soal cerita diterjemahkan menjadi bentuk aljabar dengan mendefinisikan variabel terlebih dahulu.', '', 'Umur Rian 3 tahun lebih tua dari umur Sinta. Jika umur Sinta dinyatakan sebagai s, tuliskan umur Rian.', 'Umur Rian = s + 3.', 6),
  ('mat-4', 1, 'Pengertian Persamaan Linear', 'Persamaan linear satu variabel memiliki pangkat tertinggi satu dan memuat tanda sama dengan.', 'ax + b = 0, dengan a ≠ 0', 'Manakah yang termasuk persamaan linear: 2x + 3 = 7 atau x² = 4?', '2x + 3 = 7 karena pangkat variabelnya satu. x² = 0 bukan persamaan linear.', 6),
  ('mat-4', 2, 'Persamaan Setara', 'Persamaan setara memiliki himpunan penyelesaian yang sama dan diperoleh dengan menambah atau mengurangi kedua ruas dengan bilangan yang sama.', 'jika a = b, maka a + c = b + c', 'Tentukan persamaan setara dengan x - 4 = 10.', 'Kedua ruas ditambah 4, maka x - 4 + 4 = 10 + 4 sehingga x = 14.', 6),
  ('mat-4', 3, 'Menyelesaikan Persamaan Linear', 'Pindahkan suku bervariabel ke satu ruas dan konstanta ke ruas lainnya, lalu bagi dengan koefisien variabel.', 'ax + b = c → x = (c - b)/a', 'Selesaikan 3x + 5 = 20.', '3x = 20 - 5 = 15, maka x = 15/3 = 5.', 7),
  ('mat-4', 4, 'Variabel di Kedua Ruas', 'Kumpulkan seluruh suku variabel di satu ruas dengan menjumlahkan atau mengurangkan bentuk yang berlawanan.', 'ax + b = cx + d → (a - c)x = d - b', 'Selesaikan 5x - 3 = 2x + 9.', '5x - 2x = 9 + 3 sehingga 3x = 12, maka x = 4.', 7),
  ('mat-4', 5, 'Soal Cerita Persamaan Linear', 'Definisikan variabel, susun persamaan dari informasi pada soal, selesaikan, lalu interpretasikan hasilnya.', '', 'Umur ayah 4 kali umur anak dan selisihnya 27 tahun. Berapa umur anak?', 'Misalkan umur anak adalah x, maka 4x - x = 27 sehingga 3x = 27 dan x = 9. Umur anak 9 tahun.', 8),
  ('mat-4', 6, 'Pertidaksamaan Linear', 'Pertidaksamaan linear menggunakan tanda kurang dari, lebih dari, atau kombinasi keduanya dengan himpunan penyelesaian berbentuk selang.', 'ax + b < c', 'Tentukan himpunan penyelesaian dari x + 2 < 7.', 'x < 7 - 2, maka x < 5. Himpunan penyelesaiannya {x | x < 5}.', 6),
  ('mat-5', 1, 'Keliling Persegi & Persegi Panjang', 'Keliling diperoleh dari jumlah seluruh sisi bangun datar.', 'K persegi = 4s;  K persegi panjang = 2(p + l)', 'Sebuah persegi panjang berukuran 8 cm × 5 cm. Hitung kelilingnya.', 'Keliling = 2(8 + 5) = 2 × 13 = 26 cm.', 6),
  ('mat-5', 2, 'Luas Persegi & Persegi Panjang', 'Luas diperoleh dari perkalian sisi-sisi yang saling tegak lurus.', 'L persegi = s²;  L persegi panjang = p × l', 'Sebuah persegi memiliki sisi 7 cm. Hitung luasnya.', 'Luas = 7 × 7 = 49 cm².', 6),
  ('mat-5', 3, 'Keliling & Luas Segitiga', 'Keliling segitiga adalah jumlah ketiga sisinya, sedangkan luasnya setengah dari perkalian alas dan tinggi.', 'L = ½ × a × t', 'Sebuah segitiga memiliki alas 10 cm dan tinggi 6 cm. Hitung luasnya.', 'Luas = ½ × 10 × 6 = 30 cm².', 6),
  ('mat-5', 4, 'Keliling & Luas Jajargenjang', 'Jajargenjang memiliki dua pasang sisi yang sejajar dan sama panjang; luasnya alas dikali tinggi.', 'L = a × t', 'Sebuah jajargenjang memiliki alas 12 cm dan tinggi 7 cm. Hitung luasnya.', 'Luas = 12 × 7 = 84 cm².', 6),
  ('mat-5', 5, 'Keliling & Luas Trapesium', 'Trapesium memiliki sepasang sisi sejajar; luasnya setengah dari jumlah sisi sejajar dikali tinggi.', 'L = ½ × (a + b) × t', 'Sebuah trapesium memiliki sisi sejajar 6 cm dan 10 cm serta tinggi 5 cm. Hitung luasnya.', 'Luas = ½ × (6 + 10) × 5 = ½ × 16 × 5 = 40 cm².', 7),
  ('mat-5', 6, 'Keliling & Luas Layang-layang', 'Layang-layang memiliki dua pasang sisi yang berdekatan sama panjang; luasnya setengah dari perkalian kedua diagonalnya.', 'L = ½ × d1 × d2', 'Sebuah layang-layang memiliki diagonal 10 cm dan 8 cm. Hitung luasnya.', 'Luas = ½ × 10 × 8 = 40 cm².', 6),
  ('mat-5', 7, 'Keliling & Luas Lingkaran', 'Keliling lingkaran menggunakan diameter atau jari-jari, sedangkan luasnya menggunakan kuadrat jari-jari.', 'K = 2πr;  L = πr²', 'Sebuah lingkaran memiliki jari-jari 7 cm (π = 22/7). Hitung luasnya.', 'Luas = 22/7 × 7 × 7 = 22 × 7 = 154 cm².', 7),
  ('mat-6', 1, 'Mengumpulkan & Membaca Data', 'Data hasil pengamatan disusun dalam tabel agar mudah dibaca dan dianalisis.', '', 'Nilai 5 siswa adalah 80, 70, 90, 80, dan 85. Hitung rata-ratanya.', 'Total = 80 + 70 + 90 + 80 + 85 = 405. Rata-rata = 405/5 = 81.', 6),
  ('mat-6', 2, 'Tabel Distribusi Frekuensi', 'Data dikelompokkan ke dalam interval kelas dan dihitung frekuensi kemunculannya.', '', 'Buat tabel frekuensi dari data: 2, 3, 3, 4, 4, 4, 5.', 'Nilai 2 muncul 1 kali, nilai 3 muncul 2 kali, nilai 4 muncul 3 kali, dan nilai 5 muncul 1 kali.', 7),
  ('mat-6', 3, 'Mean, Median & Modus', 'Mean adalah rata-rata, median adalah nilai tengah setelah data diurutkan, dan modus adalah nilai yang paling sering muncul.', 'Mean = (jumlah nilai)/(banyak data)', 'Data: 5, 7, 7, 9. Tentukan mean, median, dan modus.', 'Mean = 28/4 = 7. Median = (7 + 7)/2 = 7. Modus = 7 karena paling sering muncul.', 7),
  ('mat-6', 4, 'Membuat Diagram Batang', 'Diagram batang membandingkan frekuensi setiap kategori data.', '', 'Gambarkan diagram batang dari tabel frekuensi nilai 2 (1 kali), 3 (2 kali), 4 (3 kali), 5 (1 kali).', 'Sumbu horizontal berisi nilai 2, 3, 4, dan 5. Tinggi batang berturut-turut 1, 2, 3, dan 1 satuan.', 7),
  ('mat-6', 5, 'Interpretasi Data dari Diagram', 'Membaca diagram untuk menentukan kategori tertinggi, terendah, dan menarik kesimpulan.', '', 'Dari diagram, kategori tertinggi adalah nilai 4 (frekuensi 3) dan terendah nilai 2 serta 5 (frekuensi 1). Berapa selisih frekuensinya?', 'Selisih frekuensi = 3 - 1 = 2.', 6);
