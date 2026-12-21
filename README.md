 # aplikasi-daftar-bandara-indonesia

Aplikasi mobile Flutter sederhana untuk mencari dan melihat informasi bandara di Indonesia yang memiliki kode IATA menggunakan API publik.

## Anggota Kelompok

| No | Nama | NIM | Peran |
| :-: | :--- | :--- | :--- |
| 1 | Iktiar Ramadani | `230441100053` | Halaman Depan & Tema UI |
| 2 | Liya Rafikasari | `230441100145` | Integrasi AirportMiles API |
| 3 | Mahrus Syafi Riandi | `230441100161` | Halaman Daftar & Pencarian |
| 4 | Syarif Hidayatulla | `230441100155` | Halaman Detail Bandara |
| 5 | Mochfatih | `240441100152` | Pengujian & Dokumentasi |

## Fitur Utama

- **Halaman Depan (Welcome)** — Ringkasan aplikasi dan navigasi cepat ke daftar bandara atau halaman tentang.
- **Daftar Bandara & Pencarian** — Menampilkan 121 bandara Indonesia berkode IATA, lengkap dengan pencarian (nama, kode IATA/ICAO, kota), filter kategori (*Bandara besar*, *Bandara menengah*, *Bandara kecil*), serta ringkasan statistik.
- **Detail Bandara** — Menampilkan foto asli bandara, kode IATA & ICAO, negara, kota, provinsi, jenis bandara, elevasi, koordinat, operator, tahun beroperasi, landasan pacu, dan jumlah penumpang.
- **Tentang Aplikasi & Tim** — Informasi sumber API publik dan daftar anggota kelompok.
- **Foto Asli Lokal** — 112 foto asli bandara Indonesia (Wikimedia Commons / Wikipedia) tersimpan di `assets/images/` dengan ilustrasi pengganti otomatis jika foto tidak tersedia.

## Sumber API Publik

- **AirportMiles API**: `https://airportmiles.com/api`
- Terdaftar di [`public-apis/public-apis`](https://github.com/public-apis/public-apis) kategori **Transportation** (gratis, tanpa API key, HTTPS).
- Endpoint yang digunakan:
  - Daftar bandara Indonesia: `GET https://airportmiles.com/api/v1/countries/indonesia.json`
  - Detail bandara: `GET https://airportmiles.com/api/v1/airports/{iata}.json`

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Pengujian

```bash
flutter analyze
flutter test
```
