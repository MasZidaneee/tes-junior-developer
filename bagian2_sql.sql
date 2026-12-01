-- BAGIAN 2: SQL SEDERHANA

-- Soal 1: Menampilkan nama siswa, nama sekolah, dan nilai ujian (nilai >= 65, diurutkan dari tertinggi)
SELECT s.nama AS nama_siswa, sc.nama_sekolah, s.nilai_ujian
FROM siswa s
JOIN sekolah sc ON s.sekolah_id = sc.id
WHERE s.nilai_ujian >= 65
ORDER BY s.nilai_ujian DESC;

-- Soal 2: Menampilkan jumlah siswa per sekolah (nama sekolah + jumlahnya), urut dari yang terbanyak
SELECT sc.nama_sekolah, COUNT(s.id) AS jumlah_siswa
FROM sekolah sc
JOIN siswa s ON sc.id = s.sekolah_id
ORDER BY jumlah_siswa DESC;

-- Soal 3: Menampilkan rata-rata nilai ujian per kecamatan
SELECT sekolah.kecamatan, AVG(siswa.nilai_ujian) AS rata_rata_nilai
FROM siswa
JOIN sekolah ON siswa.sekolah_id = sekolah.id;