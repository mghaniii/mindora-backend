-- ------------------------------------------------------------
-- 20261213 — Enhance Materi Aljabar dengan Konten "Mengapa" & LaTeX
-- Pattern: Sinkron dengan migrasi 20261210_mat2_bahan_bacaan_premis.sql
-- Menggunakan tabel material_modules yang sudah ada (bukan tabel baru)
-- Revisi: memperbaiki jawaban contoh, typo, dan memperpanjang bahan bacaan
--         agar user memahami alasan di balik rumus, bukan hanya hafalan.
-- ------------------------------------------------------------

-- 1. Update deskripsi materi mat-3 dengan penjelasan "mengapa aljabar penting"
-- (dilengkapi LaTeX inline $...$ untuk render frontend via MathText)
UPDATE materials
SET description_detail = 'Aljabar bukan sekadar kumpulan rumus yang harus dihafal. Aljabar adalah bahasa untuk menyatakan hubungan, pola, dan nilai yang belum diketahui. Variabel seperti $x$ dipakai ketika ada informasi yang belum lengkap, misalnya harga yang berubah, jarak yang belum diukur, atau usia yang belum diketahui. Setiap rumus aljabar memiliki alasan: mengubah masalah rumit menjadi sederhana, menjaga hubungan tetap seimbang, menggabungkan hal yang sejenis, menyebarkan perkalian ke seluruh bagian, dan menerjemahkan cerita nyata menjadi model matematika. Materi ini mengajak kita bertanya: Mengapa rumus ini lazim dipakai? Apa yang terjadi jika langkahnya dibalik? Nilai apa yang membuat pernyataan ini benar? Dengan memahami alasannya, rumus tidak lagi terasa hafalan, tetapi menjadi **alat bantu pikir** yang masuk akal untuk berbagai kalangan.'
WHERE id = 'mat-3';

-- 2. DELETE lama (idempoten, aman dijalankan ulang)
-- Pattern: sama persis seperti migrasi 20261210 untuk mat-2
DELETE FROM material_modules WHERE material_id = 'mat-3';

-- 3. INSERT 6 modul mat-3 baru dengan LaTeX $...$ inline
-- Setiap modul berisi: title, summary (dengan LaTeX), key_formula, example_problem, example_solution, duration_minutes
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES
  ('mat-3', 1, 'Variabel & Konstanta',
   'Variabel $x$ adalah simbol untuk nilai yang belum diketahui, sedangkan konstanta adalah nilai yang tetap. Koefisien adalah angka yang mengalikan variabel. Mengapa ini perlu? Karena banyak situasi nyata tidak memberikan semua angka di awal. Misalnya, kita tahu harga sebuah buku adalah $3$ kali harga pensil ditambah $5$ ribu rupiah, tetapi harga pensil belum diketahui. Dengan memisalkan harga pensil sebagai $x$, hubungan itu dapat ditulis $3x + 5$. Rumus ini bukan hafalan, melainkan cara singkat menyimpan informasi yang belum lengkap agar bisa dihitung ketika nilai $x$ ditemukan.',
   '$ax + b$: $a$ = koefisien, $x$ = variabel, $b$ = konstanta. Nilai $a$ dan $b$ tetap, sedangkan nilai $x$ dapat berubah.',
   'Tentukan variabel, koefisien, dan konstanta dari $7y + 3$.',
   'Variabelnya $y$, koefisiennya $7$, dan konstantanya $3$. Angka $7$ mengalikan $y$, sedangkan $3$ berdiri sendiri sebagai nilai tetap.',
   40),

  ('mat-3', 2, 'Suku dalam Bentuk Aljabar',
   'Suku adalah setiap bagian bentuk aljabar yang dipisahkan oleh tanda $+$ atau $-$. Suku sejenis adalah suku yang memiliki variabel dan pangkat yang sama. Mengapa hanya suku sejenis yang boleh digabung? Karena $3x$ dan $5x$ sama-sama mewakili kuantitas dengan satuan yang sama. Ibarat $3$ apel ditambah $5$ apel menjadi $8$ apel; tetapi $3$ apel ditambah $5$ jeruk tidak bisa menjadi $8$ apel. Rumus $ax + bx = (a+b)x$ adalah cara singkat menyatakan penggabungan suku sejenis: yang dijumlahkan adalah koefisiennya, sedangkan variabelnya tetap.',
   '$ax + bx = (a+b)x$: hanya koefisien yang digabung karena variabel dan pangkatnya sama.',
   'Berapa banyak suku dalam $4x^2 - 3x + 7$? Sebutkan suku-sukunya.',
   'Ada $3$ suku: $4x^2$, $-3x$, dan $7$. Tanda minus ikut menjadi bagian suku $-3x$. Ketiganya tidak bisa digabung karena $x^2$, $x$, dan konstanta bukan suku sejenis.',
   40),

  ('mat-3', 3, 'Penjumlahan & Pengurangan',
   'Penjumlahan dan pengurangan bentuk aljabar bekerja dengan mengelompokkan suku sejenis. Mengapa konstanta dipisah dari variabel? Karena konstanta tidak memiliki variabel, sehingga tidak bisa digabung dengan suku yang mengandung $x$, $a$, atau variabel lain. Rumus $3x + 5 - 2x + 7 = (3x - 2x) + (5 + 7) = x + 12$ menunjukkan alasan setiap langkah: suku $3x$ dan $-2x$ digabung karena sama-sama mengandung $x$; konstanta $5$ dan $7$ digabung karena sama-sama angka tetap. Dengan cara ini, bentuk aljabar menjadi lebih sederhana tanpa mengubah nilainya.',
   '$ax + bx = (a+b)x$ dan konstanta dijumlahkan terpisah: $3x + 5 - 2x + 7 = (3x - 2x) + (5 + 7) = x + 12$.',
   'Sederhanakan $4a + 3 - 2a + 5$.',
   'Kelompokkan suku sejenis: $(4a - 2a) + (3 + 5) = 2a + 8$. Alasannya, $4a$ dan $-2a$ sama-sama mengandung $a$, sedangkan $3$ dan $5$ adalah konstanta.',
   40),

  ('mat-3', 4, 'Perkalian',
   'Perkalian bentuk aljabar memakai sifat distributif. Mengapa? Karena $a(b+c)$ berarti $a$ dikalikan ke seluruh bagian di dalam kurung, bukan hanya ke $b$ atau hanya ke $c$. Ibarat membagi rata: jika $a$ adalah jumlah kotak dan $(b+c)$ adalah isi tiap kotak, maka setiap bagian harus mendapat perkalian yang sama. Rumus $a(b+c)=ab+ac$ memastikan hubungan tetap setara dan tidak ada bagian yang terlewat. Inilah alasan rumus distributif harus dipakai saat mengalikan bilangan dengan bentuk dalam kurung.',
   '$a(b+c)=ab+ac$: sifat distributif, yaitu perkalian disebarkan ke setiap suku di dalam kurung.',
   'Jabarkan $2(x + 4)$.',
   '$2(x+4)=2\cdot x + 2\cdot 4 = 2x + 8$. Angka $2$ dikalikan ke $x$ dan ke $4$ karena keduanya berada di dalam kurung.',
   40),

  ('mat-3', 5, 'Soal Cerita',
   'Soal cerita menuntut kita menerjemahkan situasi nyata menjadi simbol aljabar. Mengapa memakai variabel? Karena ada informasi yang belum diketahui nilainya, misalnya usia Budi, harga barang, atau jarak tempuh. Jika usia Budi dimisalkan $b$, maka usia Andi yang $5$ tahun lebih tua dapat ditulis $b+5$. Model ini memampatkan cerita menjadi hubungan matematika yang bisa dihitung, diperiksa, dan digunakan ulang. Aljabar membantu kita melihat pola di balik cerita, bukan sekadar menebak jawaban.',
   'Jika usia Budi = $b$, maka usia Andi = $b + 5$ karena Andi $5$ tahun lebih tua. Model umum: nilai yang belum diketahui dimisalkan variabel, lalu hubungan antarnilai ditulis dengan operasi aljabar.',
   'Umur Andi $5$ tahun lebih tua dari Budi. Jika usia Budi adalah $b$, tuliskan usia Andi.',
   'Usia Andi = $b + 5$. Alasannya, kata lebih tua $5$ tahun berarti menambahkan $5$ pada usia Budi yang belum diketahui.',
   40),

  ('mat-3', 6, 'Ringkasan & Latihan',
   'Ringkasan: variabel mewakili nilai yang belum diketahui; konstanta bernilai tetap; suku sejenis dapat digabung; penjumlahan dan pengurangan hanya menggabungkan koefisien suku sejenis; perkalian memakai sifat distributif; soal cerita diterjemahkan menjadi model aljabar. Mengapa semua ini penting? Karena aljabar melatih kita melihat struktur di balik angka dan membuat keputusan berdasarkan hubungan yang logis, bukan hafalan. Latihan berikut menggabungkan semua alasan tersebut agar rumus terasa masuk akal dan dapat dipakai untuk berbagai situasi.',
   '$ax+bx=(a+b)x$; $a(b+c)=ab+ac$; model cerita: nilai yang belum diketahui dimisalkan variabel lalu dihubungkan dengan operasi aljabar.',
   'Sederhanakan $5(2x+3)-4x$ lalu jelaskan alasan setiap langkah.',
   '$5(2x+3)-4x = 10x+15-4x = (10x-4x)+15 = 6x+15$. Langkah pertama memakai sifat distributif, yaitu $5$ dikalikan ke $2x$ dan $3$. Langkah kedua menggabungkan suku sejenis $10x$ dan $-4x$ karena sama-sama mengandung $x$.',
   45);