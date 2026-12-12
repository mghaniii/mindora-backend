-- ============================================================
--  MINDORA — SEED SUB-BAB MATERI (Fase 1 halaman detail materi)
--
--  Cara pakai: mysql -u root mindora_db < seed_material_modules.sql
--  atau phpMyAdmin -> Import. File ini aman dijalankan ulang
--  (baris seed dihapus lalu disisihkan ulang). Tabel users dan
--  tabel lain TIDAK disentuh.
--
--  Prasyarat: tabel materials sudah ada (dari schema.sql) dan
--  tabel material_modules sudah dibuat oleh
--  migrations/20261208_material_modules.sql.
--
--  Isi: 34 sub-bab untuk 6 materi (mat-1 .. mat-6), masing-masing
--  berisi judul, ringkasan, rumus kunci, contoh soal + pembahasan.
-- ============================================================

USE mindora_db;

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
  ('mat-3', 1, 'Variabel & Konstanta', 'Variabel $x$ mewakili nilai yang belum diketahui; Konstanta $c$ memiliki nilai tetap.
Konsep: Variabel = "kotak nilai" belum dibuka; Konstan = "nilai tetap" yang never berubah. Alasan: Memungkinkan berdiskusi tentang "sesuatu" tanpa nilai pasti.', '', 'Pada bentuk 3x + 5, sebutkan variabel, koefisien, dan konstanta.', 'Variabelnya x, koefisiennya 3, dan konstantanya 5.', 6),
  ('mat-3', 2, 'Suku dalam Bentuk Aljabar', 'Suku = setiap bagian yang dipisahkan tanda + atau -.
Alasan: Seperti menyabung apel dengan apel, tidak bisa menyabungapel dengan jeruk (beda "jenis" variabel/pangkat). Hanya koefisien saja yang bisa dijumlahkan, variabel tetap.', '', 'Tentukan banyaknya suku pada 2x² - 5x + 7.', 'Bentuk tersebut memiliki tiga suku, yaitu 2x², -5x, dan 7.', 6),
  ('mat-3', 3, 'Penjumlahan & Pengurangan Bentuk Aljabar', 'Hanya suku sejenis yang bisa digabung; konstanta dipisah dengan variabel.
Alasan: Seperti bilang "3 apel + 5 jeruk = 8 apel" — tidak logis, karena "jenis" berbeda. Variabel dan konstanta memiliki "jenis" berbeda. Hanya bisa digabungkan secara terpisah: suku x ditambah suku x, konstanta ditambah konstanta.', 'ax + bx = (a + b)x', 'Sederhanakan 3x + 5 - 2x + 7.', 'Suku sejenis: 3x - 2x = x. Konstanta: 5 + 7 = 12. Maka hasilnya x + 12.', 6),
  ('mat-3', 4, 'Perkalian Bentuk Aljabar', 'Sifat Distributif = "memperbanyak ke seluruh bagian".
Alasan: Seperti membagi kue kepada 3 teman — masing-masing mendapat bagiannya (distribusi). Jika tidak dibagi, satu orang dapat semua dan sisanya habis. Alasan ada sifat distributif agar perkalian bisa menjangkau setiap bagian dalam tanda kurung.', 'a(b + c) = ab + ac', 'Tentukan hasil dari 4(x + 3).', '4(x + 3) = 4·x + 4·3 = 4x + 12.', 6),
  ('mat-3', 5, 'Soal Cerita Bentuk Aljabar', 'Diterjemahkan ke aljabar untuk "mengompres" situasi nyata menjadi matematika.
Alasan: Masalah nyata memiliki banyak informasi. Aljabar mengisolasi variabel yang dicari dari banyak detail lain. Tanpa aljabar, informasi sulit diorganisir menjadi satu persamaan. Aljabar adalah "terjemahan" dari situasi nyata ke matematika.', '', 'Umur Rian 3 tahun lebih tua dari umur Sinta. Jika umur Sinta dinyatakan sebagai s, tuliskan umur Rian.', 'Umur Rian = s + 3.', 6),

  ('mat-3', 6, 'Ringkasan & Latihan',
   'Ringkasan semua konsep variabel & bentuk aljabar yang telah dipelajari modul 1-5.
   Semua rumus di atas dapat di-combine (digabungkan) menggunakan operasi dasar aljabar (penjumlahan, pengurangan, perkalian).
   Latihan campuran: sederhanakan berbagai bentuk aljabar yang melibatkan variabel, konstanta, suku, dan perkalian.
   Latihan soal cerita variabel: "Umur Andi 5 tahun lebih tua dari Budi. Jika usia Budi = $b$, tuliskan usia Andi = $b + 5$." Dengan jawaban: $b + 5$.',
   '',
   'Umur Andi 5 tahun lebih tua dari Budi. Jika usia Budi = $b$, tuliskan usia Andi = $b + 5$.',
   'Umur Andi = $b + 5$',
   6),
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
