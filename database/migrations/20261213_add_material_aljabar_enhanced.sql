-- ============================================================
-- 20261213 — Enhance Materi Aljabar dengan Konten "Mengapa" & LaTeX
-- KOMUNIKATIF + MYSQL-SAFE + MATHTEXT-SAFE
-- Pattern: Sinkron dengan migrasi 20261210_mat2_bahan_bacaan_premis.sql
--
-- Perbaikan dari versi sebelumnya:
--   1. Backslash digandakan (\\cdot) untuk MySQL
--   2. Markdown **bold** dihapus dari description_detail (MathText
--      tidak render markdown)
--   3. Narasi diperpanjang dengan prinsip komunikasi:
--      - Direct address "kamu"
--      - Concrete imagery (bayangkan..., analogi apel-jeruk, koin)
--      - Curiosity gap (kenapa...? bukan karena...)
--      - Rule of three di deskripsi
--      - Storytelling arc per modul: hook → setup → reveal → payoff
--      - Contrast (bukan X, tapi Y)
--      - Closure di modul terakhir
--   4. Semua LaTeX dibungkus $...$, kata Indonesia pakai \\text{...}
-- ============================================================

-- 1. Update deskripsi materi mat-3 (prosa tanpa markdown)
UPDATE materials
SET description_detail = 'Bayangkan kamu berbelanja di toko buku. Kamu ingin membeli tiga buku yang harganya sama, tetapi belum tahu berapa harganya. Bagaimana cara menuliskan total belanja sebelum sampai di kasir? Di sinilah aljabar lahir. Aljabar adalah bahasa untuk bicara tentang hal yang belum kita ketahui — seperti harga buku, usia seseorang, atau jarak yang belum diukur — tanpa harus menebak angkanya. Variabel seperti $x$ adalah wadah kosong yang bisa diisi nilai apa pun. Konstanta seperti $3$ atau $5$ adalah angka yang sudah pasti. Ketika keduanya bertemu, kita bisa menyusun model yang menjawab pertanyaan sederhana: kalau harganya ternyata sekian, berapa total belanjaku? Materi ini tidak akan menyuruhmu menghafal rumus. Sebaliknya, ia mengajakmu menemukan sendiri alasan di balik setiap aturan: kenapa hanya suku sejenis yang bisa digabung, kenapa distributif harus menyebar ke semua bagian, dan kenapa soal cerita lebih mudah dipecahkan dengan variabel. Setiap rumus punya cerita, dan setiap cerita masuk akal. Setelah membacanya, kamu tidak hanya bisa menghitung — kamu akan paham kenapa cara itu dipilih, dan kapan memakainya.'
WHERE id = 'mat-3';

-- 2. DELETE lama (idempoten, aman dijalankan ulang)
DELETE FROM material_modules WHERE material_id = 'mat-3';

-- 3. INSERT 6 modul mat-3 (MySQL-escaped, narasi komunikatif)
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES

  ('mat-3', 1, 'Variabel & Konstanta',
   'Bayangkan kamu masuk ke toko buku, ingin membeli $3$ buku yang sama, tetapi harganya belum kamu lihat. Kamu tetap ingin tahu total belanja sebelum ke kasir. Bagaimana caranya? Di sinilah variabel berperan. Kita beri nama harga satu buku dengan $x$ — bukan karena kita tahu nilainya, tetapi justru karena kita belum tahu. Total belanja bisa langsung ditulis $3x$: tiga kali harga yang belum diketahui. Angka $3$ disebut koefisien (berapa kali variabel dipakai), $x$ disebut variabel (nilai yang belum diketahui), dan jika ada angka yang berdiri sendiri seperti $5$, itu disebut konstanta (nilai yang sudah pasti). Inilah fondasi aljabar: memberi nama pada hal yang belum kita ketahui, supaya bisa dihitung ketika nilainya ditemukan. Bukan hafalan — ini cara otak manusia menyimpan informasi yang belum lengkap agar siap dipakai nanti.',
   '$ax + b$: $a$ = koefisien, $x$ = variabel, $b$ = konstanta. Nilai $a$ dan $b$ tetap; nilai $x$ menunggu diisi.',
   'Tentukan variabel, koefisien, dan konstanta dari $7y + 3$.',
   'Variabelnya $y$ (yang belum diketahui). Koefisiennya $7$ (mengalikan $y$, artinya tujuh kali $y$). Konstantanya $3$ (berdiri sendiri sebagai nilai tetap). Perhatikan: koefisien selalu menempel pada variabel; konstanta berdiri sendiri.',
   40),

  ('mat-3', 2, 'Suku dalam Bentuk Aljabar',
   'Coba hitung cepat: $3$ apel ditambah $5$ apel. Berapa? Mudah — $8$ apel. Sekarang: $3$ apel ditambah $5$ jeruk. Berapa? Jawabannya bukan $8$ apel, dan bukan $8$ jeruk — jawabannya tetap "tiga apel dan lima jeruk". Tidak bisa digabung. Prinsip inilah yang bekerja di balik suku aljabar. Suku adalah setiap bagian yang dipisahkan tanda $+$ atau $-$. Dua suku bisa digabung hanya jika keduanya "sejenis" — sama variabel dan sama pangkatnya. $3x$ dan $5x$ sejenis (sama-sama $x$), jadi bisa digabung menjadi $8x$. Tetapi $3x^2$ dan $5x$ tidak sejenis (pangkat $x$ berbeda), jadi tetap terpisah. Rumus $ax + bx = (a+b)x$ bukan aturan ajaib — itu hanya cara singkat menuliskan "tiga apel plus lima apel sama dengan delapan apel" dalam bahasa matematika.',
   '$ax + bx = (a+b)x$: koefisien digabung karena variabel dan pangkatnya sama. Suku tak sejenis tetap terpisah.',
   'Berapa banyak suku dalam $4x^2 - 3x + 7$? Sebutkan suku-sukunya, lalu jelaskan mana yang bisa digabung.',
   'Ada $3$ suku: $4x^2$, $-3x$, dan $7$. Tanda minus ikut ke dalam suku $-3x$. Tidak ada yang bisa digabung karena $x^2$, $x$, dan konstanta adalah tiga "jenis" berbeda — seperti apel, jeruk, dan koin. Masing-masing tetap terpisah.',
   40),

  ('mat-3', 3, 'Penjumlahan & Pengurangan',
   'Bayangkan kamu punya $5$ koin seribu dan $3$ koin lima ratus. Kamu pakai $2$ koin seribu untuk bayar parkir. Berapa uangmu sekarang? Kamu tidak mungkin menjumlahkan $5$ dan $3$ jadi $8$, lalu dikurangi $2$ jadi $6$ — karena koinnya beda nilai. Yang benar: kelompokkan per jenis. Koin seribu tinggal $5 - 2 = 3$, koin lima ratus tetap $3$. Prinsip yang sama berlaku di aljabar. Variabel $x$ adalah "jenis koin" tertentu; konstanta adalah "jenis" lain. Penjumlahan dan pengurangan bekerja dengan mengelompokkan yang sejenis. Rumus $3x + 5 - 2x + 7 = (3x - 2x) + (5 + 7) = x + 12$ menunjukkan alasan setiap langkah: $x$ dengan $x$, konstanta dengan konstanta. Tidak ada yang dicampur — karena mencampur berarti salah hitung.',
   '$ax + bx = (a+b)x$ untuk suku variabel; konstanta dijumlahkan terpisah. Contoh: $3x + 5 - 2x + 7 = (3x - 2x) + (5 + 7) = x + 12$.',
   'Sederhanakan $4a + 3 - 2a + 5$. Jelaskan alasan setiap langkah.',
   'Kelompokkan sejenis: $(4a - 2a) + (3 + 5) = 2a + 8$. $4a$ dan $-2a$ sama-sama "koin berlabel $a$", jadi boleh digabung menjadi $2a$. Angka $3$ dan $5$ sama-sama konstanta, jadi digabung menjadi $8$. Hasil akhir $2a + 8$ — tidak bisa disederhanakan lagi karena $a$ dan konstanta beda jenis.',
   40),

  ('mat-3', 4, 'Perkalian',
   'Kamu membeli $2$ paket alat tulis. Tiap paket berisi $1$ buku dan $4$ pensil. Berapa total barang yang kamu bawa? Ada dua cara menghitung. Cara pertama: $1$ paket berisi $5$ barang, jadi $2$ paket berisi $2 \\times 5 = 10$ barang. Cara kedua: hitung per jenis — $2$ buku dan $8$ pensil, totalnya juga $10$. Kedua cara memberi hasil sama. Itulah ide di balik sifat distributif: $2 \\times (1 + 4) = 2 \\times 1 + 2 \\times 4$. Perkalian "menyebar" ke setiap bagian di dalam kurung — bukan karena aturan, tetapi karena memang setiap bagian harus mendapat bagian yang sama. Kalau salah satu bagian dilewat, hasilnya tidak seimbang. Inilah kenapa $a(b+c) = ab + ac$ harus dipakai saat mengalikan bilangan dengan bentuk dalam kurung.',
   '$a(b+c) = ab + ac$: sifat distributif. Perkalian disebar ke setiap suku di dalam kurung.',
   'Jabarkan $2(x + 4)$ dan jelaskan alasannya.',
   '$2(x+4) = 2 \\times x + 2 \\times 4 = 2x + 8$. Angka $2$ dikalikan ke $x$ dan ke $4$ — keduanya berada di dalam kurung, jadi keduanya mendapat bagian yang sama. Kalau hanya salah satu dikalikan, hasilnya tidak seimbang.',
   40),

  ('mat-3', 5, 'Soal Cerita',
   'Andi $5$ tahun lebih tua dari Budi. Kamu tidak tahu usia Budi, tetapi kamu tetap bisa menuliskan usia Andi. Caranya: misalkan usia Budi $b$, lalu usia Andi cukup ditulis $b + 5$. Sekarang kamu punya "jawaban siap pakai". Begitu ada yang memberi tahu usia Budi, misalnya $10$ tahun, kamu tinggal masukkan: usia Andi $= 10 + 5 = 15$ tahun. Aljabar di sini bertindak seperti "bahasa kompresi" — memampatkan cerita panjang menjadi satu ekspresi pendek yang bisa dihitung kapan saja. Inilah inti kegunaan aljabar di dunia nyata: bukan untuk mengganti angka, tetapi untuk menyimpan hubungan antara angka yang sudah diketahui dan yang belum. Setelah kamu bisa menerjemahkan cerita menjadi simbol, soal matematika berubah dari "tebak-tebakan" menjadi "hitung terarah".',
   'Jika usia Budi $= b$, maka usia Andi $= b + 5$. Pola umum: nilai yang belum diketahui dimisalkan variabel, lalu hubungan antarnilai ditulis dengan operasi aljabar.',
   'Umur Andi $5$ tahun lebih tua dari Budi. Jika usia Budi adalah $b$, tuliskan usia Andi. Lalu, berapa usia Andi jika usia Budi $10$ tahun?',
   'Usia Andi $= b + 5$ — karena "lebih tua $5$ tahun" berarti menambah $5$ pada usia Budi yang belum diketahui. Jika $b = 10$, maka usia Andi $= 10 + 5 = 15$ tahun. Perhatikan: model $b + 5$ berlaku untuk semua nilai $b$ — inilah kekuatan variabel, satu rumus untuk banyak kemungkinan.',
   40),

  ('mat-3', 6, 'Ringkasan & Latihan',
   'Sekarang kamu memegang enam alat: variabel untuk menamai yang belum diketahui, konstanta untuk yang sudah pasti, konsep suku untuk mengelompokkan, penjumlahan-pengurangan untuk menggabung yang sejenis, sifat distributif untuk menyebar perkalian, dan penerjemahan cerita menjadi model. Masing-masing punya alasan: variabel ada karena tidak semua informasi tersedia di awal; suku sejenis ada karena hanya "apel dengan apel" yang bisa dijumlahkan; distributif ada karena perkalian harus adil ke setiap bagian; soal cerita ada karena dunia nyata datang sebagai cerita, bukan sebagai persamaan siap pakai. Ketika semua alat ini dipakai bersama, aljabar berhenti terasa seperti hafalan — ia menjadi cara berpikir untuk melihat struktur di balik angka. Latihan di bawah menggabungkan semuanya: distributif dulu, lalu gabung suku sejenis. Ini bukan ujian hafalan, tetapi undangan untuk membuktikan bahwa alasan-alasan tadi benar-benar bekerja.',
   'Distributif dulu, baru gabung sejenis: $a(b+c) = ab + ac$, lalu $ab + bx = (a+b)x$. Contoh: $5(2x+3)-4x = 10x+15-4x = (10x-4x)+15 = 6x+15$.',
   'Sederhanakan $5(2x+3)-4x$ lalu jelaskan alasan setiap langkah.',
   '$5(2x+3)-4x = 10x + 15 - 4x$ (langkah 1: distributif — $5$ dikali ke $2x$ dan ke $3$). Lalu $= (10x - 4x) + 15$ (langkah 2: kelompokkan sejenis). Hasilnya $6x + 15$. Setiap langkah punya alasan: distributif dulu karena kurung harus disebar, baru gabung sejenis karena sekarang semuanya sejenis.',
   45);