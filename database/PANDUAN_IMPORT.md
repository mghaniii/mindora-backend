# Panduan Import Database (untuk Developer)

Panduan singkat agar database lokal siap dipakai. Cukup **dijalankan sekali** setelah clone repo atau setelah ada migrasi baru.

## Prasyarat

- MySQL berjalan (XAMPP Control Panel → **Start MySQL**)
- Database `mindora_db` sudah dibuat. Kalau belum:
  ```sql
  CREATE DATABASE mindora_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
  ```

## Langkah-langkah

### 1. Buka phpMyAdmin

Buka `http://localhost/phpmyadmin`, lalu klik database **`mindora_db`** di sidebar kiri.

### 2. Import schema utama (sekali saja, saat pertama kali setup)

1. Klik tab **Import** (atas)
2. **Choose File** → pilih `backend/database/schema.sql`
3. klik **Go**

### 3. Import migrasi struktur

Ulangi langkah yang sama untuk file migrasi **struktur** di dalam folder `backend/database/migrations/`, secara berurutan (yang terlama dulu):

1. `20261125_activity_hardening.sql`
2. `20261125_activity_integration.sql`
3. `20261129_adaptive_daily_quiz.sql`
4. `20261129_profile_auth_hardening.sql`
5. `20261204_google_oauth_identities.sql`
6. `20261205_password_reset_tokens.sql`
7. `20261206_auth_profile_integration.sql`
8. `20261208_material_modules.sql`
9. `20261216_cara_berpikir_matematika.sql` — **materi pengantar baru** (struktur + isi). Untuk instalasi baru, jalankan file ini **setelah** import `seed.sql`/`seed_material_modules.sql`, karena seed memakai `DELETE FROM materials` yang akan menghapus materi baru ini.
10. `20261217_membiasakan_simbol_matematika.sql` — materi pengantar kedua (`mat-7`) dengan 8 sub-bab; urutan import sama dengan butir 9.


> Migrasi konten `20261209_mat1_pecahan_campuran_diperluas.sql`, `20261210_mat2_bahan_bacaan_premis.sql`, dan `20261211_latihan_pecahan_bilangan_bulat.sql` **tidak perlu** diimpor pada instalasi baru karena isinya sudah termasuk di `seed_production.sql`. Untuk database yang sudah berjalan, jalankan ketiganya seperti pada bagian **Memperbarui Database yang Sudah Ada** di bawah.
>
> Migrasi tabel memakai `CREATE TABLE IF NOT EXISTS`, sedangkan migrasi konten memakai `DELETE` + `INSERT` ulang, jadi semuanya aman dijalankan ulang.

### 4. Import data seed

Terakhir, import file-file seed:

1. `backend/database/seed.sql` — data demo utama ( users, materi, latihan, soal)
2. `backend/database/seed_latihan.sql`
3. `backend/database/seed_material_modules.sql` — **34 sub-bab materi** (judul, ringkasan, rumus, contoh + pembahasan) untuk fitur halaman detail materi

### 5. Verifikasi

Jalankan query berikut di tab **SQL** phpMyAdmin:

```sql
USE mindora_db;

-- Cek tabel sub-bab materi ada dan terisi
SELECT material_id, COUNT(*) AS jumlah_sub_bab
FROM material_modules
GROUP BY material_id
ORDER BY material_id;
```

Hasil yang diharapkan:

```
material_id | jumlah_sub_bab
----------------------------
mat-0       | 7
mat-7       | 8
mat-1       | 5
mat-2       | 6
mat-3       | 5
mat-4       | 6
mat-5       | 7
mat-6       | 5
```

Kalau muncul **total 49 baris** (8 materi), import berhasil dan fitur halaman detail materi siap dipakai.

## Memperbarui Database yang Sudah Ada

Untuk database yang sudah berisi data pengguna, **jangan** impor ulang `seed*.sql`. Cukup jalankan migrasi konten yang baru. Migrasi ini hanya mengganti isi sub-bab terkait dan tidak mengubah jumlah sub-bab maupun progres pengguna:

```bash
mysql -u root -p mindora_db < database/migrations/20261209_mat1_pecahan_campuran_diperluas.sql
mysql -u root -p mindora_db < database/migrations/20261210_mat2_bahan_bacaan_premis.sql
mysql -u root -p mindora_db < database/migrations/20261211_latihan_pecahan_bilangan_bulat.sql
mysql -u root -p mindora_db < database/migrations/20261216_cara_berpikir_matematika.sql
mysql -u root -p mindora_db < database/migrations/20261217_membiasakan_simbol_matematika.sql
```

Semuanya idempoten, jadi aman dijalankan lebih dari sekali.

## Cara Alternatif: via CLI

Kalau lebih suka terminal daripada phpMyAdmin:

```bash
cd backend/database

mysql -u root -p mindora_db < schema.sql
# migrasi struktur saja (migrasi konten sudah tercakup seed_production)
for f in migrations/2026112*.sql migrations/2026120[4-8]*.sql; do mysql -u root -p mindora_db < "$f"; done
mysql -u root -p mindora_db < seed_production.sql
mysql -u root -p mindora_db < seed_latihan.sql
```

## Khusus VPS / Production

Untuk server production, **jangan** impor `seed.sql` atau `dashboard-test-fixture.sql` (keduanya berisi akun demo + data progres demo). Pakai sebagai gantinya:

1. `schema.sql`
2. Migrasi **struktur** di `migrations/` (urut, sampai `20261208_material_modules.sql`)
3. `seed_production.sql` — **versi konten-saja**: levels, materials, exercises, quiz_questions, diagnostic_questions, dan 34 sub-bab (`material_modules`) termasuk konten terbaru mat-1 & mat-2. **Tidak ada akun demo**, tanpa FK ke `users`, jadi aman di database bersih. User asli mendaftar sendiri lewat aplikasi.
4. `20261216_cara_berpikir_matematika.sql` — menambah materi pengantar `mat-0` + 7 sub-bab (belum termasuk di `seed_production.sql`)
5. `20261217_membiasakan_simbol_matematika.sql` — menambah materi pengantar `mat-7` + 8 sub-bab (belum termasuk di `seed_production.sql`)
6. (Opsional) `seed_latihan.sql`

```bash
mysql -u root -p -e "CREATE DATABASE mindora_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p mindora_db < schema.sql
for f in migrations/2026112*.sql migrations/2026120[4-8]*.sql; do mysql -u root -p mindora_db < "$f"; done
mysql -u root -p mindora_db < seed_production.sql
mysql -u root -p mindora_db < migrations/20261216_cara_berpikir_matematika.sql
mysql -u root -p mindora_db < migrations/20261217_membiasakan_simbol_matematika.sql
mysql -u root -p mindora_db < seed_latihan.sql
```

> Untuk database production yang **sudah berjalan**, jangan jalankan blok di atas. Cukup backup lalu jalankan migrasi konten baru (`20261209`, `20261210`, `20261216`, dan `20261217`) seperti pada bagian **Memperbarui Database yang Sudah Ada**.

Verifikasi: harus muncul 8 materi + 49 sub-bab + 56 soal (46 latihan + 10 kuis harian) + 10 soal diagnostik, dengan **0 user**.

## Troubleshooting

| Masalah | Solusi |
|---------|--------|
| `Unknown database 'mindora_db'` | Buat dulu databasenya (lihat bagian Prasyarat) |
| `Cannot add or update a child row` saat import seed | Pastikan `schema.sql` dan migrasi **struktur** sudah di-import sebelum seed |
| `Table 'materials' already exists` | Aman — `schema.sql` dan migrasi memakai `IF NOT EXISTS`. Lem saja error ini |
| Halaman detail materi tampil kosong | `seed_material_modules.sql` (lokal) atau `seed_production.sql` (VPS) belum di-import. Ulangi langkah 4 |

## Catatan

- File `seed*.sql` memakai `DELETE` + `INSERT`, jadi **aman dijalankan ulang** — data seed di-reset ke kondisi awal, tapi akun yang sudah terdaftar (tabel `users`) **tidak ikut dihapus**.
- Migrasi baru di masa depan akan menambah file di `migrations/` dengan format nama `YYYYMMDD_nama.sql`. Import file baru tersebut saja, tidak perlu ulang dari awal.
