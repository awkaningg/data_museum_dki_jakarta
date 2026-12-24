PRAGMA foreign_keys = ON;

-- 1. Uji UNIQUE pada museum.nama (harus gagal)
INSERT INTO museum (nama, kategori, wilayah, latitude, longitude)
VALUES ('Museum Sejarah Jakarta (Fatahillah)', 'Sejarah', 'Jakarta Barat', -6.1352, 106.8133);

-- 2. Uji CHECK kategori (harus gagal)
INSERT INTO museum (nama, kategori, wilayah, latitude, longitude)
VALUES ('Museum Uji Kategori', 'Olahraga', 'Jakarta Pusat', -6.1750, 106.8270);

-- 3. Uji CHECK wilayah (harus gagal)
INSERT INTO museum (nama, kategori, wilayah, latitude, longitude)
VALUES ('Museum Uji Wilayah', 'Sejarah', 'Kota Tangerang', -6.1783, 106.6319);

-- 4. Uji CHECK latitude/longitude (harus gagal)
INSERT INTO museum (nama, kategori, wilayah, latitude, longitude)
VALUES ('Museum Koordinat Salah', 'Budaya', 'Jakarta Selatan', 125.0, 106.8);

-- 5. Uji FOREIGN KEY transaksi_kunjungan -> museum (harus gagal)
INSERT INTO transaksi_kunjungan (id_transaksi, id_museum, tanggal, asal_pengunjung, jumlah_pengunjung, pendapatan)
VALUES (9901, 999, '2026-12-06', 'Domestik', 15, 150000);

-- 6. Uji CHECK tanggal (format/tanggal tidak valid) (harus gagal)
INSERT INTO transaksi_kunjungan (id_transaksi, id_museum, tanggal, asal_pengunjung, jumlah_pengunjung, pendapatan)
VALUES (9902, 1, '2026-02-30', 'Domestik', 10, 100000);

-- 7. Uji CHECK asal_pengunjung & jumlah_pengunjung > 0 (harus gagal)
INSERT INTO transaksi_kunjungan (id_transaksi, id_museum, tanggal, asal_pengunjung, jumlah_pengunjung, pendapatan)
VALUES (9903, 1, '2026-12-06', 'Lokal', 0, -5000);

-- 8. Uji CHECK rating 1..5 (harus gagal)
INSERT INTO ulasan_kunjungan (id_transaksi, teks, rating)
VALUES (3001, 'Rating di luar rentang', 6);
