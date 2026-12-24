# CHANGELOG Dataset Koleksi Museum DKI Jakarta

Format mengikuti Keep a Changelog; versi mengikuti Semantic Versioning (MAJOR.MINOR.PATCH).

## [1.0.1] - 2026-12-24
### Diperbaiki
- Normalisasi kapitalisasi/label pada kolom `wilayah` dan `nama_museum` (PATCH, struktur kolom tetap sama).

## [1.0.0] - 2026-12-24
### Ditambahkan
- Rilis awal: 7427 record, 19 kolom, periode 2023 s.d. 2024.
- 14 kolom turunan hasil transformasi Pertemuan 9 (lihat docs/catatan_transformasi.json).
- Data dictionary, metadata, dan peta nama kolom.

### Catatan
- `wilayah` dinormalisasi dari `wilayah_raw` untuk penelusuran.
- `delta_jumlah_periode` bernilai NaN pada baris tanpa pembanding antarperiode.
- `is_2024` dan `periode_terbaru` bernilai False pada baris periode 2023.

## [Belum Dirilis]
### Rencana
- Penambahan data periode berikutnya (akan menjadi 1.1.0).
