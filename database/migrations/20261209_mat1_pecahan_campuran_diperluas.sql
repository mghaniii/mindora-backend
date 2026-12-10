-- Memperbarui materi mat-1 "Operasi Pecahan Campuran" (5 sub-bab).
-- Ringkasan tiap sub-bab disusun dengan bahasa sehari-hari: dimulai dari
-- situasi nyata, lalu kesimpulan, lalu alasan di balik rumus, sehingga
-- siswa memahami mengapa konsep dan matematika tersebut dibutuhkan.
-- Tanpa akun demo; hanya konten materi.
--
-- Catatan untuk database yang sudah dipakai:
-- - jumlah sub-bab tetap 5 dan module_index 1..5 tidak bergeser, sehingga
--   progres pengguna yang sudah ada tetap valid (hanya isi konten diganti).
-- - Idempoten: aman dijalankan ulang (DELETE + INSERT ulang modul mat-1).
-- Run with the target database already selected.

USE mindora_db;

UPDATE materials
SET description = 'Mengenal pecahan campuran, menyamakan penyebut, lalu menyelesaikan penjumlahan, pengurangan, perkalian, pembagian, dan soal cerita pecahan.',
    total_modules = 5,
    duration_minutes = 31
WHERE id = 'mat-1';

DELETE FROM material_modules WHERE material_id = 'mat-1';

INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES
  ('mat-1', 1, 'Apa Itu Pecahan Campuran?',
   'Bayangkan kamu sedang belanja. Resep kue meminta 1 1/2 kg gula, perjalanan ke rumah teman memakan waktu 2 1/4 jam, dan kain yang dibeli panjangnya 3 2/5 meter. Kalau ditulis 3/2 atau 9/4, orang lain perlu menghitung dulu. Bentuk “satu setengah” atau “dua seperempat” jauh lebih cepat dipahami. Dari kebiasaan inilah lahir pecahan campuran.\nJadi, pecahan campuran adalah gabungan bilangan bulat dan pecahan biasa. Angka 2 1/3 dibaca “dua dan sepertiga”, artinya 2 + 1/3, bukan 2 × 1/3. Karena itu 1 1/2 kg sama dengan 1 kg ditambah 1/2 kg.\nRumus a b/c = (a·c + b)/c sebenarnya hanya cara cepat menuliskannya. Satu bilangan bulat a sama dengan a·c/c, jadi a + b/c = a·c/c + b/c = (a·c + b)/c. Sebaliknya, kalau pembilang dibagi penyebut, hasil baginya menjadi bilangan bulat dan sisanya menjadi pembilang pecahan. Contoh, 2 1/3 = (2·3 + 1)/3 = 7/3, dan 7 ÷ 3 = 2 sisa 1, sehingga kembali menjadi 2 1/3. Keduanya bilangan yang sama, hanya ditulis dengan dua cara.',
   'a b/c = (a·c + b)/c',
   'Tuliskan 3 2/5 dalam bentuk pecahan biasa, lalu kembalikan 17/4 menjadi pecahan campuran.',
   '3 2/5 = 3 + 2/5. Karena 3 = 15/5, maka 3 2/5 = 15/5 + 2/5 = 17/5.\n17 dibagi 4 = 4 bersisa 1. Bagian bulatnya 4, sedangkan sisa 1 menjadi pembilang, sehingga 17/4 = 4 1/4.',
   6),
  ('mat-1', 2, 'Menyamakan Penyebut Pecahan',
   'Bayangkan kamu punya 1/4 kue dan temanmu membawa 2/3 kue. Keduanya tidak bisa langsung dijumlah seperti 3 apel ditambah 2 jeruk, karena ukuran potongannya berbeda. Penyebut pada pecahan menunjukkan ukuran potongan itu.\nJadi, pecahan baru bisa dijumlahkan atau dikurangkan setelah penyebutnya sama. Menyamakan penyebut artinya memotong ulang kedua bagian dengan ukuran yang sama, tanpa mengurangi atau menambah jumlah kue. Setelah ukurannya sama, pembilangnya tinggal dijumlahkan atau dikurangkan.\nMengapa memakai KPK? KPK adalah kelipatan terkecil yang sama-sama dimiliki kedua penyebut, sehingga potongan yang dibuat paling sedikit dan angkanya tidak terlalu besar. Nilai pecahan tidak berubah karena mengalikan pembilang dan penyebut dengan bilangan yang sama artinya mengalikan dengan 1. Misalnya 1/4 = (1·3)/(4·3) = 3/12, dan 2/3 = (2·4)/(3·4) = 8/12. Jadi 1/4 + 2/3 = 3/12 + 8/12 = 11/12.',
   'a/b ± c/d = (a·(K/b) ± c·(K/d))/K, dengan K = KPK(b, d)',
   'Hitung 1/4 + 2/3.',
   'KPK(4, 3) = 12. Karena 12/4 = 3, maka 1/4 = (1·3)/(4·3) = 3/12. Karena 12/3 = 4, maka 2/3 = (2·4)/(3·4) = 8/12. Penyebutnya kini sama, jadi jumlahkan pembilangnya: 3/12 + 8/12 = 11/12. Nilai pecahan tidak berubah karena masing-masing dikalikan 3/3 dan 4/4, yang sama dengan 1.',
   6),
  ('mat-1', 3, 'Penjumlahan & Pengurangan Pecahan Campuran',
   'Bayangkan ibu membeli 2 1/3 kg gula, lalu menambah 1 1/6 kg. Di bengkel, sebatang kayu 3 1/2 m dipotong 1 3/4 m. Angka-angka seperti ini muncul di timbangan dan meteran, jadi kita perlu bisa menjumlahkan dan menguranginya.\nJadi, karena 2 1/3 berarti 2 + 1/3, kita bisa menghitung bagian bulat dan bagian pecahannya secara terpisah, lalu menggabungkannya lagi. Cara lain adalah mengubah semuanya menjadi pecahan biasa lebih dulu. Kedua cara hasilnya sama karena urutan dan pengelompokan penjumlahan tidak mengubah hasil. Memisahkan bagian bulat biasanya lebih cepat karena angkanya tetap kecil.\nRumus a b/c ± d e/f = (a ± d) + (b/c ± e/f) bekerja dengan cara itu: bilangan bulat dikumpulkan dengan bilangan bulat, pecahan dengan pecahan. Penyebut pecahan disamakan lebih dulu. Kalau hasil pecahannya negatif, pinjam 1 dari bagian bulat, sama seperti meminjam 1 puluhan saat mengurangi bilangan bulat. Contoh: 2 1/3 + 1 1/6 = (2 + 1) + (2/6 + 1/6) = 3 + 3/6 = 3 1/2.',
   'a b/c ± d e/f = (a ± d) + (b/c ± e/f), setelah penyebut disamakan',
   'Hitung 2 1/3 + 1 1/6.',
   'KPK(3, 6) = 6, sehingga 1/3 = 2/6. Bagian bulat: 2 + 1 = 3. Bagian pecahan: 1/3 + 1/6 = 2/6 + 1/6 = 3/6 = 1/2. Satukan kembali: 3 + 1/2 = 3 1/2.\nBisa juga melalui pecahan biasa: 2 1/3 = 7/3 = 14/6 dan 1 1/6 = 7/6, sehingga 14/6 + 7/6 = 21/6 = 3 3/6 = 3 1/2. Kedua jalan memberi hasil sama karena bentuk campuran dan pecahan biasa hanyalah dua cara menulis bilangan yang sama.',
   7),
  ('mat-1', 4, 'Perkalian & Pembagian Pecahan',
   'Bayangkan kamu membuat setengah dari resep yang sudah memakai setengah loyang. Berarti kamu mengambil setengah dari setengah. Contoh lain: 1/3 dari 3/4 lahan ditanami, atau diskon 1/4 dari harga. Semua kalimat itu berarti “sebagian dari sebagian”, dan itulah arti perkalian pecahan.\nJadi, a/b × c/d artinya mengambil a bagian dari b potongan, lalu mengambil c bagian dari d potongan lagi. Hasilnya (a·c) bagian dari (b·d) potongan. Karena itu penyebut tidak perlu disamakan: perkalian tidak menggabungkan potongan yang berbeda ukuran, tetapi menghitung sebagian dari suatu bagian. Kalau kedua pecahan kurang dari 1, hasilnya justru lebih kecil, karena yang diambil hanya sebagian dari sebagian.\nPembagian pecahan menjawab pertanyaan berbeda: ada berapa kelompok berukuran c/d di dalam a/b? Karena c/d × d/c = 1, membagi dengan c/d sama dengan mengalikan dengan kebalikannya, yaitu d/c. Jadi a/b ÷ c/d = a/b × d/c. Contoh: 3/5 ÷ 10/9 = 3/5 × 9/10 = 27/50.',
   'a/b × c/d = (a·c)/(b·d);  a/b ÷ c/d = a/b × d/c',
   'Hitung 3/5 ÷ 10/9.',
   '3/5 ÷ 10/9 bertanya: ada berapa kelompok 10/9 dalam 3/5? Karena 10/9 × 9/10 = 1, membagi dengan 10/9 sama dengan mengalikan dengan 9/10. Maka 3/5 ÷ 10/9 = 3/5 × 9/10 = (3·9)/(5·10) = 27/50.',
   6),
  ('mat-1', 5, 'Soal Cerita Pecahan',
   'Bayangkan di kelas Toni memakan 1/4 kue dan Riani memakan 2/4 kue. Lalu guru bertanya, “Berapa sisa kue?” Soal seperti ini tidak datang dalam bentuk simbol, tetapi dalam kalimat sehari-hari. Karena itu, langkah pertama adalah menerjemahkan ceritanya.\nJadi, soal cerita pecahan lebih mudah diselesaikan dalam empat langkah: tentukan apa yang ditanyakan; ubah bagian penting menjadi pecahan; pilih operasi yang sesuai; hitung, lalu kembalikan hasilnya ke cerita. Kata “dari” biasanya berarti perkalian karena menunjukkan sebagian dari suatu bagian. Kata “sisa” berarti pengurangan dari keseluruhan, dan keseluruhan ditulis 1. Kata “digabung” berarti penjumlahan, sedangkan “dibagi rata” berarti pembagian.\nMengapa langkahnya perlu ditulis? Karena kesalahan tersering bukan pada hitungan, tetapi pada pemilihan operasi. Misalnya, 1/4 + 1/2 dianggap 2/6 karena penyebutnya ikut dijumlahkan. Kalau digambar, kue yang sama memperlihatkan bahwa 1/4 + 1/2 = 3/4, sehingga operasi yang benar jadi lebih jelas.',
   '“dari” → ×;  “sisa” → 1 − bagian terpakai;  “digabung” → +;  “dibagi rata” → ÷',
   'Toni memakan 1/4 bagian kue dan Riani memakan 2/4 bagian. Berapa sisa kue?',
   'Langkah 1: yang ditanyakan adalah sisa kue. Langkah 2: Toni memakan 1/4 dan Riani memakan 2/4. Langkah 3: sisa berarti pengurangan dari keseluruhan, sehingga sisa = 1 − (1/4 + 2/4). Langkah 4: bagian yang dimakan = 3/4, maka sisa = 1 − 3/4 = 1/4 bagian kue. Periksa dengan model: satu kue utuh dipotong menjadi 4 bagian, 3 bagian dimakan, tersisa 1 bagian, yaitu 1/4.',
   6);

UPDATE user_material_progress
SET progress_percentage = LEAST(100, ROUND(completed_subtopics * 100 / 5))
WHERE material_id = 'mat-1';
