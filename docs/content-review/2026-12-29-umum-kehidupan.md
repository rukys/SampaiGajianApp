# Review konten: kesehatan dan kejadian sehari-hari

Tanggal: 29 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 14 kartu tentang cuaca, kesehatan, dan kejadian sehari-hari.

File: `assets/data/events/common/life.json`. Semua angka efek masih `[TUNING]`. Harga di kartu adalah perkiraan untuk permainan, bukan data resmi.

## Yang perlu diputuskan

1. Setujui atau ubah 14 kartu di bawah, termasuk teksnya.
2. `prize_phone_call` dan `wrong_transfer` adalah penipuan dan salah transfer, di luar lima godaan di PRD 6.3. Boleh dipakai?

## Kartu

### `rainy_morning`

Pagi. Syarat: maks 3 kali, level 1 dan 2.

> Hujan deras sejak subuh. Jam masuk kerja tidak ikut mundur.

- **Pesan mobil online**: uang -28.000, tenaga +1
- **Naik angkot sambil basah sedikit**: uang -6.000, tenaga -9, mental -2
- **Tunggu reda, datang terlambat**: tenaga +2, mental -3, hubungan -5

### `flooded_street`

Pagi. Syarat: mulai hari 5, maks 2 kali, level 1 dan 2.

> Jalan di depan gang tergenang setinggi betis.

- **Naik ojek lewat jalan memutar**: uang -22.000, tenaga -2
- **Gulung celana dan jalan terus**: tenaga -13, mental -3
- **Tunggu surut, masuk siang**: tenaga +1, mental -1, hubungan -6

### `mild_flu`

Kejadian. Syarat: maks 2 kali.

> Hidung mampet dan badan pegal sejak bangun tidur.

- **Beli obat dan vitamin**: uang -25.000, tenaga +6
- **Minum jahe hangat lalu tidur cepat**: uang -6.000, tenaga +4, hubungan -2
- **Biarkan, nanti juga sembuh**: tenaga -14, mental -3

### `toothache`

Kejadian. Syarat: paling lambat hari 20, maks 1 kali.

> Gigi gerahammu ngilu setiap kali minum dingin. Tambal di puskesmas Rp60.000.

- **Tambal sekarang**: uang -60.000, tenaga -3, mental +2
- **Beli obat pereda nyeri**: uang -10.000, mental -2, 8 hari lagi muncul `toothache_returns`
- **Tahan dulu**: tenaga -3, mental -7, 8 hari lagi muncul `toothache_returns`

### `toothache_returns`

Kejadian. Syarat: hanya lanjutan.

> Gigimu bengkak dan kamu susah makan. Dokter gigi menyebut biaya Rp200.000.

- **Rawat sampai selesai**: uang -200.000, tenaga -5, mental +2
- **Minum obat lagi**: uang -15.000, tenaga -14, mental -12

### `free_health_check`

Kejadian. Syarat: maks 1 kali.

> Puskesmas membuka cek kesehatan gratis sampai jam lima. Antreannya panjang.

- **Antre dan periksa**: tenaga -5, mental +5
- **Pulang saja**: tenaga +2, mental -1

### `afternoon_walk`

Kejadian. Syarat: maks 3 kali.

> Sore ini cerah. Lapangan dekat pasar ramai orang jalan-jalan.

- **Jalan santai keliling lapangan**: tenaga -5, mental +6, hubungan +1
- **Jajan sambil duduk-duduk**: uang -18.000, mental +7, hubungan +1
- **Rebahan di rumah**: tenaga +5, mental +1

### `messy_room`

Kejadian. Syarat: maks 2 kali.

> Kamar berantakan dan cucian menumpuk.

- **Bereskan sampai rapi**: tenaga -9, mental +6
- **Titip ke laundry kiloan**: uang -24.000, mental +4
- **Tunda ke minggu depan**: tenaga +1, mental -5

### `community_cleanup`

Kejadian. Syarat: maks 1 kali.

> Minggu pagi ada kerja bakti. Yang tidak datang diminta iuran Rp15.000.

- **Ikut kerja bakti**: tenaga -10, mental +2, hubungan +5
- **Bayar iurannya**: uang -15.000, tenaga +1, hubungan -1
- **Tidak ikut dua-duanya**: tenaga +2, mental -1, hubungan -7

### `lost_wallet`

Kejadian. Syarat: maks 1 kali.

> Dompetmu tidak ada di tas. Isinya Rp50.000, KTP, dan kartu ATM.

- **Urus semua surat yang hilang**: uang -75.000, tenaga -9, mental -6
- **Telusuri jalan yang tadi dilewati**: uang -50.000, tenaga -16, mental -3
- **Urus KTP dulu, sisanya menyusul**: uang -60.000, tenaga -5, mental -9

### `sleepless_worry`

Malam. Syarat: mental paling tinggi 50, maks 3 kali.

> Kamu susah tidur karena menghitung sisa uang sampai akhir bulan.

- **Catat pengeluaran di buku**: tenaga -9, mental +4
- **Tonton video sampai mengantuk**: tenaga -6, mental +2
- **Pejamkan mata saja**: tenaga +1, mental -5

### `prize_phone_call`

Kejadian. Syarat: uang minimal Rp250.000, maks 1 kali.

> Penelepon bilang kamu menang undian Rp10.000.000. Kamu diminta membacakan kode yang baru masuk ke HP.

- **Bacakan kodenya**: uang -250.000, mental -16
- **Tutup teleponnya**: tanpa efek

### `wrong_transfer`

Kejadian. Syarat: paling lambat hari 24, maks 1 kali.

> Ada Rp150.000 masuk ke rekeningmu dari nama yang tidak kamu kenal.

- **Lapor ke bank dan tunggu kabar**: tenaga -3, mental +1
- **Pakai uangnya**: uang +150.000, mental -2, 5 hari lagi muncul `wrong_transfer_claim`

### `wrong_transfer_claim`

Kejadian. Syarat: hanya lanjutan.

> Pihak bank menghubungimu. Pengirim Rp150.000 itu salah nomor rekening dan minta uangnya kembali.

- **Kembalikan hari ini**: uang -150.000, mental -5
- **Kembalikan dan minta maaf ke pengirimnya**: uang -150.000, tenaga -2, mental -1
