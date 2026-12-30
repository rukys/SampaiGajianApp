# Review konten: rutinitas harian

Tanggal: 29 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 11 kartu makan, malam hari, dan sakit. Sebagian muncul berkali-kali dalam sebulan.

File: `assets/data/events/common/daily.json`. Semua angka efek masih `[TUNING]`. Harga di kartu adalah perkiraan untuk permainan, bukan data resmi.

## Yang perlu diputuskan

1. Setujui atau ubah 11 kartu di bawah, termasuk teksnya.
2. `breakfast`, `lunch`, `late_scroll`, dan `sick_day` berasal dari prototipe. `lunch` ditulis ulang supaya cocok untuk toko dan pabrik.

## Kartu

### `breakfast`

Pagi. Syarat: level 1 dan 2.

> Perut mulai keroncongan sebelum berangkat.

- **Beli nasi uduk**: uang -15.000, tenaga +6
- **Seduh mi instan di kos**: uang -4.000, tenaga +3, mental -2
- **Tahan lapar sampai siang**: tenaga -12, mental -2

### `breakfast_porridge`

Pagi. Syarat: level 1 dan 2.

> Gerobak bubur berhenti di depan kos. Di kamar masih ada nasi dan telur.

- **Beli bubur ayam**: uang -12.000, tenaga +5, mental +1
- **Goreng telur sendiri**: uang -4.000, tenaga +4, mental -1
- **Minum kopi saja**: uang -3.000, tenaga -7, mental +1

### `lunch`

Siang. Syarat: level 1 dan 2.

> Istirahat siang. Teman-teman kerja turun ke warteg.

- **Makan di warteg**: uang -20.000, tenaga +7, hubungan +1
- **Makan bekal dari kos**: uang -8.000, tenaga +4, mental -2
- **Lewati makan siang**: tenaga -12, mental -3

### `lunch_group_order`

Siang. Syarat: tanpa syarat.

> Ada yang mengajak pesan nasi kotak ramai-ramai, Rp28.000 per orang.

- **Ikut pesan**: uang -28.000, tenaga +8, mental +1, hubungan +3
- **Cari makan sendiri**: uang -16.000, tenaga +6, hubungan -1
- **Bilang masih kenyang**: tenaga -12, mental -3

### `lunch_leftovers`

Siang. Syarat: level 1 dan 2.

> Ada sisa nasi kotak dari acara di tempat kerja. Siapa saja boleh ambil.

- **Ambil satu kotak**: tenaga +6, mental +1
- **Bawa pulang untuk makan malam**: tenaga -5, mental +2

### `late_scroll`

Malam. Syarat: tanpa syarat.

> Sudah jam sebelas malam, tapi video pendek terus bermunculan.

- **Scroll sebentar lagi**: tenaga -9, mental +3
- **Taruh HP dan tidur**: tenaga +7

### `power_outage`

Malam. Syarat: maks 2 kali.

> Listrik padam satu gang. Udara di kamar mulai panas.

- **Ngobrol dengan tetangga di luar**: tenaga -5, mental +2, hubungan +4
- **Tidur lebih awal**: tenaga +6, mental -2

### `noisy_neighbor`

Malam. Syarat: maks 2 kali.

> Tetangga menyetel musik keras. Sudah lewat jam sepuluh malam.

- **Minta tolong dikecilkan**: tenaga +4, hubungan -3
- **Tutup telinga pakai bantal**: tenaga -8, mental -3
- **Ikut duduk sebentar di sana**: tenaga -9, mental +4, hubungan +4

### `night_snack`

Malam. Syarat: maks 5 kali.

> Gerobak nasi goreng lewat. Baunya sampai ke kamar.

- **Beli satu porsi**: uang -15.000, tenaga +2, mental +4
- **Minum air putih lalu tidur**: tenaga +4, mental -2
- **Bagi dua dengan teman sebelah**: uang -8.000, tenaga +1, mental +2, hubungan +1

### `call_from_mother`

Malam, Ibu. Syarat: maks 4 kali.

> Ibu menelepon, cuma mau tahu kabarmu hari ini.

- **Angkat dan ngobrol**: tenaga -3, mental +3, hubungan +4
- **Balas besok pagi**: tenaga +2, mental -1, hubungan -5
- **Jawab seperlunya sambil rebahan**: mental +1, hubungan -1

### `sick_day`

Pagi. Syarat: hanya lanjutan.

> Badanmu demam dan kepala berat. Tenagamu sudah habis.

- **Berobat ke klinik**: uang -75.000, tenaga +40, mental -3
- **Paksakan masuk kerja**: tenaga +15, mental -6
