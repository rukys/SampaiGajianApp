# Review konten: cerita dan akibat

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 14 kartu untuk semua level: cerita pinjaman Bayu, dan kartu yang muncul karena status pemain rendah atau tinggi. File: `assets/data/events/common/stories.json`.

## Yang perlu diputuskan

1. Setujui atau ubah semua kartu di bawah, termasuk teksnya.
2. Bayu selalu mengembalikan uangnya, sebagian atau penuh. Setuju, atau perlu akhir di mana uangnya hilang?

## Kartu

### `bayu_borrows`

Kejadian, Bayu. Syarat: hari 3 sampai 16, uang minimal 300.000, maks 1 kali.

> Bayu mau pinjam Rp150.000. Katanya minggu depan dikembalikan.

- **Pinjamkan Rp150.000**: uang -150.000, hubungan +6, lalu `bayu_avoids` 6 hari kemudian
- **Pinjamkan Rp50.000 saja**: uang -50.000, hubungan +2, lalu `bayu_returns_early` 5 hari kemudian
- **Bilang kamu juga sedang seret**: mental -1, hubungan -5

### `bayu_avoids`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Sudah seminggu. Pesanmu ke Bayu dibaca, tapi tidak dibalas.

- **Datangi kosnya sore ini**: tenaga -7, mental -2, lalu `bayu_pays_part` 2 hari kemudian
- **Tunggu saja kabarnya**: mental -5, lalu `bayu_apologizes` 5 hari kemudian

### `bayu_pays_part`

Kejadian, Bayu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bayu membuka pintu sambil minta maaf. Uangnya baru ada Rp100.000.

- **Terima dulu, sisanya bulan depan**: uang +100.000, mental +1, hubungan +4
- **Minta semuanya hari ini**: uang +150.000, mental -4, hubungan -12

### `bayu_apologizes`

Kejadian, Bayu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bayu datang membawa martabak dan Rp150.000. Ternyata gajinya telat, dan ia malu mengabari.

- **Makan martabaknya bareng**: uang +150.000, tenaga -2, mental +6, hubungan +6
- **Terima uangnya, lalu pamit**: uang +150.000, hubungan -3

### `bayu_returns_early`

Kejadian, Bayu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bayu mengembalikan Rp50.000 lebih cepat dari janjinya, plus sebungkus gorengan.

- **Ajak dia duduk sebentar**: uang +50.000, tenaga -2, mental +4, hubungan +4
- **Simpan uangnya, bawa pulang gorengannya**: uang +50.000, tenaga +2, mental +2

### `dozing_at_work`

Siang. Syarat: tenaga maksimal 35, maks 3 kali.

> Matamu berat sejak pagi. Tanganmu hampir salah menghitung untuk ketiga kalinya.

- **Minta istirahat sepuluh menit**: tenaga +9, hubungan -3
- **Seduh kopi sachet, lalu lanjut**: uang -3.000, tenaga +5, mental -3
- **Tahan sampai jam pulang**: tenaga -6, hubungan +1

### `friend_notices`

Kejadian, Bayu. Syarat: mental maksimal 42, maks 2 kali.

> "Kamu kelihatan capek banget akhir-akhir ini," kata Bayu. "Mau cerita?"

- **Cerita sambil jalan kaki**: tenaga -3, mental +11, hubungan +5
- **Bilang tidak apa-apa**: mental -3, hubungan -3
- **Ajak makan gorengan, bahas yang lain**: uang -8.000, mental +5, hubungan +2

### `snapped_on_phone`

Kejadian. Syarat: mental maksimal 32, maks 2 kali.

> Kamu membentak Mbak Tari di telepon karena hal kecil. Setelah itu sunyi.

- **Telepon balik dan minta maaf**: tenaga -3, mental +5, hubungan +4
- **Biarkan reda sendiri**: mental -1, hubungan -9

### `quiet_weekend`

Kejadian. Syarat: hubungan maksimal 38, maks 2 kali.

> Akhir pekan ini tidak ada satu pun pesan masuk.

- **Hubungi Bayu duluan, ajak ngopi**: uang -10.000, tenaga -2, mental +5, hubungan +9
- **Nonton sendirian di kamar**: tenaga +5, mental -3

### `neighbor_extra_food`

Kejadian, Bu Ratmi. Syarat: hubungan minimal 75, maks 2 kali.

> Bu Ratmi mengetuk pintu. Masaknya kebanyakan, katanya.

- **Terima dan makan selagi hangat**: tenaga +7, mental +4
- **Terima, besok kembalikan wadahnya berisi kue**: uang -15.000, tenaga +7, mental +5, hubungan +4

### `good_day`

Siang. Syarat: tenaga minimal 45, mental minimal 70, maks 2 kali.

> Semua pekerjaan beres sebelum jam tiga. Jarang-jarang.

- **Pulang lebih awal**: tenaga +6, mental +4
- **Bantu teman yang belum selesai**: tenaga -5, mental +2, hubungan +6

### `shared_lunch`

Siang. Syarat: uang maksimal 120.000, maks 2 kali.

> Teman kerja menyodorkan separuh bekalnya tanpa bertanya apa-apa. Bekalnya sendiri tidak banyak.

- **Terima dan bilang terima kasih**: tenaga +8, mental -2, hubungan +2
- **Tolak, bilang sudah makan**: tenaga -6, mental +1

### `midmonth_sale`

Kejadian. Syarat: hari 13 sampai 18, maks 1 kali.

> Promo tengah bulan. Barang yang kamu incar sejak lama turun jadi Rp120.000.

- **Beli sekarang**: uang -120.000, mental +9
- **Masukkan keranjang, tutup aplikasinya**: mental -3
- **Jual barang lama dulu, baru beli**: uang -60.000, tenaga -7, mental +5

### `last_stretch`

Kejadian. Syarat: hari minimal 25, maks 1 kali.

> Sebentar lagi gajian. Teman-teman kerja patungan Rp10.000 untuk masak mi ramai-ramai.

- **Ikut patungan dan makan bareng**: uang -10.000, tenaga +4, mental +6, hubungan +5
- **Pulang dan hitung ulang sisa uang**: tenaga +2, mental +1, hubungan -1
