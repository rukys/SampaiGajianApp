# Review aset: lembar gaya SVG

Tanggal: 24 Desember 2026
Status: **menunggu persetujuan pemilik produk** (PRD 14.4 langkah 2)

Lembar gaya ini menentukan gaya semua aset SVG berikutnya. Sebelum disetujui, aset lain belum dibuat.

## Cara memeriksa

1. Jalankan `flutter run -d chrome` (build debug).
2. Buka `/debug/aset` di alamat aplikasi, misalnya `http://localhost:<port>/debug/aset`.
3. Setiap SVG tampil di atas tiga latar: kartu krem, adegan siang, dan adegan malam.
4. Di halaman yang sama ada contoh adegan dan semua komponen dari DESIGN bagian 9.

## Isi lembar gaya

| File | Jenis | viewBox | Tebal garis |
|---|---|---|---|
| `assets/svg/characters/dimas_neutral.svg` | Karakter level 1, ekspresi biasa | 512 x 512 | 12 |
| `assets/svg/events/cracked_phone.svg` | Ilustrasi kejadian `cracked_phone` | 360 x 240 | 6 |
| `assets/svg/level_icons/star.svg` | Bintang. Warna isi diatur dari Flutter (`currentColor`), jadi satu file dipakai untuk bintang terisi dan kosong. | 48 x 48 | 3 |
| `assets/svg/level_icons/lock.svg` | Gembok untuk level terkunci dan tombol nonaktif | 48 x 48 | 3 |
| `assets/svg/status_icons/energy.svg` | Ikon status Tenaga (baterai) | 24 x 24 | 2 |

Gaya yang dipakai:
- Garis tepi `ink`, sudut dan ujung garis membulat.
- Satu tingkat bayangan berupa warna isi yang lebih gelap di sisi kanan atau bawah.
- Mata berupa titik, ekspresi dari alis dan mulut. Proporsi kepala besar, kira-kira 2,5 kepala.
- Tanpa teks, tanpa gradien, tanpa filter.

## Palet ilustrasi (usulan)

Palet UI diambil dari DESIGN bagian 2. Palet ilustrasi di bawah ini usulan baru dan tercatat di `tool/palette.json` dengan status `proposed`. Semua warna SVG wajib ada di file itu (`dart run tool/check_svg.dart`).

| Nama | Hex | Dipakai untuk |
|---|---|---|
| `white` | `#FFFFFF` | Kilau |
| `card_shade` | `#EDE1C0` | Bayangan benda putih (sepatu) |
| `sand_shade` | `#E5B865` | Bayangan lantai, kardus |
| `good_shade` | `#6EA34B` | Bayangan benda hijau |
| `ad_grey_shade` | `#A9A397` | Bayangan benda abu-abu |
| `skin_light`, `skin_light_shade` | `#F6D2AE`, `#E0AE85` | Kulit terang |
| `skin_medium`, `skin_medium_shade` | `#D79B6B`, `#B97C4E` | Kulit sawo matang (Dimas) |
| `skin_deep`, `skin_deep_shade` | `#9C6642`, `#7C4C2E` | Kulit gelap |
| `cheek` | `#EE9C80` | Pipi |
| `hair_dark`, `hair_dark_shade` | `#3A2A22`, `#281C16` | Rambut hitam |
| `hair_brown` | `#6B4428` | Rambut cokelat |
| `shirt_blue`, `shirt_blue_shade` | `#5B8FD1`, `#4271AE` | Kaus Dimas |
| `denim`, `denim_shade` | `#3F5E8C`, `#2E466A` | Celana jins |
| `leather`, `leather_shade` | `#A8743F`, `#86592C` | Tas, rak kayu |
| `wall` | `#F3E7C4` | Dinding ruangan |
| `screen_glass`, `screen_glass_shade` | `#A6DCE3`, `#82C3CC` | Layar HP |

## Komponen tahap 3

Semua komponen di DESIGN bagian 9 sudah dibuat di `lib/app/widgets/` dan tampil di galeri:

- `ChunkyButton`: primary, secondary, danger, nonaktif dengan gembok.
- `CircleIconButton`, `GameCard` dengan `DashedDivider`.
- `RibbonBanner`: oranye dan netral.
- `StatBar` dan `EffectChip`.
- `CounterPill`, `StarRow` dengan animasi bintang, `LevelNode`.
- `PhoneFrame` dengan dok aplikasi dan lencana, `ChatBubble`.
- `TemptationAd`, `DebtRow`, `CreditScoreMeter`.
- `GameDialog`, bottom sheet.
- `SceneBackground` untuk siang, malam, ending baik, dan ending buruk.

Ikon yang belum ada di lembar gaya (wajah, dua orang, Chat, Dompet, Notifikasi, Kalender, kembali, tutup) tampil sebagai lingkaran garis putus-putus di galeri. Ikon itu baru dibuat setelah lembar gaya disetujui.

## Yang perlu diputuskan pemilik produk

1. Setujui atau koreksi gaya Dimas: bentuk kepala, rambut, pakaian, tebal garis, dan warna kulit.
2. Setujui atau koreksi gaya ilustrasi kejadian `cracked_phone`: tingkat detail latar dan cara menggambar benturan.
3. Setujui atau koreksi tiga ikon: bintang, gembok, baterai.
4. Setujui palet ilustrasi di atas, atau minta warna lain. Setelah disetujui, status di `tool/palette.json` diubah menjadi `approved` dan DESIGN bagian 18 nomor 1 ditutup.
5. Komponen dan adegan: apakah bentuk tombol, pita, bar status, dan pola latar sudah sesuai referensi?
6. Meter skor kredit: kotak aktif sekarang hijau untuk skor 1 dan 2, pasir untuk 3, oranye untuk 4 dan 5. DESIGN 9.14 belum menyebut warnanya. Setuju?
