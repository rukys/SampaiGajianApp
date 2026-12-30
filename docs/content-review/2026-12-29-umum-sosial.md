# Review konten: teman, tetangga, dan keluarga

Tanggal: 29 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 14 kartu untuk semua level tentang teman, tetangga, dan keluarga.

File: `assets/data/events/common/social.json`. Semua angka efek masih `[TUNING]`. Harga di kartu adalah perkiraan untuk permainan, bukan data resmi.

## Yang perlu diputuskan

1. Setujui atau ubah 14 kartu di bawah, termasuk teksnya.
2. `cafe_hangout`, `coworker_gift`, dan `mother_roof_leak` berasal dari prototipe dan sekarang punya pilihan tengah.
3. Mbak Tari hanya mengembalikan Rp150.000 dari Rp200.000. Sesuai dengan tokohnya?

## Kartu

### `cafe_hangout`

Kejadian, Bayu. Syarat: maks 3 kali.

> Bayu mengajak nongkrong di kafe baru dekat terminal angkot. Sekali duduk biasanya habis Rp60.000.

- **Ikut nongkrong**: uang -60.000, tenaga -3, mental +8, hubungan +4
- **Ajak ngopi di warung saja**: uang -12.000, tenaga -2, mental +4, hubungan +2
- **Tolak ajakan**: mental -3, hubungan -6

### `coworker_gift`

Kejadian. Syarat: maks 1 kali.

> Ada patungan kado untuk teman kerja yang baru melahirkan, Rp50.000 per orang.

- **Ikut patungan**: uang -50.000, mental +1, hubungan +6
- **Ikut Rp20.000 saja**: uang -20.000, mental -1, hubungan +1
- **Kirim ucapan saja**: hubungan -7

### `wedding_invitation`

Kejadian. Syarat: maks 1 kali.

> Undangan nikah teman lama datang. Acaranya hari Minggu ini.

- **Datang dan isi amplop Rp100.000**: uang -100.000, tenaga -6, mental +4, hubungan +7
- **Titip amplop Rp50.000**: uang -50.000, hubungan +2
- **Kirim ucapan lewat chat**: mental -2, hubungan -8

### `sibling_loan`

Kejadian, Mbak Tari. Syarat: uang minimal Rp250.000, maks 1 kali.

> Mbak Tari mau pinjam Rp200.000. Katanya minggu depan dikembalikan.

- **Pinjamkan Rp200.000**: uang -200.000, mental -2, hubungan +6, 9 hari lagi muncul `sibling_loan_returned`
- **Beri Rp50.000, tidak perlu kembali**: uang -50.000, mental +1, hubungan +3
- **Bilang belum bisa**: mental -3, hubungan -9

### `sibling_loan_returned`

Kejadian, Mbak Tari. Syarat: hanya lanjutan.

> Mbak Tari mengirim Rp150.000. Sisanya minta waktu sampai bulan depan.

- **Bilang tidak apa-apa**: uang +150.000, mental +1, hubungan +4
- **Tanya tanggal pastinya**: uang +150.000, mental +4, hubungan -6

### `birthday_treat`

Kejadian. Syarat: mulai hari 4, maks 1 kali.

> Hari ini ulang tahunmu. Teman-teman bercanda minta ditraktir.

- **Traktir bakso Rp75.000**: uang -75.000, mental +7, hubungan +6
- **Beli gorengan untuk ramai-ramai**: uang -20.000, mental +4, hubungan +3
- **Diam saja soal traktiran**: mental -5, hubungan -3

### `futsal_invite`

Kejadian. Syarat: maks 2 kali.

> Grup tetangga kurang satu orang untuk main futsal nanti malam. Patungan lapangan Rp25.000.

- **Ikut main**: uang -25.000, tenaga -14, mental +8, hubungan +4
- **Datang jadi penonton**: tenaga -3, mental +4, hubungan +2
- **Istirahat di rumah**: tenaga +4, mental -1, hubungan -2

### `neighbor_moving`

Kejadian. Syarat: maks 1 kali.

> Tetangga sebelah pindahan dan mengangkat lemari sendirian.

- **Bantu sampai selesai**: tenaga -14, mental +3, hubungan +6
- **Bantu angkat lemarinya saja**: tenaga -6, mental +1, hubungan +3
- **Pura-pura tidak lihat**: mental -3, hubungan -5

### `neighborhood_dues`

Kejadian. Syarat: maks 2 kali.

> Ketua RT menagih iuran kebersihan Rp20.000.

- **Bayar sekarang**: uang -20.000, hubungan +2
- **Minta waktu minggu depan**: mental -2, hubungan -5

### `friend_laid_off`

Kejadian. Syarat: maks 1 kali.

> Teman dekatmu baru kena PHK dan ingin cerita malam ini.

- **Temani sambil traktir makan Rp40.000**: uang -40.000, tenaga -6, mental +1, hubungan +7
- **Dengarkan lewat telepon**: tenaga -5, mental -2, hubungan +4
- **Bilang sedang capek**: tenaga +2, mental -3, hubungan -8

### `school_reunion`

Kejadian. Syarat: maks 1 kali.

> Grup sekolah mengadakan reuni. Iurannya Rp150.000 per orang.

- **Bayar dan ikut penuh**: uang -150.000, tenaga -6, mental +8, hubungan +6
- **Mampir sebentar, bayar minum saja**: uang -30.000, tenaga -5, mental +4, hubungan +3
- **Lihat fotonya dari rumah**: mental -5, hubungan -3

### `mother_roof_leak`

Kejadian, Ibu. Syarat: maks 1 kali.

> Ibu menelepon. Atap rumah bocor dan tukang minta uang muka Rp150.000.

- **Kirim Rp150.000**: uang -150.000, mental +1, hubungan +8
- **Kirim Rp50.000 dulu**: uang -50.000, mental -2, hubungan +2
- **Minta maaf, belum bisa kirim**: mental -6, hubungan -10

### `neighbor_donation`

Kejadian. Syarat: maks 1 kali.

> Warga mengumpulkan uang untuk tetangga yang sedang dirawat di rumah sakit.

- **Ikut Rp30.000**: uang -30.000, mental +2, hubungan +4
- **Ikut Rp10.000**: uang -10.000, mental +1, hubungan +1
- **Titip salam saja**: mental -2, hubungan -3

### `landlady_soup`

Kejadian, Bu Ratmi. Syarat: maks 2 kali, level 1 dan 2.

> Bu Ratmi memasak sayur asem kebanyakan dan mengetuk pintu kamarmu.

- **Terima dan makan bersama**: tenaga +6, mental +3, hubungan +3
- **Terima, lalu bantu angkat galonnya**: tenaga +2, mental +2, hubungan +6
