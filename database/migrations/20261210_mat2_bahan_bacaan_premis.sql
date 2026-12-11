-- Memperkaya bahan bacaan mat-2 "Bilangan Bulat & Garis Bilangan".
-- Ringkasan tiap sub-bab diperluas menjadi beberapa paragraf yang memuat
-- premis (fakta dasar), alasan di balik rumus, dan miskonsepsi umum.
-- Jumlah sub-bab TIDAK berubah (tetap 6), sehingga progres pengguna
-- yang sudah ada tetap valid dan module_index 1..6 tidak bergeser.
-- Hanya menyentuh konten material_modules untuk mat-2.
-- Idempoten: aman dijalankan ulang (DELETE + INSERT ulang modul mat-2).
--
-- Notasi matematika ditulis sebagai LaTeX inline yang dibungkus $...$ dan
-- dirender oleh KaTeX di frontend. Prinsip: hanya ekspresi/opersi/equation
-- yang dibungkus; angka dalam kalimat prosa tetap teks biasa. Karena MySQL
-- memakai backslash sebagai escape, semua backslash LaTeX digandakan.
-- Run with the target database already selected.

USE mindora_db;

DELETE FROM material_modules WHERE material_id = 'mat-2';

INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES
  ('mat-2', 1, 'Mengenal Bilangan Bulat',
   'Bilangan bulat adalah gabungan bilangan cacah dengan lawan-lawannya, yaitu bilangan yang jika dijumlahkan dengan bilangan semula menghasilkan 0. Himpunan bilangan bulat ditulis $B = \\{\\ldots, -3, -2, -1, 0, 1, 2, 3, \\ldots\\}$. Kata "bulat" menegaskan bahwa anggotanya tidak memiliki bagian pecahan, berbeda dengan $\\tfrac{1}{2}$ atau 2,5.\nPremis pertama: setiap bilangan cacah memiliki lawan. Lawan dari 3 adalah -3 karena $3 + (-3) = 0$. Dari kebutuhan mencatat keadaan di bawah titik acuan lahirlah bilangan negatif: suhu di bawah 0, saldo utang, dan kedalaman di bawah permukaan laut. Karena itu 0 menempati kedudukan khusus: ia bukan positif dan bukan negatif, melainkan batas atau titik acuan.\nSetiap bilangan bulat menempati satu titik pada garis bilangan. Jarak titik ke 0 menyatakan besar bilangan, sedangkan posisi kiri-kanan menyatakan arah. Miskonsepsi umum: -5 dianggap lebih besar dari -1 karena $5 > 1$. Padahal tanda minus membalik arah, sehingga makin besar angkanya di belakang tanda minus, makin jauh ke kiri. Jadi $-5 < -1$.',
   '$B = \\{\\ldots, -3, -2, -1, 0, 1, 2, 3, \\ldots\\}$',
   'Sebutkan tiga bilangan bulat negatif.',
   'Contoh: $-1, -5, -100$. Bilangan negatif berada di sebelah kiri nol pada garis bilangan.',
   6),
  ('mat-2', 2, 'Bilangan Bulat dalam Kehidupan',
   'Bilangan bulat dipakai karena banyak keadaan memerlukan dua arah dari satu titik acuan. Suhu diukur dari 0 derajat Celsius: 24 berarti 24 derajat di atas titik beku, sedangkan -18 berarti 18 derajat di bawahnya. Utang Rp50.000 dapat ditulis -50.000, dan kedalaman 8 meter di bawah permukaan laut ditulis -8.\nPremisnya: tanda + dan - menyatakan arah, sedangkan angkanya menyatakan besar atau jarak dari titik acuan. Selisih dua keadaan dihitung dengan pengurangan. Mengurangi bilangan negatif sama dengan menambah lawannya, karena menghapus 18 satuan di bawah nol berarti naik 18 satuan. Maka $24 - (-18) = 24 + 18 = 42$ derajat Celsius.\nAturan ini konsisten untuk semua konteks. Jika kedalaman berubah dari -8 m menjadi -3 m, perubahannya adalah $-3 - (-8) = -3 + 8 = 5$ m, yaitu naik 5 meter. Jika utang -50.000 dilunasi, saldo berubah sebanyak $0 - (-50.000) = +50.000$. Jadi tanda negatif bukan sekadar hiasan, melainkan informasi arah yang wajib diperhitungkan saat menghitung selisih.',
   '',
   'Suhu kamar 24 derajat Celsius dan suhu freezer -18 derajat Celsius. Berapa selisihnya?',
   '$24 - (-18) = 24 + 18 = 42$ derajat Celsius.',
   6),
  ('mat-2', 3, 'Menggambar Garis Bilangan',
   'Garis bilangan adalah gambar dari aturan urutan bilangan bulat. Premisnya sederhana: pilih satu titik sebagai 0, tetapkan satu satuan panjang, lalu letakkan bilangan positif ke kanan dan bilangan negatif ke kiri dengan jarak sesuai besarnya. Bergerak ke kanan berarti bertambah, bergerak ke kiri berarti berkurang.\nDari aturan itu muncul cara membandingkan: $a < b$ tepat ketika a berada di sebelah kiri b. Karena itu $-3 < 2$ bukan disebabkan 3 > 2, melainkan karena -3 berada di kiri 0 dan 2 berada di kanan 0. Untuk dua bilangan negatif, yang lebih ke kiri lebih kecil: $-7 < -2$ karena -7 lebih jauh ke kiri daripada -2.\nJarak sebuah titik ke 0 disebut nilai mutlak. Bilangan yang berlawanan, misalnya -3 dan 3, berjarak sama dari 0 tetapi arahnya berbeda. Miskonsepsi yang sering terjadi adalah mengurutkan bilangan hanya berdasarkan angkanya tanpa memperhatikan tanda dan posisi pada garis bilangan.',
   '',
   'Letakkan -3 dan 2 pada garis bilangan, lalu bandingkan.',
   '-3 berada tiga satuan di kiri 0, sedangkan 2 dua satuan di kanan 0. Karena -3 di kiri 2, maka $-3 < 2$.',
   6),
  ('mat-2', 4, 'Penjumlahan & Pengurangan Bilangan Bulat',
   'Penjumlahan bilangan bulat dapat dibaca sebagai perpindahan pada garis bilangan. Premisnya: menambah bilangan positif berarti melangkah ke kanan, sedangkan menambah bilangan negatif berarti melangkah ke kiri. Dari aturan ini, $7 + (-10)$ berarti mulai dari 7 lalu melangkah 10 satuan ke kiri sehingga berakhir di -3.\nKarena setiap bilangan memiliki lawan yang jumlahnya 0, menambahkan $-b$ sama dengan mengurangi $b$: $a + (-b) = a - b$. Sebaliknya, pengurangan adalah penjumlahan dengan lawan: $a - b = a + (-b)$. Inilah alasan $5 - (-3) = 5 + 3 = 8$, sebab mengurangi 3 satuan ke kiri sama dengan menambah 3 satuan ke kanan.\nUntuk bilangan berlawanan tanda, hasil mengikuti selisih nilai mutlak dan memakai tanda bilangan yang lebih besar, karena perpindahan yang lebih panjang menentukan posisi akhir. Untuk tanda yang sama, besar bilangan dijumlahkan dan tandanya dipertahankan, misalnya $(-4) + (-6) = -10$. Kedua aturan ini bukan hafalan baru, melainkan konsekuensi langsung dari arah perpindahan pada garis bilangan.',
   '$a + (-b) = a - b$;  $a - b = a + (-b)$',
   'Hitung $7 + (-10)$.',
   'Mulai dari 7, lalu melangkah 10 satuan ke kiri sehingga berakhir di -3. Atau dengan aturan selisih: $|7| = 7$ dan $|-10| = 10$, selisihnya $10 - 7 = 3$, dan tanda mengikuti bilangan dengan nilai mutlak lebih besar (negatif), maka hasilnya -3.',
   7),
  ('mat-2', 5, 'Perkalian & Pembagian Bilangan Bulat',
   'Perkalian bilangan bulat berawal dari penjumlahan berulang: $3 \\times 4 = 4 + 4 + 4$. Pola ini menjelaskan aturan tanda. Perhatikan $3 \\times 2 = 6$, $3 \\times 1 = 3$, dan $3 \\times 0 = 0$; setiap kali pengali turun 1, hasilnya berkurang 3. Melanjutkan pola tersebut memberi $3 \\times (-1) = -3$ dan $3 \\times (-2) = -6$, sehingga bilangan positif dikali bilangan negatif menghasilkan bilangan negatif.\nMengapa negatif dikali negatif menghasilkan positif? Gunakan sifat distributif dan premis bahwa bilangan ditambah lawannya sama dengan 0: $(-3) \\times (2 + (-2)) = (-3) \\times 0 = 0$. Di sisi lain, $(-3) \\times 2 + (-3) \\times (-2) = -6 + (-3) \\times (-2)$. Agar jumlahnya 0, hasil $(-3) \\times (-2)$ harus $+6$. Jadi $(-a) \\times (-b) = ab$.\nPembagian adalah kebalikan perkalian: $a \\div b = c$ berarti $c \\times b = a$. Karena itu aturan tandanya sama dengan perkalian: tanda sama menghasilkan positif, tanda berbeda menghasilkan negatif. Contoh: $(-24) \\div (-6) = 4$ dan $(-24) \\div 6 = -4$. Pembagian dengan 0 tidak terdefinisi karena tidak ada bilangan yang jika dikalikan 0 menghasilkan bilangan bukan nol.',
   '$(-a) \\times (-b) = ab$;  $(-a) \\times b = -ab$',
   'Hitung $(-6) \\times 4$ dan $(-6) \\times (-4)$.',
   '$(-6) \\times 4 = -24$ karena tandanya berbeda. $(-6) \\times (-4) = 24$ karena tandanya sama.',
   6),
  ('mat-2', 6, 'Nilai Mutlak Bilangan Bulat',
   'Nilai mutlak $|a|$ adalah jarak bilangan a dari 0 pada garis bilangan. Karena jarak tidak pernah negatif, berlaku $|a| \\ge 0$ untuk semua bilangan bulat. Inilah premis utamanya: nilai mutlak mengukur seberapa jauh bilangan dari 0, bukan ke arah mana bilangan itu berada.\nUntuk $a \\ge 0$, jaraknya sama dengan bilangan itu sendiri sehingga $|a| = a$. Untuk $a < 0$, bilangan itu sudah negatif, sehingga lawannya $-a$ justru positif: $|-9| = -(-9) = 9$. Jadi rumus $|a| = -a$ pada $a < 0$ tidak berarti hasilnya negatif; -a di sini adalah bilangan positif yang menyatakan jarak.\nKonsekuensinya, persamaan $|x| = 3$ memiliki dua penyelesaian, yaitu $x = 3$ dan $x = -3$, karena keduanya berjarak 3 dari 0. Miskonsepsi umum adalah menganggap nilai mutlak sekadar menghapus tanda minus. Yang benar, nilai mutlak memberi jarak, dan jarak itulah yang selalu lebih besar dari atau sama dengan nol.',
   '$|a| = a$ untuk $a \\ge 0$;  $|a| = -a$ untuk $a < 0$',
   'Hitung $|-9| + |3|$.',
   '$|-9| = 9$ karena -9 berjarak 9 satuan dari 0, dan $|3| = 3$. Maka $9 + 3 = 12$.',
   6);
