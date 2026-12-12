-- ============================================================
--  MINDORA — DATA SEED (demo presentasi)
--
--  Cara pakai: mysql -u root mindora_db < seed.sql
--  atau phpMyAdmin -> Import. File ini aman dijalankan ulang
--  (data seed dihapus lalu disisihkan ulang). Tabel users
--  TIDAK disentuh, jadi akun yang sudah terdaftar tetap aman.
--
--  Isi:
--    - diagnostic_questions = 10 soal diagnostik terbaru
--      (kunci: B, C, C, C, C, C, B, C, C, C)
--    - materials = KATALOG_MATERI (materiService.js)
--    - exercises + quiz_questions = 9 exercise dan 56 soal latihanService.js
--
--  Catatan: riwayat diagnostik lama ikut di-reset karena soal
--  lama diganti total; akun demo kembali "belum mengerjakan".
-- ============================================================

USE mindora_db;

SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM user_material_progress;
DELETE FROM materials;
DELETE FROM user_diagnostic_answers;
DELETE FROM diagnostic_history;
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
   'Mengenal variabel, suku sejenis, dan model matematika sederhana. ALJABAR ADALAH BAHAN BACAAN WAJIB KARENA:

   • Variabel mewakili nilai yang belum diketahui dalam situasi nyata (harga yang berubah, jarak yang tidak diketahui, usia yang mengalir)
   • Setiap rumus matematika memiliki "alasan" atau aturan yang harus ditaati agar hasilnya benar dan bermakna
   • Aljabar adalah "bahasa" untuk menerjemahkan masalah nyata menjadi bentuk yang bisa diselesaikan
   • Setiap rumus di materi ini dibekali penjelasan mengapa rumus itu harus digunakan, bukan sekadar dihafal

   Materi ini Bekalimu dengan "alat bantu pikir" untuk bertanya: "Nilai apa yang membuat pernyataan ini benar?" dan "Rumus ini dipakai karena alasan berikut:",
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
-- 4. PROGRES MATERI user id=1 (akun demo)
--    mat-3 sengaja TIDAK diberi baris: LEFT JOIN menghasilkan
--    default (status 'ready', progress 0).
-- ------------------------------------------------------------
INSERT INTO user_material_progress
  (user_id, material_id, status, progress_percentage, completed_subtopics, score, last_activity_at)
VALUES
  (1, 'mat-1', 'in_progress', 60, 3, NULL, NOW()),
  (1, 'mat-2', 'completed', 100, 6, 95, DATE_SUB(NOW(), INTERVAL 2 DAY)),
  (1, 'mat-4', 'prerequisite_progress', 0, 0, NULL, NULL),
  (1, 'mat-5', 'locked_prerequisite', 0, 0, NULL, NULL),
  (1, 'mat-6', 'locked_level', 0, 0, NULL, NULL);

-- ------------------------------------------------------------
-- 5. SOAL DIAGNOSTIK (10 soal terbaru)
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