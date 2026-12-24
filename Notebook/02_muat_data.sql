PRAGMA foreign_keys = ON;

INSERT INTO museum (nama, kategori, wilayah, latitude, longitude) VALUES
    ('Museum Sejarah Jakarta (Fatahillah)', 'Sejarah', 'Jakarta Barat', -6.1352, 106.8133),
    ('Museum Seni Rupa dan Keramik', 'Seni', 'Jakarta Barat', -6.1346, 106.8141),
    ('Museum Nasional Indonesia', 'Budaya', 'Jakarta Pusat', -6.1764, 106.8216),
    ('Museum Bahari', 'Khusus', 'Jakarta Utara', -6.1267, 106.8087),
    ('Pusat Peragaan IPTEK (PP-IPTEK)', 'Sains & Teknologi', 'Jakarta Timur', -6.3024, 106.8955);

INSERT INTO transaksi_kunjungan (id_transaksi, id_museum, tanggal, asal_pengunjung, jumlah_pengunjung, pendapatan) VALUES
    (3001, 1, '2026-12-01', 'Domestik', 180, 1800000),
    (3002, 1, '2026-12-01', 'Mancanegara', 35, 1750000),
    (3003, 2, '2026-12-02', 'Domestik', 95, 950000),
    (3004, 3, '2026-12-03', 'Mancanegara', 50, 2500000),
    (3005, 4, '2026-12-04', 'Domestik', 70, 700000),
    (3006, 5, '2026-12-05', 'Domestik', 140, 2800000);

INSERT INTO ulasan_kunjungan (id_transaksi, teks, rating) VALUES
    (3001, 'Koleksi lengkap dan halaman Kota Tua nyaman.', 5),
    (3002, 'Menarik untuk mengenal sejarah Batavia.', 4),
    (3003, 'Workshop keramik dan pameran seninya bagus.', 5),
    (3004, 'Artefak budaya sangat kaya dan terawat.', 5),
    (3005, 'Bangunan bersejarah dengan cerita maritim yang kuat.', 4),
    (3006, 'Wahana interaktif sangat cocok untuk pelajar.', 5);
