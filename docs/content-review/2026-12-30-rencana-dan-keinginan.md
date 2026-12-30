# Review konten: rencana, kegiatan harian, dan keinginan

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 4 kartu rencana, 11 kegiatan harian, dan 3 keinginan. File: `assets/data/plans.json` dan kartu di `assets/data/events/`. Semua angka masih `[TUNING]`. Harga adalah angka rancangan game, bukan data resmi.

## Yang perlu diputuskan

1. Setujui atau ubah semua teks di bawah.
2. Setujui tiga keinginan pertama. Keinginan kedua ada di `2026-12-30-pilihan-ketiga-dan-keinginan-kedua.md`. Apakah sepatu futsal, jaket hangat, dan kue ulang tahun cocok dengan Dimas, Sri, dan Yoga?
3. Keinginan tidak mengubah jumlah bintang. Setuju?
4. Kartu makan dan transport lama (`breakfast`, `breakfast_porridge`, `lunch`, `commute`, `factory_commute`, `family_groceries`, `family_leftovers`, `route_lunch`, `courier_fuel`) dihapus dan diganti kartu rencana. Setuju?

## Kartu rencana

Rencana makan muncul di hari 1, 8, 15, dan 22. Rencana transport muncul di hari 1 dan 15.

### `meal_plan`

Pagi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Mau makan bagaimana minggu ini? Rencananya dipakai setiap hari sampai kamu mengubahnya.

- **Masak sendiri dan bawa bekal**: setiap hari uang -25.000, tenaga +3, mental -1. Jika uang tidak cukup: tenaga -12, mental -4
- **Beli di warteg dan bubur gerobak**: setiap hari uang -39.500, tenaga +6. Jika uang tidak cukup: tenaga -12, mental -4
- **Mi instan dan nasi**: setiap hari uang -15.000, tenaga -4, mental -3. Jika uang tidak cukup: tenaga -12, mental -4

### `commute_plan`

Pagi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Toko buka jam delapan. Mau berangkat kerja naik apa dua minggu ini?

- **Naik ojek online**: setiap hari uang -20.000, tenaga +1. Jika uang tidak cukup: tenaga -10, mental -1
- **Naik angkot**: setiap hari uang -8.000, tenaga -4. Jika uang tidak cukup: tenaga -10, mental -1
- **Jalan kaki**: setiap hari tenaga -9. Jika uang tidak cukup: tanpa efek

### `factory_commute_plan`

Pagi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bus jemputan pabrik lewat jam setengah enam pagi. Mau berangkat bagaimana dua minggu ini?

- **Naik bus jemputan**: setiap hari uang -4.000, tenaga -4. Jika uang tidak cukup: tenaga -10, mental -1
- **Bangun lebih siang, naik ojek**: setiap hari uang -15.000, tenaga +1. Jika uang tidak cukup: tenaga -10, mental -1
- **Jalan kaki bareng teman**: setiap hari tenaga -9, hubungan +1. Jika uang tidak cukup: tanpa efek

### `family_meal_plan`

Pagi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Wulan menanyakan belanja dapur minggu ini untuk kalian bertiga. Rencananya dipakai setiap hari.

- **Lauk lengkap untuk bertiga**: setiap hari uang -56.500, tenaga +6, mental +1, hubungan +1. Jika uang tidak cukup: tenaga -12, mental -5, hubungan -3
- **Tahu, tempe, dan sayur**: setiap hari uang -41.500, tenaga +3. Jika uang tidak cukup: tenaga -12, mental -5, hubungan -3
- **Beli lauk matang**: setiap hari uang -64.500, tenaga +8, mental +2. Jika uang tidak cukup: tenaga -12, mental -5, hubungan -3

### `courier_route_plan`

Pagi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bensin kamu tanggung sendiri. Mau atur rute antaran bagaimana dua minggu ini?

- **Bensin penuh, rute biasa**: setiap hari uang -15.000, tenaga -3. Jika uang tidak cukup: tenaga -14, mental -2
- **Bensin setengah, rute rapat**: setiap hari uang -10.000, tenaga -7. Jika uang tidak cukup: tenaga -14, mental -2
- **Gabung rute dengan kurir lain**: setiap hari uang -7.000, tenaga -5, hubungan -1. Jika uang tidak cukup: tenaga -14, mental -2

## Kegiatan harian

Pemain memilih paling banyak satu setiap hari.

| Kegiatan | Level | Keterangan di layar | Efek |
|---|---|---|---|
| Isi celengan | 1, 2, 3 | Sisihkan Rp50.000 untuk keinginanmu. | Rp50.000 masuk celengan |
| Bayar utang lebih awal | 1, 2, 3 | Bunganya berhenti sampai di sini. | utang dibayar sebelum jatuh tempo |
| Masak untuk besok | 1, 2 | Bahan Rp9.000. Besok kamu tidak keluar uang makan. | uang -9.000, tenaga -7, biaya makan besok gratis |
| Masak bareng Wulan untuk besok | 3 | Bahan Rp16.000. Besok tidak ada belanja dapur. | uang -16.000, tenaga -7, hubungan +2, biaya makan besok gratis |
| Jaga warung Bu Ratmi | 1 | Dapat Rp40.000, tapi badanmu capek. | uang +40.000, tenaga -14, mental -1 |
| Terima jahitan kecil | 2 | Dapat Rp40.000, tapi matamu capek. | uang +40.000, tenaga -14, mental -1 |
| Antar titipan tetangga | 3 | Dapat Rp40.000, tapi pulangnya malam. | uang +40.000, tenaga -13, hubungan -2 |
| Telepon Ibu | 1, 2 | Kabar kecil yang ditunggu orang rumah. | tenaga -1, mental +3, hubungan +6 |
| Main sama Kinan | 3 | Setengah jam yang ia tunggu seharian. | tenaga -3, mental +5, hubungan +6 |
| Rebahan tanpa HP | 1, 2, 3 | Badan pulih, tapi tidak ada yang bertambah. | tenaga +10, mental +1 |
| Jajan kecil | 1, 2, 3 | Es dan gorengan Rp12.000 di ujung gang. | uang -12.000, tenaga +1, mental +7 |

## Keinginan

### Level 1: Sepatu futsal

Harga Rp300.000. Saat tercapai: mental +18, hubungan +6.

> Sol sepatu lamamu sudah menganga. Setiap diajak main, kamu pinjam punya Bayu.

- **Tercapai**: Sepatu futsalnya terbeli. Kali ini kamu yang mengajak Bayu main.
- **Belum tercapai**: Sepatu futsalnya belum terbeli. Bulan depan masih bisa dicoba lagi.

### Level 2: Jaket hangat untuk Bapak

Harga Rp250.000. Saat tercapai: mental +15, hubungan +12.

> Malam di kampung dingin, dan jaket Bapak sudah tipis.

- **Tercapai**: Jaketnya sampai di kampung. Bapak langsung memakainya, padahal siang hari.
- **Belum tercapai**: Jaket Bapak belum terbeli. Bulan depan masih bisa dicoba lagi.

### Level 3: Kue ulang tahun Kinan

Harga Rp150.000 (semula Rp200.000). Saat tercapai: mental +15, hubungan +12.

> Bulan ini Kinan berumur empat tahun. Ia minta kue bergambar kelinci.

- **Tercapai**: Kue kelincinya jadi. Kinan meniup lilin yang sama tiga kali.
- **Belum tercapai**: Kue kelincinya belum terbeli. Kinan masih ingat, dan kamu juga.
