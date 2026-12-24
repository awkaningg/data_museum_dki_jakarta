# Data Koleksi Museum DKI Jakarta (2023–2024)

Proyek mata kuliah Akuisisi dan Manajemen Data (BIFP-243), Informatika, INSTIKI.
Mencakup akuisisi data (UTS), pembersihan, transformasi, dokumentasi dataset, dan basis data SQLite.

**Penyusun:** Clementin Christianingsi Mune Harum (NIM 2501010363, kelas F)
**Dosen:** Dr. I Gede Totok Suryawan, S.Kom., M.T.

## Ringkasan dataset

Berkas utama: `data/final/dataset_museum_dki_v1.0.1.csv`

| Keterangan | Nilai |
|---|---|
| Baris x kolom | 7.427 x 19 |
| Periode | 2023–2024 |
| Cakupan | 11 museum, 5 wilayah kota administrasi |
| Total jumlah koleksi (jumlah kedua periode) | 66.582 |

Satu baris mewakili satu nama koleksi di satu museum pada satu periode. Total di atas menjumlahkan dua tahun, sehingga bukan jumlah benda unik.

### Kolom utama

| Kolom | Arti |
|---|---|
| `periode_data` | Tahun pencatatan |
| `wilayah` | Wilayah kota administrasi (sudah dinormalisasi) |
| `nama_museum` | Nama museum |
| `nama_koleksi` | Nama atau jenis koleksi |
| `jumlah` | Jumlah unit koleksi |

Kolom lainnya adalah kolom audit dan turunan. Definisi lengkap ada di `docs/data_dictionary.csv`.

## Sumber data

| Cara | Sumber | Berkas di `data/raw` |
|---|---|---|
| Unduh berkas | Data Koleksi Museum, Dinas Kebudayaan DKI Jakarta (Satu Data Jakarta) | `dataset_koleksi_museum_dki.xlsx` |
| API | Open-Meteo Historical Weather | `api_openmeteo_*.json` |
| API | REST API Museum Nasional Indonesia (artikel dan kategori) | `api_posts_page*.json`, `api_categories.json` |
| Scraping | Beranda museumnasional.or.id | `scraping_beranda_museumnasional.html`, `robots_museumnasional.txt` |

URL, tanggal akses, lisensi, dan MD5 tercatat di `docs/provenance.csv`.

## Struktur folder

```
data_museum_dki_jakarta/
├── Notebook/
│   ├── 08_cleaning.ipynb        # pembersihan data
│   ├── 09_transformasi.ipynb    # fitur turunan, reshape, scaling
│   ├── 10_dataset_final.ipynb   # versi dataset dan dokumentasi
│   └── 11_sqlite.ipynb          # basis data dan query
├── data/
│   ├── raw/          # berkas mentah, jangan diubah
│   ├── interim/      # museum_bersih.csv
│   ├── processed/    # hasil transformasi dan penggabungan UTS
│   └── final/        # dataset v1.0.0, v1.0.1, dan museum_dki.db
├── docs/             # metadata, data dictionary, provenance, etika, CHANGELOG
   └──charts          # grafik
├── logs/             # log pipeline
├── reports/figures/  # grafik total koleksi per museum
├── src/              # berkas SQL
└── README.md         # dokumentasi proyek
```

## Alur pengolahan

1. **Pembersihan** (7.513 → 7.427 baris): menghapus 86 duplikat penuh, menyeragamkan nama museum dan wilayah, serta mengubah `jumlah` menjadi bilangan bulat.
2. **Transformasi** (5 → 19 kolom): normalisasi wilayah dan teks, fitur turunan, format wide/long, serta scaling min-max dan z-score.
3. **Finalisasi:** v1.0.0, lalu patch v1.0.1 untuk perapian label.
4. **Basis data:** tabel `museum_induk` (11 baris) dan `koleksi_museum` (7.427 baris).

## Cara menjalankan (Google Colab)

1. Unggah folder `data_museum_dki_jakarta` ke Google Drive.
2. Sesuaikan path folder proyek (`FOLDER_PROYEK` atau `ROOT`) di tiap notebook.
3. Jalankan berurutan: `08` → `09` → `10` → `11`.

Pustaka: `pandas`, `numpy`, `matplotlib`, `openpyxl`, `pyarrow`.

Notebook akuisisi UTS tidak disertakan dalam paket ini.

## Lisensi dan etika

- Dataset koleksi: katalog tidak mencantumkan lisensi eksplisit; lihat `docs/provenance.csv`.
- Open-Meteo: CC BY 4.0, API gratis untuk penggunaan non-komersial.
- Museum Nasional: hak cipta lembaga.
- Dataset olahan: CC BY-NC 4.0 (sesuai `docs/metadata.json`).
- Tidak ada data pribadi orang hidup. `nama_koleksi` dapat memuat nama tokoh sejarah yang telah wafat.

## Keterbatasan

- Hanya mencakup museum dalam dataset Dinas Kebudayaan, bukan seluruh museum di Jakarta.
- Museum Arkeologi Onrust hanya memiliki data 2024.
- Sebaran `jumlah` sangat timpang (maksimum 12.212, rata-rata sekitar 9), sehingga rata-rata perlu dibaca hati-hati.
- Berkas SQL di `src/` memakai skema contoh (`museum`, `transaksi_kunjungan`, `ulasan_kunjungan`) dengan data ilustratif, berbeda dari skema `museum_dki.db`.

## Sitasi

Harum, C. C. M. (2026). *Dataset Koleksi Museum DKI Jakarta (Praktikum BIFP-243)*, versi 1.0.1. INSTIKI.
