# Review konten: kartu yang bereaksi ke pemain

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 17 kartu yang hanya muncul karena keadaan atau pilihan pemain sebelumnya. File: `assets/data/events/common/reactions.json`. Semua angka masih `[TUNING]`.

## Yang perlu diputuskan

1. Setujui atau ubah semua kartu di bawah, termasuk teksnya.
2. `betting_noticed` membuat Bayu tahu pemain berjudi. Kalimatnya tidak menghakimi. Sudah pas?

## Ringkasan

| Kartu | Level | Muncul karena |
|---|---|---|
| `wrong_change` | level 1 | tenaga maksimal 35, maks 2 kali |
| `crooked_seams` | level 2 | tenaga maksimal 35, maks 2 kali |
| `swapped_parcels` | level 3 | tenaga maksimal 35, maks 2 kali |
| `kinan_asks` | level 3 | mental maksimal 40, maks 2 kali |
| `fresh_morning` | semua level | tenaga minimal 75, maks 3 kali |
| `mother_hears_it` | semua level | mental maksimal 42, maks 2 kali |
| `bayu_pays_coffee` | semua level | hubungan minimal 68, uang maksimal 600.000, maks 2 kali |
| `left_out` | semua level | hubungan maksimal 38, maks 2 kali |
| `pounding_head` | semua level | tenaga maksimal 25, maks 2 kali |
| `comfort_cart` | semua level | mental maksimal 42, uang minimal 150.000, maks 2 kali |
| `betting_noticed` | semua level | pernah memasang taruhan, maks 1 kali |
| `friend_new_job` | semua level | mulai hari 10, pernah menemani teman yang kena PHK, maks 1 kali |
| `neighbor_returns_favor` | semua level | mulai hari 9, pernah membantu tetangga pindah, maks 1 kali |
| `sister_sends_food` | semua level | mulai hari 8, pernah memberi pinjaman ke kakak, maks 1 kali |
| `shift_repaid` | level 1 | pernah mengambil sif teman, maks 1 kali |
| `roommate_cooks` | level 2 | pernah merawat teman sekamar, maks 1 kali |
| `bayu_keeps_distance` | semua level | mulai hari 6, pernah menolak pinjaman Bayu, maks 1 kali |

## Kartu

### `wrong_change`

Siang. Syarat: tenaga maksimal 35, maks 2 kali.

> Matamu tinggal setengah. Kembalian pelanggan tadi kelebihan Rp40.000, dan orangnya sudah di pintu.

- **Kejar sampai ke parkiran**: tenaga -9, mental -2
- **Ganti dari uangmu**: uang -40.000, mental -2
- **Lapor ke Pak Hendra**: mental -3, hubungan -5

### `crooked_seams`

Siang. Syarat: tenaga maksimal 35, maks 2 kali.

> Dua puluh potong jahitanmu miring. Semuanya harus dibongkar sebelum sif selesai.

- **Bongkar sendiri sampai malam**: tenaga -11, mental -3
- **Minta bantuan teman semeja**: tenaga -3, hubungan -6
- **Minta jatah harian dipotong Rp35.000**: uang -35.000, mental -2

### `swapped_parcels`

Siang. Syarat: tenaga maksimal 35, maks 2 kali.

> Kamu mengantuk dan menukar dua paket. Kedua penerimanya sudah menelepon.

- **Putar balik sekarang juga**: uang -10.000, tenaga -10
- **Minta kurir lain mengambilkan**: mental -1, hubungan -6
- **Antar besok pagi, siap dimarahi**: mental -7

### `kinan_asks`

Kejadian, Kinan. Syarat: mental maksimal 40, maks 2 kali.

> "Ayah marah, ya?" tanya Kinan. Sejak pulang tadi kamu belum bicara apa-apa.

- **Duduk di lantai dan main sebentar**: tenaga -8, mental +7, hubungan +4
- **Bilang Ayah cuma capek**: mental -2, hubungan -2
- **Belikan es krim di warung depan**: uang -10.000, mental +4, hubungan +2

### `fresh_morning`

Kejadian. Syarat: tenaga minimal 75, maks 3 kali.

> Badanmu segar hari ini. Sore masih panjang, dan tidak ada yang menunggu.

- **Bantu warung sebelah, dapat Rp35.000**: uang +35.000, tenaga -13
- **Rapikan semua yang tertunda**: tenaga -9, mental +6
- **Mampir ke rumah teman**: tenaga -6, mental +2, hubungan +6

### `mother_hears_it`

Malam, Ibu. Syarat: mental maksimal 42, maks 2 kali.

> "Suaramu beda," kata Ibu di telepon. "Kamu makan, kan?"

- **Ceritakan yang sebenarnya**: tenaga -4, mental +8, hubungan +4
- **Bilang semuanya baik**: mental -4, hubungan -1
- **Alihkan ke kabar tetangga**: tenaga -1, mental +2

### `bayu_pays_coffee`

Kejadian, Bayu. Syarat: hubungan minimal 68, uang maksimal 600.000, maks 2 kali.

> Bayu menaruh dua gelas kopi di meja. "Kali ini aku yang bayar," katanya.

- **Duduk dan ngobrol sampai malam**: tenaga -7, mental +8, hubungan +3
- **Minum cepat, lalu pulang istirahat**: tenaga +3, mental +2
- **Balas dengan gorengan**: uang -10.000, tenaga -2, mental +6, hubungan +5

### `left_out`

Siang. Syarat: hubungan maksimal 38, maks 2 kali.

> Teman-teman kerja sudah makan siang di luar. Tidak ada yang memberi tahu kamu.

- **Susul mereka dan ikut patungan**: uang -20.000, mental -1, hubungan +7
- **Makan sendiri di belakang**: tenaga +3, mental -4
- **Tanya baik-baik ke salah satunya**: tenaga -2, mental -5, hubungan +4

### `pounding_head`

Malam. Syarat: tenaga maksimal 25, maks 2 kali.

> Kepalamu berdenyut sejak sore. Kalender di dinding terasa jauh sekali.

- **Minum obat, lalu tidur**: uang -7.000, tenaga +9
- **Matikan lampu, batalkan semua janji**: tenaga +12, hubungan -5
- **Selesaikan cucian dulu**: tenaga -6, mental +4

### `comfort_cart`

Malam. Syarat: mental maksimal 42, uang minimal 150.000, maks 2 kali.

> Hari yang berat. Tanpa sadar kamu sudah mengisi keranjang belanja Rp90.000.

- **Bayar saja**: uang -90.000, mental +10
- **Kosongkan keranjangnya**: mental -3
- **Beli satu yang paling kecil**: uang -20.000, mental +4

### `betting_noticed`

Kejadian, Bayu. Syarat: pernah memasang taruhan, maks 1 kali.

> Layar HP-mu menyala di meja. Bayu membaca nama situs itu keras-keras, lalu diam.

- **Ceritakan berapa yang sudah hilang**: mental -9, hubungan +4
- **Bilang itu cuma iklan**: mental -4, hubungan -9
- **Balikkan HP dan pulang**: tenaga -3, mental -6, hubungan -5

### `friend_new_job`

Kejadian. Syarat: mulai hari 10, pernah menemani teman yang kena PHK, maks 1 kali.

> Teman yang dulu kena PHK sudah bekerja lagi. Ia masih ingat malam kamu mendengarkannya.

- **Terima ajakan makannya**: tenaga -4, mental +6, hubungan +5
- **Terima titipan kerja lepas Rp85.000**: uang +85.000, tenaga -15, hubungan +2
- **Minta ia menabung dulu saja**: mental +4, hubungan +3

### `neighbor_returns_favor`

Kejadian. Syarat: mulai hari 9, pernah membantu tetangga pindah, maks 1 kali.

> Tetangga yang dulu kamu bantu pindahan datang membawa kipas dan rak bekas.

- **Pakai sendiri di kamar**: tenaga +5, mental +5
- **Jual lagi, dapat Rp60.000**: uang +60.000, tenaga -4, hubungan -5
- **Berikan ke tetangga yang lebih butuh**: mental +3, hubungan +7

### `sister_sends_food`

Kejadian, Mbak Tari. Syarat: mulai hari 8, pernah memberi pinjaman ke kakak, maks 1 kali.

> Kiriman dari Mbak Tari: lauk kering satu toples dan secarik kertas. "Ganti bunga pinjaman," tulisnya.

- **Irit lauk seminggu, hemat Rp45.000**: uang +45.000, mental +1
- **Bagi dengan orang sekitar**: tenaga +4, mental +3, hubungan +6
- **Telepon dan ketawa bareng**: tenaga -3, mental +6, hubungan +3

### `shift_repaid`

Siang. Syarat: pernah mengambil sif teman, maks 1 kali.

> "Giliranku," kata teman yang sifnya dulu kamu ambil. Ia menawarkan menggantikanmu hari ini.

- **Pulang dan tidur**: tenaga +18, mental +2
- **Tetap kerja, minta gantinya lain kali**: mental +1, hubungan +5
- **Pakai waktunya untuk kerja lepas**: uang +55.000, tenaga -8

### `roommate_cooks`

Kejadian. Syarat: pernah merawat teman sekamar, maks 1 kali.

> Teman kamar sebelah sudah sehat. Ia mengetuk pintumu membawa nasi, telur balado, dan gosip pabrik.

- **Makan bareng sampai larut**: tenaga -2, mental +7, hubungan +5
- **Simpan untuk besok, hemat Rp20.000**: uang +20.000, tenaga +3, hubungan -1
- **Ajak penghuni lain sekalian**: tenaga -5, mental +4, hubungan +9

### `bayu_keeps_distance`

Kejadian. Syarat: mulai hari 6, pernah menolak pinjaman Bayu, maks 1 kali.

> Bayu pergi menonton bola dengan yang lain. Kamu tahu dari fotonya.

- **Kirim pesan duluan**: mental -1, hubungan +5
- **Datang membawa kacang rebus**: uang -15.000, tenaga -5, mental +3, hubungan +9
- **Biarkan dulu**: mental -4
