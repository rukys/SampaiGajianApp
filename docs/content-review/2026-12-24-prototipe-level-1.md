# Review konten: prototipe level 1

Tanggal: 24 Desember 2026
Status: **digantikan pada 29 Desember 2026** oleh `2026-12-29-level-1-dimas.md` dan empat file `2026-12-29-umum-*.md`. Tidak perlu disetujui lagi, disimpan sebagai catatan prototipe.

Kelompok ini adalah konten untuk prototipe tahap 2: level 1 (Dimas), 7 hari, 15 kartu kejadian, 4 status. Semua angka rupiah adalah **angka fiksi** dengan sumber `prototype_fiction` (`is_fiction: true`). Validator memberi peringatan di build dev dan menolak build rilis selama angka fiksi masih dipakai.

## Data level

| Hal | Nilai | Catatan |
|---|---|---|
| Tokoh | Dimas, pegawai toko | |
| Lama main | 7 hari (`days_per_run`) | Versi penuh 30 hari |
| Gaji | Rp2.100.000, masuk hari 1 | Fiksi |
| Biaya tetap hari 1 | Kos Rp900.000, listrik dan air Rp100.000, pulsa dan data Rp100.000 | Fiksi |
| Status awal | Uang Rp0, Tenaga 70, Suasana hati 60, Hubungan 60 | |
| Kejadian saat tenaga habis | `sick_day` | |

Ending (`endings.json`): Aman Sampai Gajian, Pas-pasan, Terjerat Utang, Habis Tenaga, Jauh dari Keluarga. Batas "hampir nol" Rp100.000, batas utang Rp1.500.000, telat bayar 3 hari dianggap utang macet.

Godaan (`temptations.json`):
- `fast_cash_loan` "Cair Kilat" (pinjol ilegal): pokok Rp1.000.000, potongan biaya Rp250.000, bunga Rp20.000 per hari, denda telat Rp50.000, tenor 3 hari.
- `pay_later_purchase` "NantiAja" (paylater): pokok Rp250.000, bunga Rp1.000 per hari, denda telat Rp5.000, tenor 4 hari.

Nama "Cair Kilat" dan "NantiAja" dibuat sendiri dan tidak meniru merek nyata.

## Kartu kejadian

### Umum (`events/common/daily.json`)

| id | Fase | Pilihan dan efek |
|---|---|---|
| `commute` | Pagi | Ojek online: uang -20.000. Angkot: uang -6.000, tenaga -5. Jalan kaki: tenaga -12, suasana hati -3 |
| `breakfast` | Pagi | Nasi uduk: uang -12.000, tenaga +8. Mi instan: uang -4.000, tenaga +4, suasana hati -2. Tahan lapar: tenaga -10, suasana hati -3 |
| `lunch` | Siang | Warteg: uang -18.000, tenaga +10, hubungan +2. Bekal: uang -8.000, tenaga +6, suasana hati -2. Lewati: tenaga -12, suasana hati -4 |
| `late_scroll` | Malam | Scroll lagi: suasana hati +4, tenaga -8. Tidur: tenaga +10 |
| `sick_day` | Pagi, hanya lanjutan saat tenaga habis | Klinik: uang -75.000, tenaga +40, suasana hati -3. Paksakan kerja: tenaga +12, suasana hati -12 |

### Level 1 (`events/level_1/prototype.json`)

| id | Fase | Syarat | Pilihan dan efek |
|---|---|---|---|
| `overtime_offer` | Siang | | Lembur: uang +120.000, tenaga -20, hubungan -4. Pulang: suasana hati +3 |
| `cafe_hangout` | Kejadian | | Ikut: uang -85.000, suasana hati +12, hubungan +6. Tolak: suasana hati -4, hubungan -5 |
| `shoe_flash_sale` | Kejadian | Maks 2 kali | Bayar: uang -250.000, suasana hati +10. Paylater: sama, ditambah utang NantiAja. Tutup: suasana hati -3 |
| `coworker_gift` | Kejadian | Maks 1 kali | Patungan: uang -50.000, hubungan +8. Ucapan saja: hubungan -6 |
| `mother_roof_leak` | Kejadian | Maks 2 kali | Kirim Rp150.000: hubungan +12. Belum bisa: hubungan -10, suasana hati -5 |
| `cracked_phone` | Kejadian | Maks 1 kali | Konter: uang -250.000, suasana hati +2. Paylater: sama, ditambah utang NantiAja. Biarkan: suasana hati -8 |
| `fast_loan_sms` | Kejadian | Uang paling banyak Rp300.000, maks 3 kali | Ajukan: pinjaman Cair Kilat. Hapus SMS: tanpa efek |
| `betting_group_ad` | Kejadian | Maks 2 kali, belum pernah coba | Coba sekali: uang +40.000, suasana hati +5, kecanduan judi +15, besok muncul `betting_deposit_request`. Keluar grup: tanpa efek |
| `betting_deposit_request` | Kejadian, hanya lanjutan | | Deposit: uang -200.000, suasana hati -10, kecanduan +15. Relakan: suasana hati -5 |
| `debt_collector_message` | Malam | Pernah pakai Cair Kilat dan skor kredit 2 ke atas, maks 2 kali | Minta waktu: suasana hati -10. Blokir: suasana hati -6, hubungan -10 |

Judi hanya muncul sebagai pesan dan pilihan teks. Tidak ada mesin slot, roda, atau animasi taruhan.

## Hasil simulasi (2.000 run per strategi, `tool/simulate.dart --level 1`)

| Strategi | Hasil |
|---|---|
| frugal | 94% Habis Tenaga |
| balanced | 44% Aman, 37% Pas-pasan, 19% Terjerat Utang |
| spender | 65% Pas-pasan, 35% Terjerat Utang |
| always_borrow | 60% Pas-pasan, 40% Terjerat Utang |
| always_gamble | 75% Terjerat Utang |

## Yang perlu diputuskan pemilik produk

1. Setujui atau ubah 15 kartu di atas, termasuk teksnya.
2. Apakah angka fiksi ini cukup untuk uji prototipe? Semua angka nyata baru diisi di tahap 6 dari sumber resmi.
3. Strategi hemat (frugal) hampir selalu berakhir Habis Tenaga. Ini sengaja: berhemat berlebihan juga ada harganya. Apakah arah ini sesuai, atau terlalu keras untuk prototipe?
4. Apakah pinjol ilegal perlu terasa lebih menjerat di 7 hari? Saat ini tenornya 3 hari supaya akibatnya sempat terlihat.
5. Apakah nama fiksi "Cair Kilat" dan "NantiAja" boleh dipakai?
