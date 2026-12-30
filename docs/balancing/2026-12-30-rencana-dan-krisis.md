# Balancing: rutinitas, kegiatan harian, dan krisis

Tanggal: 30 Desember 2026
Status: **angka sudah disetel lewat simulasi, menunggu uji main pemilik produk**

Dokumen ini menggantikan tabel hasil di `2026-12-29-balancing.md`. Target kesulitannya tidak berubah.

## Yang perlu diputuskan

1. Coba main setiap level, lalu isi `docs/playtests/2026-12-29-balancing.md`. Simulasi tidak bisa menilai apakah game terasa seru.
2. Keinginan di level 3 jarang tercapai: hanya 4% ronde pemain biasa. Tetap sesulit itu, atau harga kue diturunkan dari Rp200.000?
3. Pemain yang selalu meminjam mencapai keinginannya di 64 sampai 75% ronde, tetapi lebih dari 90% rondenya berakhir Terjerat Utang. Ini cocok dengan pesan game: barangnya dapat, utangnya tinggal. Setuju?
4. Pemain yang mengisi celengan setiap hari bisa membeli sepatu futsal di hari 6, lalu tidak punya keinginan lagi sampai hari 30. Dibiarkan sebagai hadiah untuk pemain yang fokus, atau harga dinaikkan, atau ditambah keinginan kedua?

## Target dan hasil

Ukuran utama adalah pemain biasa (`casual`): memilih dengan wajar, sering ragu, dan menolak godaan.

| Level | Target Aman | Aman | Pas-pasan | Terjerat Utang | Sisa uang (tengah) | Keinginan tercapai |
|---|---|---|---|---|---|---|
| 1 Dimas | 75 sampai 95% | 81,5% | 17% | 1,5% | Rp194.000 | 37% |
| 2 Sri | 50 sampai 80% | 67% | 26,5% | 6,5% | Rp146.000 | 12,5% |
| 3 Yoga | 15 sampai 40% | 35,5% | 47,5% | 16,5% | Rp73.000 | 4% |

Persen ending Aman untuk cara main lain:

| Cara main | Level 1 | Level 2 | Level 3 |
|---|---|---|---|
| Teliti (`balanced`) | 100% | 100% | 87,5% |
| Hemat, tapi menjaga status (`thrifty`) | 99,5% | 98% | 91,5% |
| Penasaran, kadang ambil godaan (`curious`) | 18% | 10% | 3,5% |
| Selalu judi (`always_gamble`) | 28,5% | 27% | 13,5% |
| Selalu ikut investasi (`always_invest`) | 51% | 67,5% | 42,5% |
| Selalu pinjam (`always_borrow`) | 0% | 0% | 0% |
| Boros (`spender`) | 0% | 0% | 0% |
| Hemat ekstrem (`frugal`) | 0% | 0% | 0% |

Setiap baris memakai 200 ronde per level. Selisih beberapa persen adalah variasi acak.

## Pengulangan kartu

| | Sebelum | Sekarang |
|---|---|---|
| Kartu per ronde (tengah) | Sekitar 167 | Sekitar 90 |
| Kartu berbeda per ronde (tengah) | Tidak dicatat | Sekitar 60 |

## Angka yang berubah

| Bagian | Lama | Baru | Alasan |
|---|---|---|---|
| Makan level 1 dan 2 | Kartu setiap pagi dan siang | Rutinitas: masak Rp25.000, warteg Rp39.500, mi instan Rp15.000 per hari | Kartu yang sama tidak muncul lagi setiap hari |
| Makan level 3 | Kartu setiap pagi dan siang | Rutinitas: lauk lengkap Rp56.500, tahu dan tempe Rp41.500, lauk matang Rp64.500 per hari | Sama |
| Transport | Kartu setiap pagi | Rutinitas dua mingguan, harga hampir sama | Sama |
| Iklan judi di media sosial | bobot 5 | bobot 11 | Kartu lebih sedikit, jadi iklannya jarang terpilih |
| Iklan judi larut malam | bobot 3 | bobot 9 | Sama |
| `lunch_group_order` | Tanpa batas | Maks 3 kali, efek dan dua pilihannya diubah | Makan siang sudah masuk rutinitas |
| `lunch_leftovers`, `late_scroll`, `night_snack` | Tanpa batas, tanpa batas, maks 5 | Maks 2, 5, dan 4 kali | Mengurangi pengulangan |
| Krisis tengah bulan | Tidak ada | Rp250.000, Rp400.000, Rp300.000 di pilihan termahal | Tengah bulan terasa datar |

## Yang diketahui belum ideal

- Pemain yang selalu judi lebih sering Aman daripada sebelumnya di level 1 dan 2 (sekitar 28%, dulu sekitar 15%). Kartu lebih sedikit, jadi kesempatan berjudi juga lebih sedikit. Nilai tengah sisa uang mereka tetap rendah: Rp21.000 di level 1, sedangkan pemain biasa Rp194.000.
- Pemain teliti hampir selalu Aman di level 1 dan 2.
