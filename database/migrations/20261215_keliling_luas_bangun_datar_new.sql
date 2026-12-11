-- ============================================================
-- 2026-12-14 — Enhanced Keliling & Luas Bangun Datar (mat-5)
-- KOMUNIKATIF + MYSQL-SAFE + MATHTEXT-SAFE
--   - Backslash digandakan (\\times, \\pi, \\tfrac, ...)
--   - Semua LaTeX dibungkus $...$, kata Indonesia pakai \\text{...}
--   - Deskripsi = prosa pendek tanpa markdown
--   - Prinsip komunikasi: direct address, concrete imagery,
--     curiosity gap, rule of three, storytelling arc, contrast, closure
-- ============================================================

USE mindora_db;

-- 1. UPDATE deskripsi materi mat-5 (hook + janji, tanpa markdown)
UPDATE materials SET description = 'Bayangkan kamu akan membeli pagar untuk taman. Sebelum ke toko, kamu perlu tahu dua hal: berapa meter pagar yang dibeli, dan berapa luas rumput yang akan ditanam. Dua pertanyaan sederhana ini membuka pintu ke seluruh geometri bangun datar. Materi ini tidak akan menyuruhmu menghafal rumus. Sebaliknya, ia akan mengajakmu menemukan sendiri alasan di balik setiap rumus: kenapa persegi memakai $4 \\times s$ dan bukan angka lain, kenapa segitiga selalu mengandung $\\tfrac{1}{2}$, dan kenapa $\\pi$ tak pernah lepas dari lingkaran. Setiap rumus punya cerita, dan setiap cerita masuk akal. Setelah membacanya, kamu tidak hanya bisa menghitung keliling dan luas — kamu akan paham kenapa rumus itu ada, dan kapan memakainya.'
WHERE id = 'mat-5';

-- 2. DELETE lama (idempoten)
DELETE FROM material_modules WHERE material_id = 'mat-5';

-- 3. INSERT 6 modul mat-5 (narasi komunikatif, MySQL-escaped)
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES

  ('mat-5', 1, 'Konsep Dasar Keliling & Luas',
   'Tutup mata sebentar, lalu bayangkan kamu berjalan mengelilingi lapangan. Setiap langkah menelusuri pinggir — itulah keliling. Sekarang bayangkan kamu mengecat seluruh lapangannya; setiap kuas menyentuh bagian dalam — itulah luas. Kenapa kedua hal ini harus dibedakan? Karena keliling bicara tentang panjang (satuannya meter), sedangkan luas bicara tentang isi (satuannya meter persegi). Ibarat kue: keliling adalah pita di pinggirnya, luas adalah krim di seluruh permukaannya. Dua hal berbeda, dua cara ukur berbeda. Persegi punya $4$ sisi sama panjang, jadi kelilingnya $4 \\times s$. Persegi panjang punya $2$ pasang sisi, jadi kelilingnya $2 \\times (p + l)$. Segitiga punya $3$ sisi bebas, jadi kelilingnya $a + b + c$. Lingkaran tidak punya sisi lurus, jadi kelilingnya butuh konstanta khusus, yaitu $\\pi$. Memahami kenapa setiap bangun berbeda membuat geometri menjadi alat berpikir, bukan hafalan.',
   'Keliling = jumlah semua sisi (satuan panjang); Luas = isi area (satuan persegi)',
   'Kamu ingin memagari taman persegi panjang berukuran $10 \\text{ m} \\times 6 \\text{ m}$, lalu menanam rumput di seluruh permukaannya. Berapa meter pagar yang dibutuhkan, dan berapa meter persegi rumput?',
   'Keliling (pagar) = $10 + 6 + 10 + 6 = 32 \\text{ m}$ — jumlah semua sisi. Luas (rumput) = $10 \\times 6 = 60 \\text{ m}^2$ — isi area. Perhatikan: satuan keliling adalah meter, satuan luas adalah meter persegi. Dua pertanyaan berbeda, dua jawaban berbeda.',
   40),

  ('mat-5', 2, 'Persegi',
   'Persegi adalah bangun paling jujur. Semua sisinya sama panjang, semua sudutnya siku-siku ($90^\\circ$). Tidak ada yang menipu. Kalau kamu mengelilingi persegi, kamu menempuh $4$ sisi yang panjangnya sama — bukan 3, bukan 5, tepat 4. Itu sebabnya kelilingnya $4 \\times s$, bukan angka lain. Lalu kenapa luasnya $s \\times s$? Bayangkan kamu mengisi persegi dengan kotak-kotak kecil berukuran $1 \\times 1$. Kalau sisinya $5 \\text{ cm}$, kamu butuh $5$ baris kotak, masing-masing berisi $5$ kotak. Totalnya $25$ kotak, bukan $10$. Itu sebabnya $5^2$, bukan $5 \\times 2$. Karena persegi punya simetri penuh, rumusnya menjadi yang paling sederhana dari semua bangun datar.',
   '$K = 4 \\times s$; $L = s \\times s = s^2$',
   'Sebuah kamar berbentuk persegi dengan sisi $5 \\text{ m}$. Berapa meter plin (list di tepi dinding) yang dibutuhkan, dan berapa meter persegi keramik untuk lantainya?',
   'Plin (keliling) = $4 \\times 5 = 20 \\text{ m}$ — empat sisi sama panjang. Keramik (luas) = $5 \\times 5 = 25 \\text{ m}^2$ — lima baris lima kolom kotak satuan. Plin mengukur pinggir, keramik mengisi dalam.',
   40),

  ('mat-5', 3, 'Persegi Panjang',
   'Perhatikan pintu kamarmu, layar HP-mu, atau buku di mejamu. Semuanya persegi panjang. Bentuk paling umum di sekitar kita. Kenapa kelilingnya $2 \\times (p + l)$? Bayangkan kamu menelusuri tepi pintu: kamu mulai dari sisi panjang, lalu sisi lebar, lalu sisi panjang lagi, lalu sisi lebar lagi. Kamu menemui panjang dua kali dan lebar dua kali. Itulah sebabnya $p + l + p + l$, yang kita tulis ulang menjadi $2 \\times (p + l)$ — bukan karena aturan, tetapi karena kamu memang mengelilinginya dua kali. Untuk luas, bayangkan lantai yang akan dipasang keramik. Lebar menentukan berapa keramik per baris, panjang menentukan berapa baris. Kalikan keduanya, dan kamu tahu total keramik yang dibutuhkan. Itulah $p \\times l$: bukan hafalan, tapi cara menghitung isi.',
   '$K = 2 \\times (p + l)$; $L = p \\times l$',
   'Sebuah pintu berukuran $2 \\text{ m} \\times 1 \\text{ m}$. Berapa meter lis kayu untuk tepinya, dan berapa meter persegi kayu untuk permukaannya?',
   'Lis (keliling) = $2 \\times (2 + 1) = 6 \\text{ m}$ — dua kali panjang, dua kali lebar. Permukaan (luas) = $2 \\times 1 = 2 \\text{ m}^2$ — satu baris kotak berukuran panjang, dengan lebar sebagai tinggi. Perhatikan bahwa keliling $6$ dan luas $2$ tidak bisa dibandingkan langsung — satu meter, satu meter persegi.',
   40),

  ('mat-5', 4, 'Segitiga',
   'Ambil selembar roti, lalu potong secara diagonal. Sekarang kamu punya dua potong segitiga yang tadinya satu roti utuh. Itulah kunci kenapa luas segitiga selalu mengandung $\\tfrac{1}{2}$. Setiap segitiga adalah setengah dari persegi panjang yang membungkusnya. Kalau kamu punya persegi panjang $6 \\times 4$ dan memotongnya diagonal, tiap segitiga luasnya $12$, bukan $24$ — tepat setengahnya. Bukan angka ajaib, hanya logika roti yang dipotong. Keliling segitiga berbeda cerita: karena $3$ sisinya bisa bebas panjang, satu-satunya cara jujur adalah menjumlahkan ketiganya. $a + b + c$, tidak ada trik. Jadi segitiga memberi pelajaran penting: rumus lahir dari bentuk, bukan sebaliknya.',
   '$K = a + b + c$; $L = \\tfrac{1}{2} \\times a \\times t$',
   'Atap rumah berbentuk segitiga dengan alas $6 \\text{ m}$, tinggi $4 \\text{ m}$, dan dua sisi miring masing-masing $5 \\text{ m}$. Berapa meter lis untuk tepinya, dan berapa meter persegi genteng untuk menutupinya?',
   'Lis (keliling) = $6 + 5 + 5 = 16 \\text{ m}$ — jumlah ketiga sisi. Genteng (luas) = $\\tfrac{1}{2} \\times 6 \\times 4 = 12 \\text{ m}^2$ — setengah dari persegi panjang $6 \\times 4$. Ingat analogi roti yang dipotong diagonal: segitiga selalu separuh dari persegi panjang yang membungkusnya.',
   40),

  ('mat-5', 5, 'Lingkaran',
   'Kenapa roda berbentuk lingkaran, bukan kotak? Karena lingkaran adalah satu-satunya bentuk yang jaraknya ke pusat selalu sama. Tidak ada sudut yang membuatnya tersandung. Lalu dari mana angka $\\pi$ berasal? Ambil tali, lilitkan ke gelas, ukur panjangnya. Lalu ukur diameternya, dan bagi. Berapa pun besar gelasnya — gelas kecil, drum, atau bahkan matahari — hasilnya selalu sama: sekitar $3{,}14$. Itulah $\\pi$: bukan angka buatan manusia, tapi rasio yang ditemukan alam. Keliling $2\\pi r$ karena diameter adalah $2r$, dan $\\pi$ adalah rasio keliling terhadap diameter. Untuk luas, bayangkan lingkaran dipotong jadi irisan tipis seperti pizza, lalu disusun ulang. Hasilnya mendekati persegi panjang dengan panjang $\\pi r$ dan lebar $r$, sehingga luasnya $\\pi r^2$. Lingkaran tidak punya sudut — dan justru itu yang membuatnya sempurna.',
   '$K = 2\\pi r$; $L = \\pi r^2$',
   'Sebuah kolam ikan berbentuk lingkaran dengan jari-jari $7 \\text{ m}$. Berapa meter pagar kelilingnya, dan berapa meter persegi luas permukaan airnya? (gunakan $\\pi \\approx \\tfrac{22}{7}$)',
   'Pagar (keliling) = $2 \\times \\tfrac{22}{7} \\times 7 = 44 \\text{ m}$ — diameter $14$ dikali $\\pi$. Permukaan (luas) = $\\tfrac{22}{7} \\times 7^2 = 154 \\text{ m}^2$ — jari-jari dikuadratkan dikali $\\pi$. Semua rumus lingkaran selalu memuat $\\pi$ karena $\\pi$ adalah sifat bawaan lingkaran itu sendiri.',
   45),

  ('mat-5', 6, 'Perbandingan & Aplikasi',
   'Sekarang kamu memegang empat rumus. Tapi rumus bukan tujuan — rumus hanyalah alat. Coba lihat meja kerjamu. Buku? Persegi panjang. Jam dinding? Lingkaran. Penggaris segitiga? Segitiga. Setiap benda punya pertanyaan sendiri, dan setiap pertanyaan punya rumus yang menjawabnya. Kenapa harus $4$ di persegi? Karena ada $4$ sisi sama panjang. Kenapa $\\tfrac{1}{2}$ di segitiga? Karena segitiga setengah persegi panjang. Kenapa $\\pi$ di lingkaran? Karena $\\pi$ adalah rasio konstan antara keliling dan diameter. Ketika nanti kamu membeli tanah, memasang keramik, atau membuat pagar taman, kamu akan bertanya: berapa kelilingnya, berapa luasnya. Dan kamu akan tahu jawabannya — bukan karena hafal, tetapi karena paham. Geometri bukan tentang angka. Geometri adalah cara manusia mengukur dunia — dan sekarang, kamu memegang kuncinya.',
   'Luas gabungan = jumlah atau selisih luas tiap bangun; luas segitiga = $\\tfrac{1}{2} \\times$ luas persegi panjang dengan alas dan tinggi sama',
   'Sebuah taman berbentuk persegi panjang $8 \\text{ m} \\times 4 \\text{ m}$. Di tengahnya ada kolam segitiga dengan alas $8 \\text{ m}$ dan tinggi $3 \\text{ m}$. Berapa meter persegi taman yang tersisa untuk rumput?',
   'Luas taman = $8 \\times 4 = 32 \\text{ m}^2$. Luas kolam = $\\tfrac{1}{2} \\times 8 \\times 3 = 12 \\text{ m}^2$ (setengah karena segitiga). Luas rumput = $32 - 12 = 20 \\text{ m}^2$. Perhatikan: setiap bagian memakai rumus sendiri, lalu hasilnya digabung. Itulah kekuatan geometri — memecah masalah besar menjadi bagian-bagian yang bisa dihitung.',
   45);