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
--  Isi: 33 sub-bab untuk 6 materi (mat-1 .. mat-6), masing-masing
--  berisi judul, ringkasan, rumus kunci, contoh soal + pembahasan.
-- ============================================================

USE mindora_db;

DELETE FROM material_modules;

INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES
  ('mat-1', 1, 'Menyamakan Penyebut Pecahan', 'Menjumlahkan atau mengurangkan pecahan dimulai dari menyamakan penyebut menggunakan KPK.', 'a/b ± c/d = (a·KPK/b ± c·KPK/d)/KPK', 'Hitung 1/4 + 2/3.', 'KPK(4,3) = 12. 1/4 = 3/12 dan 2/3 = 8/12, maka 3/12 + 8/12 = 11/12.', 6),
  ('mat-1', 2, 'Penjumlahan & Pengurangan Pecahan Campuran', 'Pecahan campuran dapat diubah ke pecahan biasa atau dijumlahkan bagian bulat dan pecahannya secara terpisah.', 'a b/c = (a·c + b)/c', 'Hitung 2 1/3 + 1 1/6.', 'KPK(3,6) = 6. 2 1/3 = 2 2/6. Bagian bulat: 2 + 1 = 3. Pecahan: 2/6 + 1/6 = 3/6 = 1/2. Hasil 3 1/2.', 7),
  ('mat-1', 3, 'Perkalian & Pembagian Pecahan', 'Perkalian dilakukan tegak lurus pembilang dan penyebut; pembagian dikerjakan dengan membalik pecahan pembaginya.', 'a/b × c/d = (ac)/(bd)', 'Hitung 3/5 ÷ 10/9.', '3/5 × 9/10 = (3×9)/(5×10) = 27/50.', 6),
  ('mat-1', 4, 'Soal Cerita Pecahan', 'Soal cerita pecahan diterjemahkan menjadi operasi pecahan sesuai konteks, lalu diselesaikan dengan aturan yang telah dipelajari.', '', 'Toni memakan 1/4 bagian kue dan Riani memakan 2/4 bagian. Berapa sisa kue?', 'Bagian yang dimakan = 1/4 + 2/4 = 3/4. Sisa = 1 − 3/4 = 1/4 bagian kue.', 6),
  ('mat-2', 1, 'Mengenal Bilangan Bulat', 'Bilangan bulat mencakup bilangan bulat positif, nol, dan bilangan bulat negatif.', 'B = {..., -3, -2, -1, 0, 1, 2, 3, ...}', 'Sebutkan tiga bilangan bulat negatif.', 'Contoh: -1, -5, dan -100. Bilangan negatif berada di sebelah kiri nol pada garis bilangan.', 6),
  ('mat-2', 2, 'Bilangan Bulat dalam Kehidupan', 'Suhu, utang, dan kedalaman di bawah permukaan laut adalah contoh penggunaan bilangan negatif.', '', 'Suhu kamar 24 derajat Celsius dan suhu freezer -18 derajat Celsius. Berapa selisihnya?', '24 - (-18) = 24 + 18 = 42 derajat Celsius.', 6),
  ('mat-2', 3, 'Menggambar Garis Bilangan', 'Garis bilangan memiliki titik asal 0, bilangan positif di kanan, dan bilangan negatif di kiri.', '', 'Letakkan -3 dan 2 pada garis bilangan, lalu bandingkan.', '-3 berada tiga satuan di kiri 0, sedangkan 2 dua satuan di kanan 0. Karena -3 di kiri 2, maka -3 < 2.', 6),
  ('mat-2', 4, 'Penjumlahan & Pengurangan Bilangan Bulat', 'Penjumlahan bilangan berlawanan tanda diselesaikan dengan selisih nilai mutlak dan mengambil tanda bilangan yang lebih besar.', 'a + (-b) = a - b', 'Hitung 7 + (-10).', '|7| = 7 dan |-10| = 10. Selisih 10 - 7 = 3 dengan tanda negatif, maka hasil -3.', 7),
  ('mat-2', 5, 'Perkalian & Pembagian Bilangan Bulat', 'Bilangan dengan tanda sama menghasilkan hasil positif; tanda berbeda menghasilkan hasil negatif.', '(-a) × (-b) = ab;  (-a) × b = -ab', 'Hitung (-6) × 4 dan (-6) × (-4).', '(-6) × 4 = -24 (tanda berbeda). (-6) × (-4) = 24 (tanda sama).', 6),
  ('mat-2', 6, 'Nilai Mutlak Bilangan Bulat', 'Nilai mutlak menyatakan jarak bilangan dari nol, sehingga selalu positif atau nol.', '|a| = a untuk a ≥ 0; |a| = -a untuk a < 0', 'Hitung |-9| + |3|.', '|-9| = 9 dan |3| = 3, maka 9 + 3 = 12.', 6),
  ('mat-3', 1, 'Variabel & Konstanta', 'Variabel adalah simbol pengganti nilai yang belum diketahui, sedangkan konstanta memiliki nilai tetap.', '', 'Pada bentuk 3x + 5, sebutkan variabel, koefisien, dan konstanta.', 'Variabelnya x, koefisiennya 3, dan konstantanya 5.', 6),
  ('mat-3', 2, 'Suku dalam Bentuk Aljabar', 'Bentuk aljabar terdiri dari suku-suku yang dipisahkan oleh tanda tambah atau kurang.', '', 'Tentukan banyaknya suku pada 2x² - 5x + 7.', 'Bentuk tersebut memiliki tiga suku, yaitu 2x², -5x, dan 7.', 6),
  ('mat-3', 3, 'Penjumlahan & Pengurangan Bentuk Aljabar', 'Hanya suku-suku sejenis (sama variabel dan pangkatnya) yang dapat digabungkan.', 'ax + bx = (a + b)x', 'Sederhanakan 3x + 5 - 2x + 7.', 'Suku sejenis: 3x - 2x = x. Konstanta: 5 + 7 = 12. Maka hasilnya x + 12.', 6),
  ('mat-3', 4, 'Perkalian Bentuk Aljabar', 'Perkalian suku dengan bentuk aljabar menggunakan sifat distributif.', 'a(b + c) = ab + ac', 'Tentukan hasil dari 4(x + 3).', '4(x + 3) = 4·x + 4·3 = 4x + 12.', 6),
  ('mat-3', 5, 'Soal Cerita Bentuk Aljabar', 'Soal cerita diterjemahkan menjadi bentuk aljabar dengan mendefinisikan variabel terlebih dahulu.', '', 'Umur Rian 3 tahun lebih tua dari umur Sinta. Jika umur Sinta dinyatakan sebagai s, tuliskan umur Rian.', 'Umur Rian = s + 3.', 6),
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
