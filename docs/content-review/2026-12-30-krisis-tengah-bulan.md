# Review konten: krisis tengah bulan

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

File ini berisi krisis pertama setiap level. Dua krisis lainnya ada di `2026-12-30-cerita-panjang-dan-krisis-baru.md`. Satu ronde mendapat satu krisis secara acak. Tandanya muncul di hari 8 sampai 10. Pemain yang menanggapi tandanya mendapat pilihan yang lebih ringan.

## Yang perlu diputuskan

1. Setujui atau ubah semua kartu di bawah, termasuk teksnya.
2. Kerugian terbesar: Rp250.000 di level 1, Rp400.000 di level 2, Rp300.000 di level 3. Terasa pas, terlalu ringan, atau terlalu berat?
3. Di cerita Sri, Bapak selalu sembuh. Akhir yang lebih berat sengaja tidak dibuat. Setuju?

## Level 1: toko tutup renovasi

### `empty_shelves`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Rak di toko mulai kosong dan belum diisi lagi. Pak Hendra sudah tiga kali rapat minggu ini.

- **Tanya langsung ke Pak Hendra**: tenaga -2, hubungan +1, lalu `store_closing_news` 2 hari kemudian
- **Kerja seperti biasa**: mental +1, lalu `store_closed` 6 hari kemudian

### `store_closing_news`

Kejadian, Pak Hendra. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> "Toko tutup lima hari untuk renovasi. Selama itu uang hadir tidak dibayar, kira-kira Rp250.000."

- **Cari kerja pengganti dari sekarang**: tenaga -8, lalu `store_closed_prepared` 4 hari kemudian
- **Pikirkan nanti saja**: mental -3, lalu `store_closed` 4 hari kemudian

### `store_closed`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Toko tutup renovasi".

> Toko tutup untuk renovasi. Uang hadir lima hari hilang, Rp250.000.

- **Angkut barang di pasar, ganti Rp130.000**: uang -120.000, tenaga -26, mental -4, lalu `store_reopens` 5 hari kemudian
- **Istirahat di kos sampai toko buka**: uang -250.000, tenaga +14, mental -5, lalu `store_reopens` 5 hari kemudian
- **Pulang ke rumah Ibu dulu, hemat makan**: uang -200.000, tenaga +4, mental +2, hubungan +6, lalu `store_reopens` 5 hari kemudian

### `store_closed_prepared`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Toko tutup renovasi".

> Toko tutup untuk renovasi, tapi kamu sudah dapat kerja sementara di dapur katering.

- **Masuk lima hari penuh, ganti Rp230.000**: uang -20.000, tenaga -22, mental -2, lalu `store_reopens` 5 hari kemudian
- **Masuk tiga hari saja, ganti Rp140.000**: uang -110.000, tenaga -8, mental +2, lalu `store_reopens` 5 hari kemudian

### `store_reopens`

Siang. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Toko buka lagi".

> Toko buka lagi. Raknya baru, dan pelanggan antre sejak pagi.

- **Ajukan diri jaga rak baru, bonus Rp100.000**: uang +100.000, tenaga -15, mental +3
- **Kembali ke kasir seperti biasa**: mental +5, hubungan +2

## Level 2: Bapak sakit

### `father_cough`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kata Ibu, Bapak batuk terus sejak minggu lalu, tapi menolak diperiksa.

- **Bujuk Bapak lewat telepon**: tenaga -4, hubungan +3, lalu `father_treated_early` 3 hari kemudian
- **Kirim Rp60.000 untuk periksa**: uang -60.000, mental +1, hubungan +4, lalu `father_treated_early` 2 hari kemudian
- **Tunggu kabar minggu depan**: mental -3, lalu `father_hospital` 7 hari kemudian

### `father_treated_early`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bapak sudah diperiksa. Ada infeksi ringan, dan obatnya Rp120.000 untuk dua minggu.

- **Kirim uang obatnya**: uang -120.000, mental +3, hubungan +6, lalu `father_recovers` 7 hari kemudian
- **Bagi dua dengan Mbak Tari**: uang -60.000, mental -1, lalu `father_recovers` 7 hari kemudian

### `father_hospital`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bapak dirawat di rumah sakit kabupaten. Ongkos jaga dan obat yang tidak ditanggung Rp400.000.

- **Kirim semuanya**: uang -400.000, mental -3, hubungan +9, lalu `father_recovers` 7 hari kemudian
- **Kirim Rp220.000, sisanya dari Mbak Tari**: uang -220.000, mental -6, hubungan +1, lalu `father_recovers` 7 hari kemudian
- **Pulang dua hari dan bergantian menjaga**: uang -150.000, tenaga -26, mental -2, hubungan +8, lalu `father_recovers` 7 hari kemudian

### `father_recovers`

Kejadian, Bapak. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Kabar dari Bapak".

> Bapak sudah bisa duduk di teras. Suaranya di telepon lebih keras dari biasanya.

- **Dengarkan ceritanya sampai habis**: tenaga -3, mental +9, hubungan +5
- **Ingatkan jadwal minum obatnya**: mental +5, hubungan +3

## Level 3: tanda jadi kontrakan

### `house_measured`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Ada orang mengukur halaman kontrakan. Pemilik rumah cuma tersenyum waktu kamu lewat.

- **Tanya langsung ke pemilik rumah**: tenaga -2, lalu `rent_increase_news` 2 hari kemudian
- **Biarkan, mungkin cuma tukang**: mental -1, lalu `rent_deposit_due` 7 hari kemudian

### `rent_increase_news`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Pemilik mau memperpanjang kontrak, asal kamu membayar uang tanda jadi Rp300.000.

- **Tawar supaya bisa dua kali bayar**: tenaga -4, hubungan +1, lalu `rent_deposit_half` 5 hari kemudian
- **Siapkan uangnya dari sekarang**: mental -2, lalu `rent_deposit_due` 5 hari kemudian

### `rent_deposit_due`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Tanda jadi kontrakan".

> Pemilik kontrakan datang menagih tanda jadi Rp300.000. Ada keluarga lain yang sudah menanyakan rumah ini.

- **Bayar penuh sekarang**: uang -300.000, mental +2, hubungan +2, lalu `contract_signed` 4 hari kemudian
- **Bayar Rp180.000, sisanya bulan depan**: uang -180.000, mental -7, hubungan -6, lalu `contract_signed` 4 hari kemudian
- **Cari kontrakan lain, ongkosnya Rp120.000**: uang -120.000, tenaga -26, mental -6, hubungan -3, lalu `contract_signed` 4 hari kemudian

### `rent_deposit_half`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Separuh tanda jadi kontrakan".

> Hari ini jatuh tempo separuh pertama tanda jadi kontrakan, Rp150.000.

- **Bayar separuhnya**: uang -150.000, mental +3, hubungan +1, lalu `contract_signed` 4 hari kemudian
- **Minta Wulan yang bicara lagi**: uang -80.000, mental -3, hubungan -7, lalu `contract_signed` 4 hari kemudian

### `contract_signed`

Kejadian, Kinan. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Tanda tangan kontrak".

> Kontrak satu tahun sudah ditandatangani. Kinan langsung menempel gambar di dinding.

- **Biarkan gambarnya di sana**: mental +7, hubungan +5
- **Pindahkan ke pintu kulkas bareng-bareng**: tenaga -1, mental +6, hubungan +6
