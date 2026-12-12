-- ============================================================
-- 2026-12-17 — Materi baru "Membiasakan Simbol Matematika" (mat-7)
-- Bahan pengantar lanjutan: 8 sub-bab tentang bagaimana
-- membiasakan simbol sebagai bahasa berpikir yang terkontrol.
--
-- Idempoten & aman dijalankan ulang:
--   - ALTER ENUM diulang dari 20261216 agar file ini bisa
--     berdiri sendiri (aman dijalankan tanpa migrasi sebelumnya)
--   - INSERT memakai ON DUPLICATE KEY UPDATE
--   - sort_order ditulis ulang deterministik (CASE id)
--   - material_modules mat-7 di-DELETE lalu INSERT ulang
--
-- URUTAN IMPORT:
--   - DB yang sudah berjalan : jalankan file ini saja (setelah backup)
--   - Instalasi baru         : ... seed.sql -> seed_latihan.sql ->
--                              seed_material_modules.sql -> 20261216
--                              -> BARU file ini
-- ============================================================

USE mindora_db;

-- 1. Pastikan ENUM sudah berisi 'pengantar' (pengulangan aman dari
--    migrasi 20261216). Nilai lama tetap valid.
ALTER TABLE materials
  MODIFY COLUMN category_filter
  ENUM('bilangan','aljabar','geometri','statistika','pengantar') NOT NULL;

-- 2. Sisipkan materi mat-7 di urutan kedua (tepat setelah mat-0).
--    Tanpa prasyarat dan tanpa kunci level, sama seperti mat-0.
INSERT INTO materials
  (id, title, category, category_filter, description, chapter,
   total_modules, exercises_count, duration_minutes, xp_reward,
   prerequisite_id, required_level, sort_order)
VALUES
  ('mat-7', 'Membiasakan Simbol Matematika', 'Pengantar', 'pengantar',
   'Rumus sering terlihat seperti sandi, padahal sebenarnya ia kalimat. Materi ini mengajakmu membiasakan simbol matematika sebagai bahasa: membacanya dengan kata, mendefinisikannya sebelum dipakai, dan menerjemahkannya dua arah antara kalimat dan notasi. Delapan sub-bab singkat yang membuat simbol berhenti terasa asing, tanpa perlu menghafal satu pun.',
   'Pengantar • Simbol', 8, 0, 40, 0, NULL, NULL, 2)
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

-- 3. Tulis ulang urutan tampil secara deterministik (mat-7 di posisi 2,
--    materi pengantar lainnya ikut bergeser). Aman dijalankan ulang.
UPDATE materials SET sort_order = CASE id
  WHEN 'mat-0' THEN 1
  WHEN 'mat-7' THEN 2
  WHEN 'mat-1' THEN 3
  WHEN 'mat-2' THEN 4
  WHEN 'mat-3' THEN 5
  WHEN 'mat-4' THEN 6
  WHEN 'mat-5' THEN 7
  WHEN 'mat-6' THEN 8
  ELSE sort_order
END;

-- 4. Hapus sub-bab lama mat-7 (jika pernah dijalankan)
DELETE FROM material_modules WHERE material_id = 'mat-7';

-- 5. INSERT 8 sub-bab mat-7.
--    Label frontend untuk kategori 'pengantar': Inti Gagasan
--    (key_formula), Pertanyaan Refleksi (example_problem),
--    Poin Refleksi (example_solution).
--    Notasi dibungkus $...$ (render frontend KaTeX); backslash
--    digandakan demi keamanan MySQL.
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES

  ('mat-7', 1, 'Simbol sebagai Pembawa Makna',
   'Lembar ujian penuh coretan: $=$, $f(x)$, $x \\in A$. Bagi yang terbiasa, coretan itu berbicara. Bagi yang belum, coretan itu tetap coretan. Setiap simbol adalah pembawa makna. Ada yang mewakili objek, ada yang mewakili operasi, relasi, variabel, fungsi, himpunan, atau logika. Tanda $=$ berarti "sama nilainya", bukan "inilah jawabannya". $f(x)$ berarti "fungsi $f$ di $x$", bukan $f$ dikali $x$. $x \\in A$ berarti "$x$ adalah anggota himpunan $A$". Setiap simbol bisa kamu tanya empat hal: namanya apa, maknanya apa, kapan dipakai, dan apa batasnya. Simbol yang tidak bisa kamu jawab empat pertanyaan itu biasanya belum kamu kuasai. Simbol bukan sekadar singkatan tulisan tangan. Simbol adalah alat berpikir, dan alat hanya berguna kalau kamu tahu pegangannya.',
   'Setiap simbol bisa ditanya empat hal: namanya, maknanya, kapan dipakai, dan apa batasnya.',
   'Apa bedanya $f(x)$ dengan $f$ dikali $x$? Coba jelaskan dengan kata.',
   '$f(x)$ adalah fungsi $f$ yang diisi $x$; tanda kurung di sini bukan tanda kali. Empat pertanyaan itu (nama, makna, kapan dipakai, batas) adalah alat ukur: kalau semuanya bisa kamu jawab, simbolnya sudah kamu kuasai.',
   5),

  ('mat-7', 2, 'Membaca Simbol dengan Kata',
   'Saat membaca rumus, banyak orang hanya melirik dalam diam. Itulah awal kebingungan. Kebiasaan pertama yang harus dilatih: bacalah notasi dengan kata, dengan suara, walau hanya pelan. $=$ dibaca "sama dengan". $\\approx$ dibaca "kira-kira sama dengan". $\\equiv$ dibaca "identik dengan". $\\Rightarrow$ dibaca "menyebabkan". $\\Leftrightarrow$ dibaca "ekuivalen", sebab kedua hal saling menyebabkan. Begitu juga $<$ yang berarti "lebih kecil" dan $\\le$ yang berarti "lebih kecil atau sama dengan", beserta pasangannya $>$ dan $\\ge$. Lalu simbol yang sering dihindari: $\\sum$ dibaca "sigma", penjumlahan berturut-turut; $\\prod$ dibaca "pi", perkalian berturut-turut; $\\sqrt{x}$ adalah akar dari $x$; dan $|x|$ adalah jarak $x$ dari nol. Membaca dengan kata membuat otak menghubungkan bentuk dan makna. Lebih dari itu, membaca adalah ujian: kalau kamu tidak bisa membacanya dengan kata, kamu belum mengenalnya.',
   'Kalau kamu tidak bisa membaca simbol dengan kata, kamu belum mengenalnya.',
   'Bagaimana cara membaca $\\approx$, $\\Rightarrow$, dan $\\Leftrightarrow$ dengan kata? Apa beda ketiganya?',
   '$\\approx$ dibaca "kira-kira sama dengan" (nilai yang hampir sama). $\\Rightarrow$ dibaca "menyebabkan" (sebab-akibat satu arah). $\\Leftrightarrow$ dibaca "ekuivalen" (sebab-akibat dua arah). Membaca dengan kata adalah ujian: mulut yang bisa, otaknya biasanya juga bisa.',
   5),

  ('mat-7', 3, 'Definisikan Simbol Sebelum Dipakai',
   'Bayangkan bertamu ke rumah orang, lalu langsung memakai gelasnya tanpa bertanya gelas siapa. Begitulah memakai simbol tanpa definisi. Sebelum menulis, buatlah legenda kecil: daftar simbol yang akan dipakai. Tulis domain variabelnya, misalnya "$n$ adalah bilangan bulat positif". Cantumkan satuan bila ada, misalnya "$t$ dalam menit". Jangan biarkan satu simbol membawa dua makna; huruf $t$ yang berarti waktu sekaligus suhu adalah bibit kesalahan. Dan jangan pakai simbol sebelum ia diperkenalkan. Definisi adalah janji kepada pembaca. Pembaca itu bisa temanmu, guru, atau dirimu sendiri tiga hari lagi, dan semua orang berhak tahu apa maksud setiap huruf yang kamu tulis.',
   'Sebelum memakai simbol, perkenalkan dulu: makna, domain, dan satuan bila ada.',
   'Kamu menulis huruf $t$ dalam soal kecepatan. Apa yang harus kamu tulis sebelum memakai huruf itu?',
   'Tulis dulu legenda kecilnya: "$t$ adalah waktu dalam menit, sehingga $t \\ge 0$ sebab waktu tidak mungkin negatif." Definisi adalah janji kepada pembaca, termasuk dirimu sendiri besok pagi.',
   5),

  ('mat-7', 4, 'Terjemahkan Dua Arah: Verbal dan Simbol',
   '"Jumlah dua bilangan genap berurutan" adalah kalimat. $2n + (2n + 2)$ adalah simbol. Kedua arah harus kamu latih. Dari kalimat ke simbol, kamu menangkap makna lalu membungkusnya dalam notasi. Dari simbol ke kalimat, kamu membuka $a^2 + b^2 = c^2$ dan membacanya: "jumlah kuadrat sisi siku-siku sama dengan kuadrat sisi miring". Latihan dua arah inilah yang membuat simbol berhenti terasa asing. Kamu bolak-balik antara dunia kata dan dunia bentuk, seperti penerjemah yang menguasai dua bahasa. Kalau hanya satu arah, kamu jadi penghafal. Kalau dua arah, kamu jadi penutur.',
   'Bolak-balik antara kalimat dan simbol: dari makna ke bentuk, dari bentuk ke makna.',
   'Tuliskan "jumlah dua bilangan genap berurutan" dalam simbol, lalu kembalikan $a^2 + b^2 = c^2$ menjadi kalimat.',
   'Jumlah dua bilangan genap berurutan adalah $2n + (2n + 2)$ dengan $n$ bilangan bulat. Sedangkan $a^2 + b^2 = c^2$ dibaca: jumlah kuadrat sisi siku-siku sama dengan kuadrat sisi miring. Satu arah membuat kamu penghafal; dua arah membuat kamu penutur.',
   5),

  ('mat-7', 5, 'Konsistensi Notasi',
   'Kamu menulis x2. Maksudnya $x$ kuadrat, atau $x$ dikali 2? Kebingungan sering lahir bukan karena sulit, melainkan karena tidak konsisten. Aturan notasi bukan hukum tanpa alasan; ia kesepakatan bersama agar semua orang membaca hal yang sama. Urutan operasi: perkalian dan pembagian didahulukan sebelum penjumlahan. Pangkat ditulis menjulang, $x^2$, bukan x2. Pecahan ditulis dengan pembatas yang jelas. Akar, nilai mutlak, notasi interval, dan pertidaksamaan punya bentuk baku yang sama di mana-mana. Dan yang paling sering tertukar: $=$ untuk kesamaan, $\\Rightarrow$ untuk implikasi, $\\Leftrightarrow$ untuk ekuivalensi. Tiga makna berbeda, tiga simbol berbeda. Notasi yang konsisten seperti tulisan tangan yang rapi: pembaca memusatkan perhatian pada makna, bukan menebak maksudmu.',
   'Notasi adalah kesepakatan: ikuti yang baku agar yang kamu tulis sama dengan yang orang baca.',
   'Apa bedanya x2 dan $x^2$? Lalu bisakah $=$, $\\Rightarrow$, dan $\\Leftrightarrow$ saling diganti?',
   'x2 ambigu: apakah kuadrat atau $x$ dikali 2? Sedangkan $x^2$ jelas kuadrat. $=$ adalah kesamaan nilai, $\\Rightarrow$ implikasi satu arah, $\\Leftrightarrow$ ekuivalen dua arah. Tiga makna berbeda yang tidak boleh tertukar; notasi konsisten membuat pembaca fokus pada makna, bukan menebak maksudmu.',
   5),

  ('mat-7', 6, 'Simbol Tidak Menggantikan Makna',
   '"Kedua ruas dikurangi tiga." Kalimat ini lebih berharga daripada langkah simbolnya sendiri. Setiap manipulasi simbol harus bisa kamu jelaskan dengan kata. Kalau kamu hanya menggeser-geser simbol tanpa bisa menceritakan apa yang sebenarnya terjadi, kamu sedang mengikuti ritual, bukan bernalar. Lihat saat kedua ruas dibagi $x$: kalimat yang benar adalah "kedua ruas dibagi $x$, dengan syarat $x \\neq 0$". Syarat itu bukan hiasan, sebab pembagian dengan nol tidak dilarang begitu saja; ia tidak terdefinisi. Itulah batasnya. Hindari menghafal langkah tanpa paham. Simbol adalah kendaraan, dan makna adalah arah. Kendaraan tanpa arah hanya berputar di tempat.',
   'Setiap langkah simbolik harus bisa dijelaskan dengan kata: simbol kendaraan, makna arah.',
   'Mengapa saat membagi kedua ruas dengan $x$ harus selalu diingatkan syarat $x \\neq 0$?',
   'Karena pembagian dengan nol tidak terdefinisi; syarat itu bukan hiasan, melainkan batas yang menjaga langkah tetap sah. Menggeser simbol tanpa bisa menceritakan maksudnya berarti mengikuti ritual, bukan bernalar.',
   5),

  ('mat-7', 7, 'Kesalahan Umum Simbolik',
   'Ada kesalahan yang diulang oleh hampir semua orang, dan kamu tidak perlu melakukannya sendiri untuk belajar darinya. Pertama: $f(x)$ dianggap $f$ dikali $x$, padahal $f$ adalah fungsi yang menunggu masukan. Kedua: lupa domain saat membagi variabel, membagi kedua ruas dengan $x$ tanpa memeriksa apakah $x$ bisa nol. Ketiga: membaca $=$ sebagai "hasil", seolah tanda itu tombol enter, padahal $=$ adalah pernyataan bahwa kedua ruas bernilai sama. Keempat: mencampur simbol dan satuan dalam satu tulisan. Kelima: menulis $\\Rightarrow$ padahal maksudnya $=$; implikasi dan kesamaan adalah dua hal berbeda. Keenam: memakai simbol sebelum didefinisikan. Enam pola ini bukan aib. Anggap saja peta ranjau: setelah kamu tahu letaknya, kamu bisa menghindarinya dari jauh tanpa harus meledak lebih dulu.',
   'Kenali pola kesalahan orang lain: kamu tidak perlu terjebak sendiri untuk belajar.',
   'Antara $f(x)$ yang dianggap perkalian dan $=$ yang dibaca "hasil", mana yang pernah kamu sendiri lakukan?',
   'Enam pola yang sering diulang: $f(x)$ dianggap $f$ dikali $x$, lupa domain saat membagi variabel, membaca $=$ sebagai tombol hasil, mencampur simbol dan satuan, menulis $\\Rightarrow$ padahal maksudnya $=$, dan memakai simbol sebelum didefinisikan. Anggap saja peta ranjau: tahu letaknya, kamu menghindar dari jauh.',
   5),

  ('mat-7', 8, 'Latihan Aman dan Bertahap',
   'Jangan langsung pakai $x$. Mulailah dari kotak kosong $\\square$, yang mewakili "sesuatu yang belum diketahui" tanpa terasa misterius. Setelah itu biasakan putaran ini: kalimat, lalu simbol, lalu kalimat kembali. Buat glosarium simbol pribadi, buku kecil berisi setiap simbol yang kamu temui, cara membacanya, dan maknanya. Bacalah soal dengan suara keras, terjemahkan ke kata dulu, baru tulis notasi. Dan ada satu langkah yang sering dilewatkan: minta orang lain membaca notasi yang kamu tulis. Kalau ia salah paham, notasi kamu belum jelas; itu ujian yang tidak pernah berbohong. Yang terakhir, jangan takut salah. Tidak ada hukuman karena keliru; kesalahan dicatat sebagai data, bukan vonis. Dari makna ke simbol, lalu kembali ke makna. Lingkaran kecil itu, diulang setiap hari, lama-lama menjadi fondasi yang membuat belajar matematika terasa aman.',
   'Mulai dari kotak kosong, lalu lakukan putaran: kalimat, simbol, kalimat kembali.',
   'Setelah menulis sebuah notasi, ujian apa yang tidak pernah berbohong?',
   'Minta orang lain membacanya. Kalau ia salah paham, notasi kamu belum jelas. Tidak ada hukuman karena keliru; kesalahan dicatat sebagai data, bukan vonis. Putaran makna, simbol, makna kembali itulah yang membuat belajar matematika terasa aman.',
   5);
