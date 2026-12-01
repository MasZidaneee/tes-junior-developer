==================================================
LEMBAR JAWABAN TES TEKNIS JUNIOR DEVELOPER
Nama Kandidat: Adam Nur Zidane
==================================================

--------------------------------------------------
BAGIAN 1: ALGORITMA SEDERHANA
--------------------------------------------------

# Bagian 1: Algoritma Sederhana

# Soal 1: Cetak Label Kelulusan
for i in range(1, 21):
  if i % 3 == 0 and i % 5 == 0:
    print("Lulus Cadang")
  elif i % 3 == 0:
    print("Lulus")
  elif i % 5 == 0:
    print("Cadang")
  else:
    print(i)

# Soal 2: Rekap Nilai Pendaftar
nilai = [72, 45, 88, 60, 91, 55, 78, 60, 100, 39]

# Cari tertinggi manual
tinggi = nilai[0]
for n in nilai:
  if n > tinggi:
    tinggi = n

# Cari terendah manual
rendah = nilai[0]
for n in nilai:
  if n < rendah:
    rendah = n

# Hitung rata-rata
total = 0
for n in nilai:
  total += n
rata_rata = total / len(nilai)

# Hitung lulus
lulus = 0
for n in nilai:
  if n >= 65:
    lulus += 1

print("Tertinggi:", tinggi)
print("Terendah:", rendah)
print("Rata-rata:", rata_rata)
print("Lulus:", lulus)

# Soal 3: Cek NISN Ganda
nisn = ["001234", "005678", "001234", "009012", "005678", "003456"]
duplikat = []
for n in nisn:
  if nisn.count(n) > 1 and n not in duplikat:
    duplikat.append(n)
print("NISN Ganda:", duplikat)

# Soal 4: Hitung Huruf & Balik Kata
def proses_kata(teks):
  vokal = "aiueo"
  jumlah_vokal = 0
  for char in teks.lower():
    if char in vokal:
      jumlah_vokal += 1
  kata_terbalik = teks[::-1]
  return jumlah_vokal, kata_terbalik


vokal, balik = proses_kata("Mardawa")
print("Vokal =", vokal)
print("Terbalik =", balik)

# Soal 5: Cek Bentrok Jadwal
def cek_bentrok(mulaiA, selesaiA, mulaiB, selesaiB):
  if mulaiB < selesaiA and mulaiA < mulaiB:
    return True
  else:
    return False

print("A 9-11, B 11-13 ->", cek_bentrok(9, 11, 11, 13))
print("A 9-12, B 10-11 ->", cek_bentrok(9, 12, 10, 11))
print("A 13-15, B 9-11 ->", cek_bentrok(13, 15, 9, 11))

# Soal Bonus: Perbaikan Kode
total = 0
for i in range(1, 11):
  if i % 2 == 1:
    total += i
print("Total angka ganjil (1-10):", total)

--------------------------------------------------
BAGIAN 2: SQL SEDERHANA
--------------------------------------------------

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