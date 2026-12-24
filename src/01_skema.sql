PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS museum (
    id_museum INTEGER PRIMARY KEY AUTOINCREMENT,
    nama TEXT NOT NULL UNIQUE,
    kategori TEXT NOT NULL CHECK (kategori IN ('Sejarah', 'Seni', 'Budaya', 'Sains & Teknologi', 'Khusus')),
    wilayah TEXT NOT NULL CHECK (wilayah IN ('Jakarta Pusat', 'Jakarta Utara', 'Jakarta Barat', 'Jakarta Selatan', 'Jakarta Timur', 'Kepulauan Seribu')),
    latitude REAL NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude REAL NOT NULL CHECK (longitude BETWEEN -180 AND 180)
);

CREATE TABLE IF NOT EXISTS transaksi_kunjungan (
    id_transaksi INTEGER PRIMARY KEY,
    id_museum INTEGER NOT NULL REFERENCES museum(id_museum) ON DELETE RESTRICT,
    tanggal TEXT NOT NULL CHECK (date(tanggal) IS NOT NULL AND strftime('%Y-%m-%d', tanggal) = tanggal),
    asal_pengunjung TEXT NOT NULL CHECK (asal_pengunjung IN ('Domestik', 'Mancanegara')),
    jumlah_pengunjung INTEGER NOT NULL CHECK (typeof(jumlah_pengunjung) = 'integer' AND jumlah_pengunjung > 0),
    pendapatan REAL NOT NULL CHECK (pendapatan >= 0)
);

CREATE TABLE IF NOT EXISTS ulasan_kunjungan (
    id_ulasan INTEGER PRIMARY KEY AUTOINCREMENT,
    id_transaksi INTEGER NOT NULL REFERENCES transaksi_kunjungan(id_transaksi) ON DELETE CASCADE,
    teks TEXT,
    rating INTEGER CHECK (rating BETWEEN 1 AND 5)
);

CREATE INDEX IF NOT EXISTS idx_transaksi_museum ON transaksi_kunjungan(id_museum);
CREATE INDEX IF NOT EXISTS idx_transaksi_tanggal ON transaksi_kunjungan(tanggal);
CREATE INDEX IF NOT EXISTS idx_ulasan_transaksi ON ulasan_kunjungan(id_transaksi);
