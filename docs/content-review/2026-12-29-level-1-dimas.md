# Review konten: level 1, Dimas

Tanggal: 29 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 15 kartu khusus Dimas: toko, kos, dan gaya hidup.

File: `assets/data/events/level_1/dimas.json`. Semua angka efek masih `[TUNING]`. Harga di kartu adalah perkiraan untuk permainan, bukan data resmi.

## Yang perlu diputuskan

1. Setujui atau ubah 15 kartu di bawah, termasuk teksnya.
2. `commute` dan `overtime_offer` berasal dari prototipe dan angkanya diubah.

## Kartu

### `commute`

Pagi. Syarat: tanpa syarat.

> Jam tujuh pagi. Toko buka jam delapan, dan kamu masih di depan kos.

- **Pesan ojek online**: uang -20.000, tenaga +1
- **Naik angkot**: uang -8.000, tenaga -6
- **Jalan kaki ke toko**: tenaga -13, mental -1

### `overtime_offer`

Siang, Pak Hendra. Syarat: maks 5 kali.

> Pak Hendra bertanya, ada yang mau lembur sampai jam sepuluh malam? Uang lemburnya Rp70.000.

- **Ambil lembur**: uang +70.000, tenaga -22, mental -3, hubungan -3
- **Pulang tepat waktu**: tenaga +1, mental +2
- **Sampai jam delapan saja**: uang +30.000, tenaga -10, mental -1, hubungan -1

### `angry_customer`

Siang. Syarat: maks 2 kali.

> Pelanggan marah karena harga di rak beda dengan harga di kasir.

- **Layani dengan sabar**: tenaga -5, mental -7, hubungan +1
- **Panggil Pak Hendra**: mental -2, hubungan -3
- **Tutup selisihnya dari kantongmu**: uang -15.000, mental -2

### `cash_shortage`

Siang. Syarat: maks 1 kali.

> Uang di laci kasirmu kurang Rp60.000 saat dihitung.

- **Ganti dari uang sendiri**: uang -60.000, mental -5
- **Minta hitung ulang bersama**: tenaga -9, mental -3, hubungan -2
- **Catat apa adanya, siap ditegur**: mental -4, hubungan -8

### `stock_count_night`

Siang. Syarat: maks 2 kali.

> Malam ini ada penghitungan stok. Yang ikut dapat tambahan Rp65.000.

- **Ikut hitung stok**: uang +65.000, tenaga -18, mental -2
- **Pulang duluan**: tenaga +1, mental +1, hubungan -2
- **Ikut separuh malam**: uang +30.000, tenaga -9, mental -1

### `shift_swap`

Siang. Syarat: maks 2 kali.

> Teman satu toko minta tukar sif karena anaknya sakit. Sifmu jadi lebih panjang.

- **Ambil sifnya**: tenaga -15, mental -1, hubungan +6
- **Bilang tidak bisa**: mental -2, hubungan -7

### `saturday_alone`

Kejadian, Pak Hendra. Syarat: maks 2 kali.

> Pak Hendra minta kamu jaga toko di hari liburmu. Bayarannya Rp90.000.

- **Terima**: uang +90.000, tenaga -20, mental -6, hubungan -2
- **Pertahankan hari libur**: tenaga +6, mental +4, hubungan -3
- **Tawar jadi setengah hari**: uang +40.000, tenaga -10, mental -2, hubungan -2

### `staff_discount`

Kejadian. Syarat: maks 2 kali.

> Karyawan dapat potongan harga khusus minggu ini. Kemeja yang kamu suka jadi Rp120.000.

- **Beli kemejanya**: uang -120.000, mental +6
- **Taruh lagi di rak**: mental -2
- **Minta disisihkan sampai gajian**: mental +1, hubungan -2

### `shared_wifi`

Kejadian. Syarat: paling lambat hari 12, maks 1 kali.

> Anak-anak kos mau patungan wifi, Rp40.000 per orang untuk sebulan.

- **Ikut patungan**: uang -40.000, mental +5, hubungan +3
- **Tetap pakai kuota sendiri**: mental -3, hubungan -2

### `torn_uniform`

Kejadian. Syarat: maks 1 kali.

> Lengan seragam tokomu sobek kena rak. Seragam pengganti dipotong Rp65.000.

- **Ambil seragam baru**: uang -65.000, mental +1
- **Jahit sendiri malam ini**: tenaga -7, mental +1
- **Pakai dulu, sobekannya dilipat**: mental -5, hubungan -1

### `concert_ticket`

Kejadian, Bayu. Syarat: maks 1 kali.

> Bayu dapat info tiket konser band kesukaanmu, Rp250.000 per orang.

- **Beli tiketnya**: uang -250.000, tenaga -9, mental +13, hubungan +4
- **Nonton siaran langsungnya di kos**: uang -25.000, tenaga -3, mental +6, hubungan +3
- **Lewatkan kali ini**: mental -6, hubungan -5

### `broken_fan`

Kejadian. Syarat: maks 1 kali.

> Kipas angin di kamar kos mati total. Malam-malam ini panas sekali.

- **Beli kipas baru**: uang -130.000, tenaga +3, mental +3
- **Servis di tukang elektronik**: uang -45.000, mental +1
- **Tidur dengan jendela terbuka**: tenaga -14, mental -5

### `free_evening_class`

Kejadian. Syarat: maks 1 kali.

> Balai warga membuka kelas komputer gratis setiap sore selama seminggu.

- **Daftar dan ikut**: tenaga -13, mental +6, hubungan +2
- **Lewatkan**: tenaga +1, mental -1

### `gym_promo`

Kejadian. Syarat: maks 1 kali.

> Tempat kebugaran di seberang toko membuka promo Rp150.000 sebulan.

- **Daftar sebulan**: uang -150.000, tenaga +6, mental +5
- **Lari sore di lapangan**: tenaga -6, mental +4
- **Tolak brosurnya**: tanpa efek

### `beach_trip`

Kejadian, Bayu. Syarat: maks 1 kali.

> Bayu mengajak ke pantai naik motor hari Minggu. Patungannya Rp110.000.

- **Ikut ke pantai**: uang -110.000, tenaga -9, mental +11, hubungan +5
- **Ajak piknik di taman kota saja**: uang -20.000, tenaga -5, mental +6, hubungan +3
- **Tidur seharian**: tenaga +10, mental +1, hubungan -5
