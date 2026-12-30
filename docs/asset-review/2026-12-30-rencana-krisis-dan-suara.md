# Review aset: gambar baru dan suara efek

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

## Yang perlu diputuskan

1. Setujui gambar baru di bawah. Lihat di `/debug/aset` (build debug) atau langsung di permainan.
2. Dengarkan semua suara di permainan, lewat speaker HP dan lewat earphone. Sebutkan yang mengganggu, terlalu keras, atau kurang pas.

## Gambar

| Folder di `assets/svg/` | File baru |
|---|---|
| `events/` | `bayu_borrows`, `dozing_at_work`, `friend_notices`, `quiet_weekend`, `good_day`, `shared_lunch`, `midmonth_sale`, `last_stretch`, `empty_shelves`, `store_closed`, `father_cough`, `father_hospital`, `house_measured`, `rent_deposit_due` |
| `goals/` (360 x 240) | `futsal_shoes`, `warm_jacket`, `bunny_cake` |
| `app_icons/` | `plan`, `piggy_bank` |

Enam gambar lama dipakai lagi dengan nama baru: `meal_plan`, `family_meal_plan`, `commute_plan`, `factory_commute_plan`, `courier_route_plan`, `neighbor_extra_food`. Tiga gambar dihapus karena kartunya sudah tidak ada: `breakfast`, `breakfast_porridge`, `route_lunch`.

Kartu untuk semua level digambar tanpa tokoh pemain. Tidak ada warna baru di palet.

## Suara

Semua suara dibuat dari rumus gelombang oleh `tool/build_sounds.py`, jadi tidak ada lisensi pihak lain. Ukuran totalnya sekitar 280 KB.

| File di `assets/audio/` | Kapan terdengar |
|---|---|
| `tap` | Menekan tombol |
| `card` | Kartu kejadian masuk |
| `coin_in`, `coin_out` | Uang masuk, uang keluar |
| `stamp` | Utang lunas |
| `night` | Tidur |
| `goal` | Keinginan tercapai |
| `payday` | Ending Aman dan Pas-pasan |
| `alert` | Telat bayar, dana investasi hilang, uang makan tidak cukup, ending buruk |

Godaan dan taruhan tidak punya suara, supaya tidak terasa menyenangkan. Suara bisa dimatikan di Pengaturan.
