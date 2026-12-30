# Balancing: cerita panjang, tiga krisis, dan keinginan kedua

Tanggal: 30 Desember 2026
Status: **angka sudah disetel lewat simulasi, menunggu uji main pemilik produk**

Dokumen ini menggantikan tabel hasil di `2026-12-30-rencana-dan-krisis.md`. Target kesulitannya tidak berubah.

## Yang perlu diputuskan

1. Coba main setiap level. Simulasi tidak bisa menilai apakah game terasa seru.
2. Kue Kinan sekarang Rp150.000, tetapi pemain biasa di level 3 hanya mencapainya di 9,5% ronde. Pemain yang rajin menabung mencapainya di 52% ronde. Cukup, atau diturunkan lagi?

## Target dan hasil

Ukuran utama adalah pemain biasa (`casual`): memilih dengan wajar, sering ragu, dan menolak godaan.

| Level | Target Aman | Aman | Pas-pasan | Terjerat Utang | Sisa uang (tengah) | Keinginan pertama tercapai |
|---|---|---|---|---|---|---|
| 1 Dimas | 75 sampai 95% | 79% | 18% | 3% | Rp194.000 | 50% |
| 2 Sri | 50 sampai 80% | 63,5% | 34% | 2,5% | Rp140.000 | 18,5% |
| 3 Yoga | 15 sampai 40% | 38,5% | 42,5% | 18,5% | Rp71.000 | 9,5% |

Persen ending Aman untuk cara main lain:

| Cara main | Level 1 | Level 2 | Level 3 |
|---|---|---|---|
| Teliti (`balanced`) | 100% | 100% | 92% |
| Hemat, tapi menjaga status (`thrifty`) | 99,5% | 98% | 95% |
| Penasaran, kadang ambil godaan (`curious`) | 16% | 8,5% | 3% |
| Selalu judi (`always_gamble`), ronde yang sempat berjudi | 20,6% | 17,6% | 4,1% |
| Selalu ikut investasi (`always_invest`) | 64% | 69,5% | 38,5% |
| Selalu pinjam (`always_borrow`) | 0% | 0% | 0% |

Setiap baris memakai 200 ronde per level. Selisih beberapa persen adalah variasi acak.

## Angka yang berubah

| Bagian | Lama | Baru | Alasan |
|---|---|---|---|
| Iklan judi di grup | bobot 2 | bobot 4 | Jumlah kartu naik dari 141 ke 193, jadi iklannya jarang terpilih. Pemain yang selalu judi sempat Aman di 33,5% dan 38% ronde. |
| Iklan judi di media sosial | bobot 11 | bobot 16 | Sama. Iklan ini hanya muncul untuk pemain yang pernah bertaruh. |
| Iklan judi larut malam | bobot 9 | bobot 13 | Sama |
| Bensin Yoga | Rp13.000, 8.000, 5.000 per hari | Rp15.000, 10.000, 7.000 per hari | Level 3 sempat terlalu mudah (43,5% Aman) |
| Kue Kinan | Rp200.000 | Rp150.000 | Disetujui pemilik produk |
| Batas uji pemain yang selalu judi | 30% | 25% | Mengunci hasil di atas |

## Yang diketahui belum ideal

- Pemain teliti hampir selalu Aman di level 1 dan 2.
- Simulasi belum menghitung seberapa sering keinginan kedua tercapai.
