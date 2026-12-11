-- ============================================================
-- 2026-12-16 — Materi baru "Cara Berpikir Matematika" (mat-0)
-- Bahan bacaan pengantar: 7 sub-bab tentang cara memandang
-- matematika, ditulis ulang tanpa istilah teknis aliran
-- pemikiran agar mengalir sebagai bacaan matematika biasa.
--
-- Idempoten & aman dijalankan ulang:
--   - ALTER ENUM menambah nilai 'pengantar' (tidak menghapus lama)
--   - INSERT memakai ON DUPLICATE KEY UPDATE
--   - sort_order ditulis ulang deterministik (CASE id), bukan +1
--   - material_modules mat-0 di-DELETE lalu INSERT ulang
--
-- URUTAN IMPORT:
--   - DB yang sudah berjalan : jalankan file ini saja (setelah backup)
--   - Instalasi baru         : schema.sql -> migrasi struktur -> seed.sql
--                              -> seed_latihan.sql -> seed_material_modules.sql
--                              -> BARU file ini (seed.sql memakai DELETE
--                              FROM materials, jadi kalau dijalankan
--                              belakangan ia akan menghapus mat-0)
-- ============================================================

USE mindora_db;

-- 1. Tambah kategori baru ke ENUM (ditambah di belakang agar
--    nilai default implisit tetap 'bilangan'). MODIFY COLUMN
--    membangun ulang kolom; nilai lama tetap valid.
ALTER TABLE materials
  MODIFY COLUMN category_filter
  ENUM('bilangan','aljabar','geometri','statistika','pengantar') NOT NULL;

-- 2. Sisipkan materi mat-0 di urutan terdepan.
--    Tidak memakai prasyarat (prerequisite_id NULL) dan tidak
--    memakai kunci level: materi ini tampil pertama sebagai
--    bahan bakar, bukan pengunci materi matematika lain.
INSERT INTO materials
  (id, title, category, category_filter, description, chapter,
   total_modules, exercises_count, duration_minutes, xp_reward,
   prerequisite_id, required_level, sort_order)
VALUES
  ('mat-0', 'Cara Berpikir Matematika', 'Pengantar', 'pengantar',
   'Sebelum masuk ke rumus dan hitungan, ada baiknya mengenal dulu cara berpikir di baliknya: matematika sebagai bahasa pola, kesalahan sebagai bagian dari proses, mata pelajaran yang indah, dan ruang yang masih penuh pertanyaan terbuka. Bahan bacaan ini bukan syarat teknis, tetapi bisa menjadi bahan bakar yang membuat perjalananmu belajar matematika terasa lebih bermakna.',
   'Pengantar • Cara Berpikir', 7, 0, 36, 0, NULL, NULL, 1)
ON DUPLICATE KEY UPDATE
  title            = VALUES(title),
  category         = VALUES(category),
  category_filter  = VALUES(category_filter),
  description      = VALUES(description),
  chapter          = VALUES(chapter),
  total_modules    = VALUES(total_modules),
  exercises_count  = VALUES(exercises_count),
  duration_minutes = VALUES(duration_minutes),
  xp_reward        = VALUES(xp_reward),
  prerequisite_id  = VALUES(prerequisite_id),
  required_level   = VALUES(required_level),
  sort_order       = VALUES(sort_order);

-- 3. Tulis ulang urutan tampil secara deterministik (aman
--    dijalankan berulang karena nilainya tetap setiap kali).
UPDATE materials SET sort_order = CASE id
  WHEN 'mat-0' THEN 1
  WHEN 'mat-1' THEN 2
  WHEN 'mat-2' THEN 3
  WHEN 'mat-3' THEN 4
  WHEN 'mat-4' THEN 5
  WHEN 'mat-5' THEN 6
  WHEN 'mat-6' THEN 7
  ELSE sort_order
END;

-- 4. Hapus sub-bab lama mat-0 (jika pernah dijalankan)
DELETE FROM material_modules WHERE material_id = 'mat-0';

-- 5. INSERT 7 sub-bab mat-0.
--    Label frontend untuk kategori 'pengantar': Inti Gagasan
--    (key_formula), Pertanyaan Refleksi (example_problem),
--    Poin Refleksi (example_solution).
--    Tidak memakai notasi $...$ (bukan materi hitungan), jadi
--    tidak ada backslash yang perlu digandakan.
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES

  ('mat-0', 1, 'Ditemukan atau Diciptakan?',
   'Tutup mata sebentar, lalu bayangkan angka tujuh. Di mana ia sebenarnya berada? Sebagian orang menjawab bahwa angka dan bangun sudah ada di luar sana, menunggu ditemukan seperti benua yang belum dipetakan. Sebagian lain menjawab bahwa matematika adalah permainan simbol dan aturan yang kita ciptakan sendiri, seperti catur, di mana semua aturannya kita yang menetapkan. Ada pula yang berkata, sesuatu baru benar-benar ada kalau kita bisa membangunnya langkah demi langkah di pikiran, bagaikan menyusun batu bata menjadi rumah. Kamu tidak wajib memilih satu jawaban. Kamu boleh melihat matematika sebagai penemuan, ciptaan, bahasa, atau permainan. Masing-masing memberi sisi yang menarik. Yang penting, kamu tahu ada lebih dari satu cara untuk memandangnya, dan kamu bebas berpindah dari satu sisi ke sisi lain.',
   'Angka dan bangun bisa dilihat sebagai ditemukan, diciptakan, atau dibangun di pikiran. Tidak ada jawaban tunggal.',
   'Kalau tidak ada manusia sama sekali, apakah bilangan prima seperti 2, 3, dan 5 masih ada?',
   'Pertanyaan ini tidak punya jawaban pasti, justru itu senangannya. Kamu tidak harus memilih satu sudut pandang; kamu boleh melihat matematika sebagai penemuan, ciptaan, bahasa, atau permainan, dan berpindah-pindah untuk melihatnya dari berbagai sisi.',
   5),

  ('mat-0', 2, 'Bahasa Pola dan Hubungan',
   'Lihat deret ini: 2, 4, 6, 8, dan seterusnya. Sekarang ganti angkanya menjadi 3, 6, 9, 12. Angkanya berbeda, tapi polanya tidak berubah: setiap langkah melompat sama jauh. Inilah inti matematika yang sering terlewat, yaitu bukan angkanya, melainkan hubungan di baliknya. Rumus bukan kalimat yang dihafal, melainkan catatan singkat tentang pola yang ditemukan. Karena itu belajar matematika bukan menghafal rumus, tetapi belajar melihat pola, hubungan, dan struktur di balik fenomena. Pecahan, bilangan negatif, dan persamaan hanyalah nama untuk jenis hubungan yang berbeda. Angka bisa diganti, polanya tetap.',
   'Yang penting bukan angkanya, melainkan pola dan hubungan di baliknya.',
   'Bagaimana menjelaskan deret 2, 4, 8, 16, dan seterusnya tanpa menyebutkan angkanya sama sekali?',
   'Kamu bisa bilang: setiap suku dikali dua. Itulah polanya, dan pola inilah yang dipelajari dalam matematika, bukan daftar angka yang harus dihafal.',
   5),

  ('mat-0', 3, 'Salah Itu Bagian dari Proses',
   'Setiap teorema yang kokoh hari ini punya sejarah yang berantakan. Mula-mula ia sebuah dugaan, terkaan yang terasa benar. Lalu datang kritik, contoh yang menyangkal, dan perbaikan. Begitulah matematika tumbuh: lewat dugaan, kritik, dan koreksi. Sayangnya, apa yang tertulis di papan kelas sudah rapi, seolah tidak pernah ada kesalahan di dalamnya. Padahal salah bukan tanda bodoh. Kesalahan adalah bagian normal dari proses menemukan dan memperbaiki. Saat jawabanmu meleset, kamu tidak gagal; kamu baru saja menemukan bagian mana yang belum kamu pahami.',
   'Dugaan, kritik, contoh yang menyangkal, lalu perbaikan. Begitu matematika tumbuh.',
   'Pernahkah kamu sangat yakin dengan sebuah jawaban, lalu ternyata salah? Apa yang kamu pelajari dari sana?',
   'Kesalahan adalah petunjuk, bukan vonis. Matematika yang sedemikian kokoh justru disusun dari banyak dugaan yang sempat meleset sebelum akhirnya diperbaiki.',
   5),

  ('mat-0', 4, 'Matematika yang Indah',
   'Bukti yang singkat, gagasan yang dalam, simetri yang sempurna, keterhubungan yang mengejutkan. Semua itu bagian dari budaya matematika. Matematika bukan cuma alat kerja untuk menghitung tagihan atau menyelesaikan soal ujian. Ia juga bisa dinikmati seperti musik atau arsitektur: karena bentuk, harmoni, dan kejernihannya. Rumus luas persegi hanya dua huruf, tetapi menjelaskan seluruh petak ubin di dunia. Pola yang sama bisa muncul di kelopak bunga, di gugusan bintang, dan di deret angka. Itulah keindahan yang membuat banyak orang betah berlama-lama di bidang ini.',
   'Bukti singkat, simetri, dan keterhubungan adalah tanda keindahan dalam matematika.',
   'Kenapa rumus yang pendek sering kali bisa menjelaskan banyak sekali hal?',
   'Karena ia memadatkan banyak ide ke dalam satu baris. Menikmati bentuk dan keterhubungan seperti ini membuat matematika terasa hidup, bukan sekadar alat hitung yang dingin.',
   5),

  ('mat-0', 5, 'Intuisi Menuntun, Bukti Memastikan',
   'Coba jumlahkan bilangan ganjil. Satu. Lalu satu tambah tiga sama dengan empat. Lalu satu tambah tiga tambah lima sama dengan sembilan. Hasilnya selalu bilangan kuadrat: 1, 4, 9, dan kalau dilanjutkan, 16. Intuisimu menangkap pola lebih dulu, lebih cepat dari rumus apa pun. Tapi tahukah kamu pola ini berlaku untuk semua bilangan ganjil tanpa akhir? Untuk memastikannya dibutuhkan bukti, yaitu argumen yang menunjukkan mengapa pola itu tidak akan pernah putus. Intuisi menentukan arah; bukti memastikan. Keduanya bukan musuh, melainkan pasangan kerja. Kamu boleh menebak sebebas mungkin, asal kamu memeriksa tebakanmu.',
   'Intuisi menentukan arah; bukti memastikan.',
   'Berapa hasil satu tambah tiga tambah lima tambah tujuh menurut pola tadi, tanpa menghitung satu per satu?',
   'Enam belas. Karena empat bilangan ganjil pertama selalu berjumlah kuadrat dari empat. Intuisi memberi jawaban cepat, sedangkan bukti memberi keyakinan bahwa pola ini tidak akan pernah gagal.',
   6),

  ('mat-0', 6, 'Proses, Bukan Sekadar Hasil',
   'Banyak yang mengira kemampuan matematika adalah bawaan lahir: ada yang otomatis pintar, ada yang dilahirkan bukan orang matematika. Pandangan seperti ini berbahaya karena membuat kamu menyerah begitu saja. Kenyataannya kemampuan matematika dapat dilatih. Setiap kali kamu memecahkan soal, menjelaskan ide ke teman, atau mencoba cara lain yang gagal, kamu sedang membangun cara berpikir, bukan sekadar mengejar jawaban benar. Kamu tidak sedang mengumpulkan hasil; kamu sedang melatih otot. Dan otot tumbuh karena dilatih, bukan karena dipandangi.',
   'Kemampuan matematika tumbuh karena dilatih, bukan karena bakat.',
   'Saat menghadapi soal yang belum kamu selesaikan, apa yang sebenarnya sedang bekerja: kemampuanmu, atau caramu mencoba?',
   'Kamu tidak sedang gagal; kamu sedang membangun cara berpikir. Kamu tidak akan pernah menjadi orang matematika kalau yang dikejar hanya jawaban benar; kamu menjadi orang matematika dengan cara berpikir.',
   5),

  ('mat-0', 7, 'Masih Banyak yang Belum Terpecahkan',
   'Matematika sudah berusia ribuan tahun, tetapi ia belum selesai. Masih ada pertanyaan terbuka: masalah yang dicoba orang selama puluhan tahun tanpa jawaban, dugaan yang terlihat benar tetapi belum ada yang bisa membuktikannya, dan batas pengetahuan yang terus bergeser. Itu bukan aib, melainkan tanda bidang ini masih hidup. Matematika bukan pelajaran yang sudah selesai dan tinggal dipelajari ulang. Ia adalah ruang petualangan yang masih terbuka, dan kamu dengan rasa ingin tahumu sudah menginjakkan kaki di dalamnya.',
   'Masih ada pertanyaan terbuka. Matematika belum selesai.',
   'Bagaimana mungkin bidang yang sudah berusia ribuan tahun masih memiliki pertanyaan yang belum terjawab?',
   'Karena setiap jawaban menumbuhkan pertanyaan baru. Petualangan ini tidak akan pernah benar-benar habis, dan kamu bisa ikut menelusurinya.',
   5);
