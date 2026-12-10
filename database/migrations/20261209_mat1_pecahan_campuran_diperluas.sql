-- Memperluas materi mat-1 "Operasi Pecahan Campuran" dari 4 menjadi 5
-- sub-bab dengan konten bahan bacaan yang lebih utuh: penjelasan konsep
-- (apa itu pecahan campuran), intuisi "di balik layar", dan fakta
-- menarik. Tanpa akun demo; hanya konten materi.
--
-- Catatan untuk database yang sudah dipakai:
-- - total_modules mat-1 berubah dari 4 menjadi 5, sehingga pengguna
--   yang menyelesaikan 4 sub-bab lama akan menjadi 4/5 (status kembali
--   in_progress; persentase dihitung ulang di bawah).
-- - Baris user_material_progress hanya persentasenya yang diperbarui;
--   status diturunkan otomatis oleh backend dari completed_subtopics.
-- Idempoten: aman dijalankan ulang (DELETE + INSERT ulang modul mat-1).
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
   'Pecahan campuran adalah bilangan yang memadukan bilangan bulat dan pecahan biasa, contohnya 2 1/3 yang dibaca dua satu-per-tiga. Di balik tulisannya, 2 1/3 sebenarnya berarti 2 + 1/3: spasi di antara kedua bilangan itu dibaca “dan”, bukan perkalian. Pecahan campuran dipakai karena banyak besaran dalam kehidupan sehari-hari tidak bulat: 1 1/2 kg gula, 2 1/4 jam perjalanan, tinggi badan 1 3/4 meter.\nKapan pun diperlukan, bilangan ini dapat diubah menjadi pecahan biasa: 2 1/3 = (2·3 + 1)/3 = 7/3. Sebaliknya, 7/3 dapat dikembalikan menjadi 2 1/3. Inilah dua wajah dari bilangan yang sama, dan kemampuan berpindah di antara keduanya menjadi kunci semua operasi pada sub-bab berikutnya.\nTahukah kamu? Sekitar 3.500 tahun lalu, para ahli matematika Mesir Kuno pada dasarnya hanya memakai pecahan dengan pembilang 1, seperti 1/2, 1/3, dan 1/4 (Papirus Rhind, 1550 SM). Akibatnya, menjumlahkan pecahan bagi mereka pekerjaan berat: mereka harus menulis 2/5 sebagai 1/3 + 1/15 melalui tabel khusus. Hari ini kamu dapat melakukan hal yang sama hanya dengan menyamakan penyebut.',
   '2 1/3 = 2 + 1/3 = (2·3 + 1)/3 = 7/3',
   'Tuliskan 3 2/5 dalam bentuk pecahan biasa, lalu kembalikan 17/4 menjadi pecahan campuran.',
   '3 2/5 = 3 + 2/5 = 15/5 + 2/5 = 17/5.\n17 dibagi 4 = 4 bersisa 1, sehingga 17/4 = 4 1/4: bagian bulatnya 4, sedangkan sisanya, 1, menjadi pembilang pecahan.',
   6),
  ('mat-1', 2, 'Menyamakan Penyebut Pecahan',
   'Pecahan hanya dapat dijumlahkan atau dikurangkan jika penyebutnya sama, karena penyebut menyatakan ukuran potongan. Bayangkan 1/4 dan 2/3 sebagai potongan kue dengan ukuran berbeda: keduanya tidak dapat langsung dihitung. Solusinya adalah menyeragamkan ukuran potongan tanpa mengubah besar porsi, yaitu memakai KPK dari kedua penyebut.\nKPK(4, 3) = 12 menghasilkan 1/4 = 3/12 (setiap potongan perempat dipotong menjadi tiga) dan 2/3 = 8/12. Pecahan seperti ini disebut pecahan senilai: nilainya sama, “kemasannya” berbeda. Setelah ukurannya sama, pembilang tinggal dijumlah atau dikurangi seperti bilangan biasa.\nMengapa memakai KPK, bukan kelipatan persekutuan lain? KPK menghasilkan ukuran potongan terkecil yang masih cocok untuk kedua pecahan, sehingga angka yang dikerjakan tetap ringkas.',
   'a/b ± c/d: ubah ke pecahan senilai dengan KPK(b,d), lalu jumlah/kurangi pembilangnya',
   'Hitung 1/4 + 2/3.',
   'KPK(4, 3) = 12. Ubah ke pecahan senilai: 1/4 = 3/12 dan 2/3 = 8/12. Jumlahkan pembilangnya: 3/12 + 8/12 = 11/12.',
   6),
  ('mat-1', 3, 'Penjumlahan & Pengurangan Pecahan Campuran',
   'Untuk menghitung 2 1/3 + 1 1/6 ada dua jalan. Jalan pertama: ubah kedua pecahan campuran menjadi pecahan biasa, 2 1/3 = 7/3 dan 1 1/6 = 7/6, lalu samakan penyebut seperti pada sub-bab sebelumnya. Jalan kedua: pisahkan bagian bulat dan bagian pecahannya, hitung masing-masing, lalu satukan kembali.\nDengan jalan kedua, bagian bulat 2 + 1 = 3, sedangkan pecahannya 1/3 + 1/6 = 2/6 + 1/6 = 3/6 = 1/2, sehingga hasilnya 3 1/2. Jalan kedua sering lebih cepat karena angka yang dihitung tetap kecil. Pengurangan dikerjakan dengan cara yang sama; jika pecahan pengurangnya lebih besar, pinjam dahulu satu unit dari bagian bulat.',
   'a b/c ± d e/f: jumlah (atau kurang) bagian bulat dan pecahan secara terpisah',
   'Hitung 2 1/3 + 1 1/6.',
   'KPK(3, 6) = 6. Bagian bulat: 2 + 1 = 3. Pecahan: 1/3 + 1/6 = 2/6 + 1/6 = 3/6 = 1/2. Satukan: 3 + 1/2 = 3 1/2.\nBisa juga melalui pecahan biasa: 2 1/3 = 7/3 = 14/6 dan 1 1/6 = 7/6, sehingga 14/6 + 7/6 = 21/6 = 3 3/6 = 3 1/2. Kedua jalan memberikan hasil yang sama.',
   7),
  ('mat-1', 4, 'Perkalian & Pembagian Pecahan',
   'Berbeda dengan penjumlahan, perkalian pecahan tidak memerlukan penyebut yang sama: kalikan pembilang dengan pembilang dan penyebut dengan penyebut. Di balik layar, perkalian pecahan berarti mengambil sebagian dari sebagian: setengah dari setengah = 1/2 × 1/2 = 1/4. Itulah sebabnya mengalikan pecahan justru membuat hasilnya lebih kecil, kebalikan dari perkalian bilangan bulat.\nPembagian dikerjakan dengan membalik pecahan pembagi lalu mengalikannya, karena suatu pecahan dikalikan dengan kebalikannya akan menghasilkan 1. Jadi, membagi dengan 10/9 sama saja dengan mengalikan dengan 9/10.',
   'a/b × c/d = (a·c)/(b·d);  a/b ÷ c/d = a/b × d/c',
   'Hitung 3/5 ÷ 10/9.',
   'Balik pecahan pembaginya: 3/5 ÷ 10/9 = 3/5 × 9/10 = (3·9)/(5·10) = 27/50.',
   6),
  ('mat-1', 5, 'Soal Cerita Pecahan',
   'Soal cerita pecahan menjadi mudah bila dikerjakan dengan empat langkah: baca soal lalu tentukan apa yang ditanyakan; nyatakan kalimat penting sebagai pecahan, misalnya setengah loyang = 1/2; pilih operasi yang sesuai (sisa memakai pengurangan, gabungan memakai penjumlahan, dan kata “dari” biasanya menandai perkalian); terakhir, hitung lalu kembalikan hasilnya ke konteks soal.\nJika ragu, gambar modelnya. Menggambar loyang kue memperlihatkan dengan jelas bahwa 1/4 + 1/2 = 3/4, bukan 2/6.',
   '',
   'Toni memakan 1/4 bagian kue dan Riani memakan 2/4 bagian. Berapa sisa kue?',
   'Langkah 1: ditanyakan sisa kue. Langkah 2: Toni memakan 1/4 dan Riani memakan 2/4. Langkah 3: sisa = 1 − (1/4 + 2/4). Langkah 4: bagian yang dimakan = 3/4, sehingga sisa = 1 − 3/4 = 1/4 bagian kue.',
   6);

UPDATE user_material_progress
SET progress_percentage = LEAST(100, ROUND(completed_subtopics * 100 / 5))
WHERE material_id = 'mat-1';
