-- Menambahkan notasi LaTeX ($...$) pada soal pecahan lat-5 & lat-6 agar
-- dirender tegak oleh KaTeX di frontend (RichText + MathSpan/MathText).
-- lat-7 & lat-8 sengaja TIDAK diubah: isinya bilangan bulat yang sudah
-- tampil benar sebagai teks biasa.
--
-- Aturan authoring: penanda sorotan {ungu} / ~oranye~ TIDAK boleh membungkus
-- matematika, karena kurawal LaTeX (mis. \tfrac{1}{4}) mengacaukan parser
-- marker. Kalimat soal dipindah ke $...$ tanpa pembungkus {}.
--
-- Escaping:
-- - kolom teks biasa: backslash LaTeX digandakan 2x (\\tfrac tersimpan \tfrac)
-- - kolom options (JSON): digandakan 4x (\\\\tfrac -> \\tparse \tfrac)
-- Idempoten: UPDATE + ALTER MODIFY, aman dijalankan ulang.
-- Run with the target database already selected.

USE mindora_db;

-- Rumus lat-6 sepanjang 131 karakter, sedangkan kolom lama varchar(120)
-- memotongnya di tengah LaTeX (MySQL non-strict). ALTER MODIFY ke 255
-- bersifat instant (metadata only); schema.sql sudah ikut diperbarui.
ALTER TABLE exercises MODIFY formula_expression VARCHAR(255) NULL;

UPDATE exercises SET formula_expression = '$a\\,\\tfrac{b}{c} = \\tfrac{a\\cdot c + b}{c}$' WHERE id = 'lat-5';
UPDATE exercises SET formula_expression = '$\\tfrac{a}{b} \\times \\tfrac{c}{d} = \\tfrac{a\\cdot c}{b\\cdot d}$; $\\tfrac{a}{b} \\div \\tfrac{c}{d} = \\tfrac{a}{b} \\times \\tfrac{d}{c}$' WHERE id = 'lat-6';

UPDATE quiz_questions SET
  text = 'Bentuk pecahan biasa dari $2\\,\\tfrac{3}{4}$ adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{9}{4}$"},{"id":"B","label":"$\\\\tfrac{11}{4}$"},{"id":"C","label":"$\\\\tfrac{8}{4}$"},{"id":"D","label":"$\\\\tfrac{5}{4}$"}]'
WHERE id = 'l5-1';

UPDATE quiz_questions SET
  text = 'Bentuk pecahan campuran dari $\\tfrac{17}{5}$ adalah…',
  options = '[{"id":"A","label":"$3\\\\,\\\\tfrac{1}{5}$"},{"id":"B","label":"$2\\\\,\\\\tfrac{2}{5}$"},{"id":"C","label":"$3\\\\,\\\\tfrac{2}{5}$"},{"id":"D","label":"$2\\\\,\\\\tfrac{3}{5}$"}]'
WHERE id = 'l5-2';

UPDATE quiz_questions SET
  text = 'Hasil dari $\\tfrac{1}{4} + \\tfrac{2}{3}$ adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{3}{7}$"},{"id":"B","label":"$\\\\tfrac{8}{12}$"},{"id":"C","label":"$\\\\tfrac{11}{12}$"},{"id":"D","label":"$\\\\tfrac{3}{12}$"}]'
WHERE id = 'l5-4';

UPDATE quiz_questions SET
  text = 'Perbandingan yang benar antara $\\tfrac{3}{4}$ dan $\\tfrac{5}{6}$ adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{3}{4} > \\\\tfrac{5}{6}$"},{"id":"B","label":"$\\\\tfrac{3}{4} < \\\\tfrac{5}{6}$"},{"id":"C","label":"$\\\\tfrac{3}{4} = \\\\tfrac{5}{6}$"},{"id":"D","label":"Tidak dapat dibandingkan"}]'
WHERE id = 'l5-5';

UPDATE quiz_questions SET
  text = 'Urutan dari terkecil ke terbesar untuk $2\\,\\tfrac{1}{2}$, $\\tfrac{7}{3}$, dan $2\\,\\tfrac{2}{5}$ adalah…',
  options = '[{"id":"A","label":"$2\\\\,\\\\tfrac{1}{2}$, $2\\\\,\\\\tfrac{2}{5}$, $\\\\tfrac{7}{3}$"},{"id":"B","label":"$\\\\tfrac{7}{3}$, $2\\\\,\\\\tfrac{1}{2}$, $2\\\\,\\\\tfrac{2}{5}$"},{"id":"C","label":"$\\\\tfrac{7}{3}$, $2\\\\,\\\\tfrac{2}{5}$, $2\\\\,\\\\tfrac{1}{2}$"},{"id":"D","label":"$2\\\\,\\\\tfrac{2}{5}$, $\\\\tfrac{7}{3}$, $2\\\\,\\\\tfrac{1}{2}$"}]'
WHERE id = 'l5-6';

UPDATE quiz_questions SET
  text = 'Hasil dari $1\\,\\tfrac{1}{2} + 2\\,\\tfrac{1}{2}$ adalah…',
  options = '[{"id":"A","label":"$3\\\\,\\\\tfrac{1}{2}$"},{"id":"B","label":"4"},{"id":"C","label":"$4\\\\,\\\\tfrac{1}{2}$"},{"id":"D","label":"3"}]'
WHERE id = 'l6-1';

UPDATE quiz_questions SET
  text = 'Hasil dari $\\tfrac{3}{4} \\times \\tfrac{2}{5}$ adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{5}{9}$"},{"id":"B","label":"$\\\\tfrac{6}{9}$"},{"id":"C","label":"$\\\\tfrac{3}{10}$"},{"id":"D","label":"$\\\\tfrac{5}{20}$"}]'
WHERE id = 'l6-2';

UPDATE quiz_questions SET
  text = 'Hasil dari $2\\,\\tfrac{1}{3} + 1\\,\\tfrac{1}{6}$ adalah…',
  options = '[{"id":"A","label":"$3\\\\,\\\\tfrac{1}{6}$"},{"id":"B","label":"$3\\\\,\\\\tfrac{1}{3}$"},{"id":"C","label":"$3\\\\,\\\\tfrac{1}{2}$"},{"id":"D","label":"4"}]'
WHERE id = 'l6-3';

UPDATE quiz_questions SET
  text = 'Hasil dari $3\\,\\tfrac{1}{2} - 1\\,\\tfrac{3}{4}$ adalah…',
  options = '[{"id":"A","label":"$1\\\\,\\\\tfrac{1}{4}$"},{"id":"B","label":"$1\\\\,\\\\tfrac{1}{2}$"},{"id":"C","label":"$1\\\\,\\\\tfrac{3}{4}$"},{"id":"D","label":"$2\\\\,\\\\tfrac{1}{4}$"}]'
WHERE id = 'l6-4';

UPDATE quiz_questions SET
  text = 'Hasil dari $\\tfrac{2}{3} \\div \\tfrac{4}{9}$ adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{8}{27}$"},{"id":"B","label":"$1\\\\,\\\\tfrac{1}{2}$"},{"id":"C","label":"$\\\\tfrac{2}{3}$"},{"id":"D","label":"3"}]'
WHERE id = 'l6-5';

UPDATE quiz_questions SET
  text = 'Ibu memiliki $\\tfrac{3}{4}$ kg gula lalu memakai $\\tfrac{1}{3}$ kg. Sisa gula ibu adalah…',
  options = '[{"id":"A","label":"$\\\\tfrac{1}{12}$ kg"},{"id":"B","label":"$\\\\tfrac{1}{3}$ kg"},{"id":"C","label":"$\\\\tfrac{5}{12}$ kg"},{"id":"D","label":"$\\\\tfrac{1}{2}$ kg"}]'
WHERE id = 'l6-6';
