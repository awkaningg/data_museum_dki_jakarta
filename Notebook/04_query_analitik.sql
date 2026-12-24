-- 1. Total kunjungan dan pendapatan per museum
SELECT
    m.id_museum,
    m.nama,
    m.kategori,
    m.wilayah,
    COALESCE(SUM(t.jumlah_pengunjung), 0) AS total_pengunjung,
    COALESCE(SUM(t.pendapatan), 0) AS total_pendapatan
FROM museum m
LEFT JOIN transaksi_kunjungan t ON t.id_museum = m.id_museum
GROUP BY m.id_museum, m.nama, m.kategori, m.wilayah
ORDER BY total_pendapatan DESC;

-- 2. Rekap berdasarkan wilayah DKI Jakarta
SELECT
    m.wilayah,
    COUNT(DISTINCT m.id_museum) AS jumlah_museum,
    COALESCE(SUM(t.jumlah_pengunjung), 0) AS total_pengunjung,
    COALESCE(SUM(t.pendapatan), 0) AS total_pendapatan
FROM museum m
LEFT JOIN transaksi_kunjungan t ON t.id_museum = m.id_museum
GROUP BY m.wilayah
ORDER BY total_pengunjung DESC;

-- 3. Perbandingan asal pengunjung (Domestik vs Mancanegara)
SELECT
    asal_pengunjung,
    COUNT(*) AS jumlah_transaksi,
    SUM(jumlah_pengunjung) AS total_pengunjung,
    SUM(pendapatan) AS total_pendapatan,
    ROUND(AVG(pendapatan * 1.0 / jumlah_pengunjung), 2) AS rata_rata_pendapatan_per_orang
FROM transaksi_kunjungan
GROUP BY asal_pengunjung;

-- 4. Rata-rata rating dan jumlah ulasan per museum
SELECT
    m.nama,
    m.wilayah,
    COUNT(u.id_ulasan) AS jumlah_ulasan,
    ROUND(AVG(u.rating), 2) AS rata_rata_rating
FROM museum m
LEFT JOIN transaksi_kunjungan t ON t.id_museum = m.id_museum
LEFT JOIN ulasan_kunjungan u ON u.id_transaksi = t.id_transaksi
GROUP BY m.id_museum, m.nama, m.wilayah
ORDER BY rata_rata_rating DESC, jumlah_ulasan DESC;

-- 5. Tren harian kunjungan dan pendapatan
SELECT
    tanggal,
    SUM(jumlah_pengunjung) AS total_pengunjung,
    SUM(pendapatan) AS total_pendapatan
FROM transaksi_kunjungan
GROUP BY tanggal
ORDER BY tanggal ASC;
