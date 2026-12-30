# Review konten: cerita panjang dan krisis baru

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Kelompok ini berisi 35 kartu: satu cerita panjang untuk setiap tokoh, dan dua krisis baru untuk setiap level. File: `assets/data/events/level_1/stories.json`, `level_2/stories.json`, dan `level_3/stories.json`. Semua angka masih `[TUNING]`.

Cerita panjang mulai di hari 3 sampai 5 dan selalu muncul. Akhirnya mengikuti pilihan pemain. Krisis mulai di hari 8 sampai 10. Setiap ronde mendapat satu dari tiga krisis secara acak.

## Yang perlu diputuskan

1. Setujui atau ubah semua kartu di bawah, termasuk teksnya.
2. Di cerita Bu Sumi, rumahnya bisa kosong tanpa penjelasan (`grandmother_door`). Terlalu berat, atau pas?
3. Kerugian terbesar per krisis baru ada di pilihan termahal di bawah. Terasa pas?

## Level 1: anak kucing

### `kitten_on_porch`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Anak kucing kurus tidur di atas sandalmu. Sudah dua malam ia di sana.

- **Beri makan sisa ikan**: uang -4.000, mental +3, lalu `kitten_waits` 3 hari kemudian
- **Angkat pelan, ambil sandalnya**: mental -2, lalu `kitten_in_rain` 3 hari kemudian

### `kitten_waits`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Anak kucing itu sekarang menunggumu pulang di depan pagar kos.

- **Beli sekantong makanan kucing**: uang -28.000, mental +6, lalu `kitten_sick` 5 hari kemudian
- **Titip sisa makan ke Bu Ratmi**: mental +2, hubungan +2, lalu `kitten_adopted` 7 hari kemudian

### `kitten_in_rain`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Hujan deras sejak magrib. Ada suara kecil dari bawah motor di halaman.

- **Bawa masuk dan keringkan**: tenaga -6, mental +4, lalu `kitten_sick` 4 hari kemudian
- **Bangunkan Bu Ratmi, minta kardus**: tenaga -2, hubungan -2, lalu `kitten_adopted` 6 hari kemudian
- **Tutup jendela**: mental -5, lalu `kitten_gone` 3 hari kemudian

### `kitten_sick`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kucing itu tidak mau makan sejak kemarin. Klinik hewan minta Rp90.000.

- **Bawa ke klinik**: uang -90.000, mental +3, lalu `kitten_stays` 5 hari kemudian
- **Suapi sendiri semalaman**: tenaga -16, lalu `kitten_stays` 5 hari kemudian
- **Titipkan ke Bu Ratmi saja**: mental -4, hubungan -1, lalu `kitten_adopted` 4 hari kemudian

### `kitten_stays`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kucing itu sembuh dan tidur di bantalmu. Anak-anak kos memanggilnya Receh.

- **Belikan kalung kecil**: uang -15.000, mental +10, hubungan +1
- **Biarkan ia pindah-pindah kamar**: mental +6, hubungan +5

### `kitten_adopted`

Kejadian, Bu Ratmi. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kucing itu tinggal di dapur Bu Ratmi sekarang. Badannya bulat, dan ia galak ke semua tamu kecuali kamu.

- **Mampir setiap sore**: tenaga -3, mental +6, hubungan +3
- **Titip uang makannya Rp10.000**: uang -10.000, mental +3, hubungan +6

### `kitten_gone`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Sandalmu kosong pagi ini. Kata anak kos, kucing itu sudah dua hari tidak kelihatan.

- **Cari ke gang sebelah**: tenaga -8, mental +2, hubungan +1
- **Taruh mangkuk air di teras**: mental -2

## Level 1: krisis stok toko

### `stock_gap`

Kejadian, Pak Hendra. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Selisih stok bulan ini besar. Pak Hendra meminta semua kasir mengecek catatannya sendiri.

- **Periksa catatanmu malam ini**: tenaga -9, lalu `stock_loss_cleared` 5 hari kemudian
- **Percaya semuanya beres**: mental +1, lalu `stock_loss_shared` 5 hari kemudian

### `stock_loss_shared`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Hasil hitung stok toko".

> Barang yang hilang ditanggung semua karyawan. Bagianmu Rp240.000.

- **Bayar penuh hari ini**: uang -240.000, mental -2
- **Ganti dengan lembur seminggu**: uang -90.000, tenaga -26, mental -4
- **Protes bersama karyawan lain**: uang -150.000, tenaga -5, mental -3, hubungan -8

### `stock_loss_cleared`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Hasil hitung stok toko".

> Catatanmu lengkap, jadi kamu cuma ikut iuran Rp60.000. Teman di kasir sebelah kena paling besar.

- **Bayar bagianmu**: uang -60.000, mental +1
- **Tambah Rp50.000 untuk temanmu**: uang -110.000, mental +4, hubungan +9
- **Bantu ia menelusuri catatannya**: uang -60.000, tenaga -14, hubungan +7

## Level 1: krisis demam berdarah

### `mosquito_season`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Tiga penghuni kos kena demam berdarah minggu ini. Bak mandi belakang penuh jentik.

- **Kuras bak dan beli losion**: uang -20.000, tenaga -10, hubungan +2, lalu `dengue_mild` 6 hari kemudian
- **Nanti juga ada yang membersihkan**: mental +1, lalu `dengue_admitted` 6 hari kemudian

### `dengue_admitted`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kamu dirawat tiga hari. Obat dan biaya yang tidak ditanggung Rp260.000.

- **Rawat sampai benar-benar pulih**: uang -260.000, tenaga +14, mental -3
- **Pulang lebih cepat, rawat jalan**: uang -140.000, tenaga -24, mental -5
- **Minta Ibu datang menjaga**: uang -190.000, tenaga +2, mental +3, hubungan -7

### `dengue_mild`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kamu ikut demam, tapi ketahuan sejak hari pertama. Obat dan jus jambu Rp70.000.

- **Istirahat dua hari**: uang -90.000, tenaga +10, mental +1
- **Minum obat, tetap masuk kerja**: uang -70.000, tenaga -14

## Level 2: adik Sri mau berhenti sekolah

### `brother_wants_work`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Adikmu mengirim pesan: mau berhenti sekolah dan ikut kerja di pabrikmu.

- **Telepon dan dengarkan alasannya**: tenaga -6, hubungan +3, lalu `brother_reason` 3 hari kemudian
- **Suruh ia tetap sekolah, titik**: mental +1, hubungan -5, lalu `brother_silent` 4 hari kemudian

### `brother_reason`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Ternyata ia malu. Sepatunya jebol, dan buku paketnya masih pinjam.

- **Kirim Rp120.000 untuk sepatu dan buku**: uang -120.000, mental +4, hubungan +5, lalu `brother_report_card` 9 hari kemudian
- **Bantu ia mengurus beasiswa sekolah**: tenaga -13, mental +1, hubungan +3, lalu `brother_report_card` 9 hari kemudian
- **Minta ia bertahan sampai bulan depan**: mental -3, hubungan -4, lalu `brother_arrives` 7 hari kemudian

### `brother_silent`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kata Ibu, adikmu sudah dua hari tidak masuk sekolah.

- **Pulang akhir pekan ini**: uang -160.000, tenaga -9, mental +2, hubungan +9, lalu `brother_report_card` 9 hari kemudian
- **Minta Bapak yang bicara**: mental -3, hubungan -1, lalu `brother_arrives` 6 hari kemudian
- **Kirim pesan panjang, minta maaf**: tenaga -4, mental -2, hubungan +3, lalu `brother_report_card` 10 hari kemudian

### `brother_report_card`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Pembagian rapor adik".

> Adikmu mengirim foto rapor. Di pojoknya ia menulis: peringkat sebelas, jangan ketawa.

- **Telepon dan tetap ketawa**: tenaga -3, mental +9, hubungan +5
- **Kirim Rp30.000 untuk jajan**: uang -30.000, mental +7, hubungan +8

### `brother_arrives`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Adikmu berdiri di depan kos membawa ransel. Katanya cuma mau lihat-lihat pabrik.

- **Ajak keliling pabrik, belikan tiket pulang**: uang -80.000, tenaga -6, mental +5, hubungan +7
- **Biarkan ia menginap seminggu**: uang -60.000, tenaga -9, mental +2, hubungan +4
- **Suruh pulang malam ini juga**: mental -7, hubungan -10

## Level 2: krisis gagal panen

### `yellow_rice_field`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Ibu mengirim foto sawah. Padinya menguning sebelum waktunya.

- **Hubungi sepupu yang paham hama**: tenaga -7, lalu `harvest_half` 5 hari kemudian
- **Kirim Rp50.000 untuk pupuk**: uang -50.000, hubungan +3, lalu `harvest_half` 6 hari kemudian
- **Tunggu hujan turun**: mental -1, lalu `harvest_failed` 6 hari kemudian

### `harvest_failed`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Hasil panen di kampung".

> Panen gagal. Keluarga butuh Rp350.000 untuk beras dan bibit baru.

- **Kirim semuanya**: uang -350.000, mental -2, hubungan +9
- **Kirim Rp200.000, sisanya dari koperasi desa**: uang -200.000, mental -5, hubungan -1
- **Ambil jahitan borongan seminggu**: uang -170.000, tenaga -28, mental -4, hubungan +5

### `harvest_half`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Hasil panen di kampung".

> Separuh panen selamat. Keluarga tinggal butuh Rp130.000 untuk bibit.

- **Kirim Rp130.000**: uang -130.000, mental +2, hubungan +6
- **Bagi dua dengan Mbak Tari**: uang -65.000, mental -1
- **Minta Bapak menjual gabah dulu**: mental -3, hubungan -7

## Level 2: krisis nikahan sepupu

### `cousin_wedding_talk`

Kejadian, Ibu. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Sepupumu menikah bulan ini. Kata Ibu, keluarga sudah menghitung sumbanganmu.

- **Tanya hitungannya sekarang**: mental -1, hubungan -2, lalu `wedding_share_agreed` 5 hari kemudian
- **Iyakan saja dulu**: hubungan +3, lalu `wedding_share_big` 6 hari kemudian

### `wedding_share_big`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Sumbangan nikahan sepupu".

> Namamu tertulis Rp350.000 di buku sumbangan keluarga. Semua orang sudah melihatnya.

- **Bayar sesuai buku**: uang -350.000, mental -5, hubungan +8
- **Beri Rp150.000 dan bantu di dapur**: uang -190.000, tenaga -22, hubungan +1
- **Bilang terus terang tidak sanggup**: uang -60.000, mental -6, hubungan -15

### `wedding_share_agreed`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Seragam nikahan sepupu".

> Keluarga setuju sumbanganmu berupa seragam penerima tamu. Kainnya kamu yang beli.

- **Jahit sendiri tiga malam**: uang -50.000, tenaga -22, mental +3, hubungan +7
- **Beli yang sudah jadi**: uang -150.000, hubungan +5
- **Jahit dua potong, sisanya sewa**: uang -95.000, tenaga -10, mental +1, hubungan +3

## Level 3: Bu Sumi

### `grandmother_porch`

Siang. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bu Sumi di ujung rute selalu memintamu duduk sebentar setiap paketnya datang.

- **Duduk sepuluh menit, bonus hari ini lewat**: uang -10.000, mental +5, hubungan +1, lalu `grandmother_medicine` 4 hari kemudian
- **Minta tanda tangan, lanjut jalan**: mental -2, lalu `grandmother_parcels` 5 hari kemudian

### `grandmother_medicine`

Siang. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Bu Sumi menitip obat tensi. Uangnya menyusul, katanya.

- **Belikan Rp35.000**: uang -35.000, mental +3, lalu `grandmother_son` 8 hari kemudian
- **Antar resepnya ke puskesmas**: tenaga -13, mental +2, lalu `grandmother_son` 8 hari kemudian
- **Bilang tidak searah**: mental -4, lalu `grandmother_door` 6 hari kemudian

### `grandmother_parcels`

Siang. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Paket Bu Sumi menumpuk di teras. Kata tetangganya, ia jatuh di kamar mandi kemarin.

- **Jenguk sepulang kerja**: tenaga -10, mental +3, hubungan -3, lalu `grandmother_son` 7 hari kemudian
- **Titip paketnya ke tetangga**: mental -4, lalu `grandmother_door` 5 hari kemudian

### `grandmother_son`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Anak Bu Sumi pulang dari luar kota dan mencarimu. Ia menyodorkan amplop berisi Rp100.000.

- **Terima amplopnya**: uang +100.000, mental +3
- **Ambil separuh, sisanya untuk obat Bu Sumi**: uang +50.000, mental +8, hubungan +2
- **Tolak, minta doanya saja**: mental +9, hubungan +4

### `grandmother_door`

Siang. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Rumah Bu Sumi terkunci. Kata tetangga, anaknya menjemputnya ke luar kota kemarin.

- **Titip salam lewat tetangga**: tenaga -4, mental +2
- **Lanjut ke paket berikutnya**: mental -5

## Level 3: krisis pemeriksaan motor

### `bike_inspection_notice`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Kantor akan mengecek motor semua kurir. Yang tidak lolos tidak boleh jalan.

- **Cek ke bengkel sekarang, Rp45.000**: uang -45.000, tenaga -4, lalu `bike_inspection_passed` 5 hari kemudian
- **Pinjam kunci pas, cek sendiri**: tenaga -12, lalu `bike_inspection_passed` 6 hari kemudian
- **Tunggu jadwalnya**: mental +1, lalu `bike_inspection_failed` 6 hari kemudian

### `bike_inspection_failed`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Cek kelayakan motor".

> Motormu tidak lolos. Ban dan rem harus diganti, Rp310.000, sebelum boleh jalan lagi.

- **Ganti semuanya di bengkel**: uang -310.000, mental +1
- **Cari suku cadang bekas**: uang -180.000, tenaga -22, mental -3
- **Sewa motor teman sampai gajian**: uang -150.000, mental -4, hubungan -11

### `bike_inspection_passed`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Cek kelayakan motor".

> Motormu hampir lolos. Tinggal ganti kampas rem, Rp120.000.

- **Ganti di bengkel kantor**: uang -120.000, mental +3
- **Pasang sendiri di rumah**: uang -65.000, tenaga -12, mental +2
- **Tunda dulu, jalan pelan-pelan**: tenaga -9, mental -4

## Level 3: krisis paket hilang

### `missing_parcel`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Satu paket kemarin tidak ada tanda terimanya. Kamu ingat memegangnya di rute terakhir.

- **Telusuri ulang malam ini**: tenaga -14, hubungan -3, lalu `parcel_found` 2 hari kemudian
- **Tanya di grup kurir**: tenaga -2, hubungan -2, lalu `parcel_found` 4 hari kemudian
- **Laporkan besok saja**: mental -2, lalu `parcel_charged` 6 hari kemudian

### `parcel_charged`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan, tampil di kalender sebagai "Keputusan paket hilang".

> Paket itu berisi HP. Kantor menagih Rp320.000 ke kurirnya.

- **Bayar supaya selesai**: uang -320.000, mental -2
- **Ajukan keberatan dengan catatan rute**: uang -170.000, tenaga -14, mental -8
- **Bayar dengan antaran malam seminggu**: uang -160.000, tenaga -22, hubungan -9

### `parcel_found`

Kejadian. Syarat: hanya lewat jadwal atau kejadian lanjutan.

> Paketnya ada di rumah bernomor mirip, tapi kotaknya sudah penyok.

- **Ganti kemasannya Rp90.000**: uang -90.000, mental +4
- **Antar apa adanya dan minta maaf**: tenaga -3, mental -6
- **Beri potongan dari kantongmu**: uang -140.000, mental +3, hubungan +3
