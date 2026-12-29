# Balancing: 3 level, 30 hari

Tanggal: 29 Desember 2026
Status: **angka sudah disetel lewat simulasi, menunggu uji main pemilik produk**

## Yang perlu diputuskan

1. Coba main setiap level, lalu isi `docs/playtests/2026-12-29-balancing.md`. Simulasi tidak bisa menilai apakah game terasa seru atau adil.
2. Setujui target kesulitan di bawah. Level 1 sengaja longgar, level 3 sengaja sempit.
3. Batas total utang untuk ending "Terjerat Utang" turun dari Rp1.500.000 ke Rp1.000.000. Akibatnya, satu pinjaman Cair Kilat yang belum lunas di hari 30 sudah memberi ending itu. Setuju?
4. Pemain biasa di simulasi tidak pernah meminjam. Mereka jatuh ke "Terjerat Utang" di level 3 hanya karena uang minus di hari 30 (keputusan PRD 20 nomor 5), dengan nilai tengah sekitar minus Rp85.000. Tetap begitu, atau perlu batas minus tertentu?

## Target dan hasil

Ukuran utama adalah pemain biasa (`casual`): memilih dengan wajar, sering ragu, dan menolak godaan.

| Level | Target Aman | Aman | Pas-pasan | Terjerat Utang | Sisa uang (tengah) |
|---|---|---|---|---|---|
| 1 Dimas | 75 sampai 95% | 86% | 13% | 2% | Rp226.000 |
| 2 Sri | 50 sampai 80% | 67% | 27% | 6% | Rp133.000 |
| 3 Yoga | 15 sampai 40% | 28% | 38% | 34% | Rp45.000 |

Persen ending Aman untuk cara main lain:

| Cara main | Level 1 | Level 2 | Level 3 | Sebelum disetel (1 / 2 / 3) |
|---|---|---|---|---|
| Teliti (`balanced`) | 99% | 99% | 95% | 100 / 99 / 70% |
| Hemat, tapi menjaga status (`thrifty`) | 97% | 82% | 16% | 98 / 87 / 5% |
| Biasa (`casual`) | 86% | 67% | 28% | 96 / 76 / 7% |
| Penasaran, kadang ambil godaan (`curious`) | 14% | 7% | 2% | 28 / 8 / 1% |
| Selalu judi (`always_gamble`) | 14% | 16% | 18% | 45 / 42 / 23% |
| Selalu ikut investasi (`always_invest`) | 60% | 70% | 57% | 71 / 77 / 40% |
| Selalu pinjam (`always_borrow`) | 1% | 0% | 0% | 1 / 0 / 0% |
| Boros (`spender`) | 0% | 0% | 0% | 0 / 0 / 0% |
| Hemat ekstrem (`frugal`) | 0% | 0% | 0% | 0 / 0 / 0% |

Hasil akhir memakai 500 ronde per baris dan level (seed 20001 sampai 20500). Angka "sebelum" memakai 300 ronde. Selisih beberapa persen adalah variasi acak.

Catatan untuk membaca tabel:

- **Judi.** Pemain yang selalu berjudi paling sering berakhir Habis Tenaga atau Terjerat Utang. Sekitar 1 dari 7 tetap Aman karena menang atau jarang ditawari.
- **Investasi bodong.** Hanya sekitar setengah ronde mendapat tawarannya. Dari ronde yang ikut, 25%, 40%, dan 18% berakhir Aman di level 1, 2, dan 3. Mereka kehilangan setoran, lalu hidup sangat teliti sampai akhir bulan.
- **Hemat ekstrem** berarti selalu memilih yang paling murah: tidak makan, jalan kaki, dan menolak semua orang. Cara ini tetap berakhir Habis Tenaga, di sekitar hari 6 sampai 9. Hemat yang masih menjaga status justru aman di level 1 dan 2.

## Angka yang berubah

| Bagian | Lama | Baru | Alasan |
|---|---|---|---|
| Nasi uduk, bubur, warteg, nasi kotak | Rp12.000, 10.000, 16.000, 25.000 | Rp15.000, 12.000, 20.000, 28.000 | Level 1 terlalu longgar, dan patokan makan BPS sekitar Rp41.700 per hari |
| Cari makan sendiri (`lunch_group_order`) | Rp14.000 | Rp16.000 | Sama |
| Ojek dan angkot Dimas | Rp18.000, 6.000 | Rp20.000, 8.000 | Level 1 terlalu longgar |
| Lembur, hitung stok, jaga Sabtu Dimas | Rp80.000, 75.000, 100.000 | Rp70.000, 65.000, 90.000 | Level 1 terlalu longgar |
| Lembur pabrik Sri | Rp75.000 | Rp80.000 | Mengimbangi harga makan yang naik |
| Bensin Yoga | Rp16.000, 9.000, 5.000 | Rp13.000, 8.000, 4.000 | Level 3 terlalu berat |
| Belanja lauk keluarga | Rp42.000, 24.000, 50.000 | Rp38.000, 20.000, 46.000 | Level 3 terlalu berat. Lauk lengkap ditambah makan siang menjadi Rp54.000, sama dengan patokan BPS untuk tiga orang |
| Sisa lauk keluarga | Rp15.000, 40.000 | Rp12.000, 36.000 | Sama |
| Bonus antar dan rute malam Yoga | Rp75.000, 70.000 | Rp90.000, 80.000 | Level 3 terlalu berat |
| Motor mogok | Rp230.000 | Rp200.000 | Sama |
| Susu Kinan | maks 4 kali | maks 3 kali | Sama |
| Melewatkan makan, memaksakan kerja saat sakit | Mental -3, -5, -12 | Mental -2, -3, -6 | Pemain hemat tumbang di hari ke-6, sebelum sempat mengubah cara main |
| Taruhan kecil setelah taruhan pertama | Peluang menang 55% | 35% | Kemenangan kecil hanya untuk umpan di awal (PRD 6.3) |
| Taruhan besar | Peluang menang 30% | 15% | 45% pemain yang selalu judi masih berakhir Aman |
| Iklan judi setelah pernah mencoba | bobot 2, malam bobot 1 dan maks 5 kali | bobot 5, malam bobot 3 dan maks 8 kali | Iklan makin sering muncul setelah mencoba (PRD 6.1) |
| Poin kecanduan per tambahan bobot iklan | 15 | 10 | Sama |
| Batas total utang | Rp1.500.000 | Rp1.000.000 | Dua pertiga pemain yang selalu meminjam masih mendapat ending Pas-pasan |
| Batas ekspresi tokoh | sakit 20, stres 30, senang 75 | sakit 30, stres 40, senang 80 | Wajah stres dan sakit hampir tidak pernah terlihat |

Teks kartu yang menyebut nominal sudah ikut diubah, dan dokumen review kartu di `docs/content-review/` sudah disamakan.

## Yang diketahui belum ideal

- Satu ronde berisi sekitar 167 kartu, atau 5 sampai 6 kartu per hari. Lama satu ronde perlu dirasakan di uji main.
- Strategi simulasi tidak melihat ke depan. Mereka tidak menghargai tabungan darurat atau servis motor, jadi hasil pemain sungguhan bisa lebih baik.
- Yoga tetap paling banyak berakhir minus. Dibanding ronde yang selamat, ronde yang minus lebih sedikit mengambil kerja tambahan dan lebih sering kena motor mogok karena servis ditunda.

## Mengulang simulasi

```
dart run tool/simulate.dart --level all --strategy all --runs 300
```

`test/tool/balancing_level_1_test.dart` sampai `balancing_level_3_test.dart` gagal jika perubahan konten membuat level keluar dari target.
