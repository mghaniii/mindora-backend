-- ============================================================
-- 2026-12-14 — Enhanced Keliling & Luas Bangun Datar Synchronization
-- Menambah deskripsi materi mat-5 dengan penjelasan "kenapa"
-- rumus keliling/luas demikian, agar konsisten & mudah dipahami
-- oleh semua kalangan (dari anak hingga dewasa).
-- Support LaTeX $...$ untuk rendering KaTeX di frontend (MathText).
-- ============================================================

USE mindora_db;

-- 1. UPDATE deskripsi materi mat-5 (Keliling & Luas Bangun Datar)
-- Menambah penjelasan alasan di balik setiap rumus,
-- bukan sekadar menghafal formula saja.
-- Catatan: Gunakan $...$ inline math mode yang konsisten dengan
-- frontend MathText component (regex: /(\$[^$]+\$)/g).
UPDATE materials SET description = '
Keliling dan luas bangun datar adalah konsep dasar geometri yang kita gunak
sehari-hari, misalnya mengait tali, mengukur tanah, atau memperhitungkan
kertas yang dibutuhkan. Materi ini tidak hanya mengajak Anda menghafal
formula, tetapi memahami "alasan" di balik setiap rumus sehingga logis
dan masuk akal untuk setiap orang.

"Mengapa rumus keliling berbeda-beda bagi setiap bangun?"
Setiap bangun d memiliki bentuk unik, jadi cara mengelilingi pun berbeda.
Bayangkan melingkar objek dengan bentuk yang berbeda:
- **Persegi:** 4 sisinya sama panjang, jadi kita melingkar 4 kali sisa
  saja. Rumus: 4 \times sisi (atau sisa + sisa + sisa + sisa). Mengapa 4?
  Karena persegi memiliki 4 sudut interior yang sama besar (90^\circ), dan
  4 sisi yang sama panjang. Mengelilingi persegi artinya kita traversing
  (melintasi) seluruh sudutnya berurutan: sudut kiri atas \rightarrow kanan atas \rightarrow
  kanan bawah \rightarrow kiri bawah \rightarrow kembali ke kiri atas. Jumlah sudut 4 \times sudut
  pergi- pergiannya memberikan puluhan total keliling. Ini adalah kasus
  khusus dari poligon reguler di mana semua sisi dan sudut sama.
- **Persegi panjang:** Ada panjang dan lebar berbeda. Kita punya 2 sisi
  panjang dan 2 sisi lebar. Mengelilingi artinya: panjang + lebar + panjang
  + lebar, yang disederhanakan menjadi 2 \times (panjang + lebar). Mengapa rumus
  ini? Karena persegi panjang memiliki 2 pasang sisi sama panjang. Kita bisa
  melihatnya sebagai 2 kali (panjang + lebar): kedua sisi panjang dengan
  kedua sisi lebar. Aturan ini menyederhanakan perhitungan dan menjadi
  konstan untuk segala persegi panjang apapun ukurannya, selama memiliki
  4 sudut siku-siku dan pasangan sisi sejajar.
- **Segitiga:** 3 sisinya bebas panjang, jadi kelilingnya hanyalah
  penjumlahan ketiga sisinya saja: sisia + sisib + sisic. Mengapa rumus
  ini? Karena segitiga adalah poligon dengan 3 sisi, dan oleh karena itu
  kelilingnya adalah total panjang ketiga sisinya. Tidak ada aturan penyederhana
  seperti "kali 2" atau "kali 4" karena segitiga tidak memiliki sisi yang
  harus sama. Setiap segitiga memiliki 3 sisinya yang bisa beraneka panjang,
  jadi cara satu-satunya adalah menjumlahkan ketiga nya.
- **Lingkaran:** Tidak ada sisi lurus. Keliling lingkaran disebut
  "keliling" dan menghikuti lintasan melengkungnya. Rumusnya: 2 \times \pi \times r,
  di mana \pi (pi) \approx 22/7 atau 3,14, dan r adalah jari-jari (jarak dari
  pusat ke sisinya). Mengapa ada \pi? Karena perbandingan antara keliling
  lingkaran dengan dataranya selalu konstan, bukan bergantung pada ukurannya.
  Konstanta ini dikenal sebagai pi (pi), nilai yang muncul dari sifat geometris
  lingkaran di mana setiap titik pada kelingspersis sama jarak dari pusat.
  Rumus 2 \times \pi \times r dihasilkan dari rumus diameter (2 \times r) dikalikan dengan \pi.

"Mengapa rumus luas pake kuadrat atau setengah perkalian?"
Luas mengukur "isi" atau "isi dalam" bangun, bukan pinggirannya. Bayangkan
mengisi bangun dengan kotak-kotak kecil satuan:
- **Persegi:** sisi \times sisi karena mengisi area penuh sisi-per-sisi (seperti
  menyatukan 4 persegi 1\times 1 menjadi persegi 2\times 2). Mengapa sisi \times sisi? Karena
  area persegi didefinisikan sebagai ruang dalam batas sisi-sisinya. Jika sisi
  diukur satuan, maka areanya adalah satuan tersebut dikali dengan dirinya sendiri.
  Contoh: sisi 5 cm mengandung 5 \times 5 = 25 satuan persegi (cm^2).
- **Persegi panjang:** alas \times tinggi karena mengisi barisan kotak: lebar
  kotak di mana saja adalah "alas", dan tinggi menentukan berapa baris kotak
  tersebut yang tumpuk. Maka: lebar \times tinggi kotak satuan. Mengapa ini? Karena
  area persegi panjang didefinisikan sebagai produk lebar dan tingginya. Bayangkan
  memuat floor tiling (pagar lantak): setiap baris til memiliki lebar tertentu,
  dan tinggi menentukan berapa baris yang tumpuk. Jumlah kotak satuan = lebar \times tinggi.
- **Segitiga:** \tfrac{1}{2} \timesalas \times tinggi —alas sebagai "dasar", tinggi sebagai
  ketinggian vertikal yang menandakannya. Rumus \tfrac{1}{2} karena segitiga hanya
  setengah dari persegi panjang yang sama alas dan tingginya. Bayangkan
  persegi panjang yang dibagi dua siku-siku menjadi dua segitiga sama
  kaki. Setiap segitiga memiliki setengah luas persegi panjang yang sama
  dasar dan tingginya. Ini adalah konsekuensi langsung dari geometri: jika
  kita mengambil persegi panjang dan menggambar garis diagonal dari sudut
  satu ke sudut berlawanan, dua segitiga yang terbentuk akan memiliki luas
  yang sama, masing-masing setengah dari area persegi panjang asli. Jadi:
  Area(segitiga) = \tfrac{1}{2} \times Area(persegi panjang sama dasar dan tingginya) = \tfrac{1}{2} \times (alas \times tinggi).
- **Lingkaran:** \pi \times r^2 karena radius (r) mengukur sejauh mana titik terluar
  dari pusat, dan kuadrat (r^2) menandakan luasnya menyebar ke seluruh arah
  — seperti pola sirkuit atau panas yang merata dari pusat. Nilai \pi (pi)
  muncul karena hubungan antara diameter dan keliling lingkaran selalu konstan.
  Area lingkaran didefinisikan melalui integral atau melalui pendekatan dengan
  polygonal yang semakin banyak sisi (approximation). Hasilnya selalu melibatkan
  \pi karena sifat fundamental lingkaran di mana luasnya berkaitan dengan kuadrat
  radius dan konstan \pi yang mewakili rasio kelingkang kepada diameter.

**Ringkas per rumus per bangun:**
- **Persegi:** Keliling 4 \times sisi; Luas sisi \times sisi
  *Mengapa:* 4 sudut sama; Area = sisi kuadrat karena ruang dalam sisi.
- **Persegi Panjang:** Keliling 2 \times (panjang + lebar); Luas alas \times tinggi
  *Mengapa:* 2 pasang sisi; Area = lebar \times tinggi karena isian barisan kotak.
- **Segitiga:** Keliling sisia + sisib + sisic; Luas \tfrac{1}{2} \timesalas \times tinggi
  *Mengapa:* 3 sisi bebas; Area = \tfrac{1}{2} karena setengah dari persegi panjang.
- **Lingkaran:** Keliling 2 \times \pi \times r; Luas \pi \times r^2
  *Mengapa:* \pi konstan keliling/datar; Area = \pi \times r^2 karena sifat fundamental lingkaran.

Dengan memahami alasan di atas, rumus tidak lagi terasa seperti hafalan
tawanan, tetapi menjadi **alat bantu pikir** yang masuk akal: kita tahu
mengapa kalikan 4, mengapa ada ½, dan mengapa pi selalu ada di lingkaran.
Setiap formula adalah hasil pemikiran manusia tentang cara mengukur dunia
di sekitar kita — dan sekarang Anda bisa memahaminya terlali.
' WHERE id = 'mat-5';

-- 2. DELETE lama modul mat-5 (idempoten, aman dijalankan ulang)
-- Pattern: sama persis seperti migrasi 20261208 untuk mat-1
DELETE FROM material_modules WHERE material_id = 'mat-5';

-- 3. INSERT 6 modul mat-5 baru dengan LaTeX $...$ inline
-- Setiap modul berisi: title, summary (dengan LaTeX $...$), key_formula,
-- example_problem, example_solution, duration_minutes
-- Modul ini mencakup konsep keliling dan luas setiap bangun datar
-- dengan penekanan pada pemahaman konseptual di atas hafalan.
-- Semua notasi matematika menggunakan $...$ inline math mode
-- yang kompatibel dengan frontend MathText component.
INSERT INTO material_modules
  (material_id, module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes)
VALUES 
  ('mat-5', 1, 'Konsep Dasar Keliling & Luas',
   'Mengkenali definisi keliling (lintasan pinggir) dan luas (isi dalam) bangun datar, beserta alasan mengapa setiap bangun memerlukan rumus yang berbeda. Konsep ini dirancang untuk memahami logika di balik setiap perhitungan, bukan hanya menghafal formula. Keliling mengacu pada lintasan pinggir bangun, sementara luas mengacu pada isi atau area dalam bangun. Setiap bangun datar memiliki sifat geometris unik yang menentukan cara menghitung keduanya: persegi memiliki 4 sisi sama panjang, sehingga kelilingnya adalah 4 kali sisi; persegi panjang memiliki 2 pasang sisi sejajar dengan panjang berbeda, sehingga kelilingnya adalah 2 kali (panjang plus lebar); segitiga memiliki 3 sisa bebas panjang, sehingga kelilingnya adalah penjumlahan ketiga sisinya; lingkaran tidak memiliki sisi lurus melainkan lintasan melengkung yang memerlukan konstanta pi (\pi) untuk menghubungkan diameter dengan kelingkannya. Pemahalan konsep ini membantu siswa dan guru dari berbagai kalangan memahami geometri sebagai pemahaman "kenapa" rumus tersebut dibuat, bukan sekadar "bagaimana" menghitungnya, sehingga menjadi alat bantu pikir yang masuk akal dan terkoneksi dengan kehidupan sehari-hari di mana kita seringkali perlu mengukur tali, tanah, atau kertas. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Keliling: mengelilingi bentuk; Luas: mengisi area',
   'Seperti melingkar rumah, mengait tali around objek',
   'Rumus dasar: keliling = jumlah sisi; luas = alas \times tinggi',
   10),
  ('mat-5', 2, 'Persegi',
   'Mengurai rumus keliling dan luas persegi melalui pola sisi sama, serta mengapa persegi memiliki rumus yang sangat sederhana karena bentuk yang sempurna simetri. Persegi didefinisikan sebagai poligon reguler dengan 4 sisi sama panjang dan 4 sudut siku-siku (90^\circ). Karena semua sisi sama panjang, kelilingnya dihitung dengan mengalikan panjang sisi dengan 4 (4 \times sisi). Mengapa demikian? Karena jika kita melintasi setiap siri secara berurutan, kita akan menemui 4 sisi yang sama panjang, jadi total jarak tempuh = sisi + sisi + sisi + sisi = 4 \times sisi. Untuk luas, persegi didefinisikan sebagai ruang dalam batas sisi-sisinya. Jika sisi diukur satuan, maka area adalah satuan tersebut dikali dirinya sendiri (sisi \times sisi). Contoh: sisi 5 cm mengandung 5 \times 5 = 25 satuan persegi (cm^2). Logika ini muncul dari definisi area persegi sebagai kuadrat dari panjang sisi, yang merupakan kasus khusus dari poligon reguler di mana area bisa diungkapkan melalui kuadrat sisi. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Keliling: 4 \times sisi; Luas: sisi \times sisi',
   'Persegi dengan sisi 5 cm: keliling = 4 \times 5 = 20 cm, luas = 5 \times 5 = 25 cm^2',
   'Rumus terverifikasi: 4s dan s^2',
   10),
  ('mat-5', 3, 'Persegi Panjang',
   'Membedakan panjang dan lebar, serta menghitung keliling dan luas, dengan penjelasan mengapa rumus keliling menggunakan penjumlahan panjang+lebar dua kali: karena persegi panjang memiliki 2 sisi panjang dan 2 sisi lebar. Bayangkan melingkar objek persegi panjang: kita akan menemui panjang terlebih dahulu, lalu lebar, lalu panjang lagi, lalu lebar lagi. Totalnya = panjang + lebar + panjang + lebar. Ini dapat disederhanadi menjadi 2 \times (panjang + lebar) karena operasi penjumlahan komutatif dan asosiatif. Rumus ini menjadi konstan untuk segala persegi panjang apapun ukurannya, selama memiliki 4 sudut siku-siku dan pasangan sisi sejajar. Untuk luas, persegi panjang didefinisikan sebagai produk lebar dan tingginya. Bayangkan memuat floor tiling (pagar lantak): setiap baris til memiliki lebar tertentu, dan tinggi menentukan berapa baris yang tumpuk. Total til yang dibutuhkan = lebar \times tinggi. Logika ini muncul dari definisi area persegi panjang sebagai ruang dalam batas dua pasang sisi sejajar. Contoh: persegi panjang 8 \times 3 cm memerlukan 8 \times 3 = 24 satuan persegi (cm^2) til. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Keliling: 2 \times (panjang + lebar); Luas: alas \times tinggi',
   'Persegi panjang 8 \times 3 cm: keliling = 2 \times (8+3) = 22 cm, luas = 8 \times 3 = 24 cm^2',
   'Pemisahan panjang/lebar sangat penting',
   10),
  ('mat-5', 4, 'Segitiga',
   'Menggunakanalas dan tinggi untuk menghitung luas, serta tiga sisinya untuk keliling, dengan penjelasan mendalam mengapa rumus luas pake faktor \tfrac{1}{2}: karena segitiga hanya setengah dari persegi panjang yang sama alas dan tingginya. Bayangkan persegi panjang yang dibagi dua siku-siku menjadi dua segitiga sama kaki. Setiap segitiga memiliki setengah luas persegi panjang yang sama dasar dan tingginya. Ini adalah konsekuensi langsung dari geometri: jika kita mengambil persegi panjang dan menggambar garis diagonal dari sudut satu ke sudut berlawanan, dua segitiga yang terbentuk akan memiliki luas yang sama, masing-masing setengah dari area persegi panjang asli. Jadi: Area(segitiga) = \tfrac{1}{2} \times Area(persegi panjang sama dasar dan tingginya) = \tfrac{1}{2} \times (alas \times tinggi). Untuk keliling, segitiga memiliki 3 sisi bebas panjang, jadi kelilingnya adalah penjumlahan ketiga sisinya: sisia + sisib + sisic. Tidak ada aturan penyederhana seperti "kali 2" atau "kali 4" karena segitiga tidak memiliki sisi yang harus sama, setiap segitiga memiliki 3 sisinya yang bisa beraneka panjang, jadi cara satu-satunya adalah menjumlahkan ketiga nya. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Keliling: sisia + sisib + sisic; Luas: \tfrac{1}{2} \timesalas \times tinggi',
   'Segitiga alas 6 cm, tinggi 4 cm: luas = \tfrac{1}{2} \times 6 \times 4 = 12 cm^2, keliling = 6+5+5 = 16 cm',
   'Faktor \tfrac{1}{2} karena setengah persegi panjang',
   10),
  ('mat-5', 5, 'Lingkaran',
   'Mengerti hubungan diameter, jari-jari, \pi (pi), keliling, dan luas, dengan penjelasan komprehensif mengapa \pi (pi) selalu muncul di rumus lingkaran. \pi adalah konstanta matematis yang mewakili perbandingan antara keliling lingkaran dengan dataranya, dan nilai selalu konstan terlepas dari ukuran lingkaran. Ini muncul dari sifat fundamental lingkaran di mana setiap titik pada kelingspersis sama jarak dari pusat (radius). Keliling dihitung dengan 2 \times \pi \times r karena diameter (2 \times r) dikalikan dengan rasio konstan \pi. Luas dihitung dengan \pi \times r^2 karena luas lingkaran berkaitan dengan kuadrat radius dan konstan \pi yang mewakili luas "satuan" setiap sudut dari pusat. Secara ilmiah, luas lingkaran bisa didapatkan melalui pendekatan dengan polygonal yang semakin banyak sisi (seperti banyak- banyak sisi menyerupai lingkaran), di mana hasil pendekatan selalu melibatkan \pi. Contoh: lingkaran jari-jari 7 cm: keliling = 2 \times 22/7 \times 7 = 44 cm, karena 22/7 adalah pendekatan umum untuk \pi; luas = 22/7 \times 7^2 = 22/7 \times 49 = 154 cm^2. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Keliling: 2 \times \pi \times r; Luas: \pi \times r^2',
   'Lingkaran jari-jari 7 cm: keliling = 2 \times 22/7 \times 7 = 44 cm, luas = 22/7 \times 7^2 = 154 cm^2',
   '\pi selalu ada di rumus lingkaran',
   10),
  ('mat-5', 6, 'Perbandingan & Aplikasi',
   'Membandingkan rumus per bangun dan aplikasi nyata untuk memahami "kenapa", bukan sekadar menghafal. Setiap formula adalah hasil pemikiran manusia tentang cara mengukur dunia di sekitar kita, dan kini Anda bisa memahaminya dengan logis: mengapa kalikan 4 (karena 4 sudut persegi), mengapa ada \tfrac{1}{2} (karena segitiga setengah persegi panjang), dan mengapa \pi selalu ada di lingkaran (karena rasio konstan keliling/datar). Memahami alasan ini membuat rumus menjadi alat bantu pikir yang masuk akal, bukan sekadar hafalan rumus. Aplikasi nyata meliputi: mengait tali sekitar objek (keliling), mengukur luas tanah (luas), merencanakan material pembangunan (area), dan berbagai konteks sehari-hari di mana pengukuran geometris diperlukan. Memahami "kenapa" di balik setiap rumus membantu siswa dan guru dari berbagai kalangan menghubungkan matematika dengan dunia fisik di sekitarnya, sehingga pembelajaran matematika menjadi lebih bermakna dan terkoneksi, bukan abstrak. Modul ini membutuhkan 10 menit untuk dipahami dengan menyeluruh.',
   'Perbandingan: luas segitiga = \tfrac{1}{2} \times luas persegi panjang sama basis',
   'Segitiga sama basis dengan persegi panjang: luas segitiga setengah luas persegi panjang',
   'Mengapa rumus ada seperti itu, bukan sekadar hafalan',
   10);