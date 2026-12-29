# Review aset: aset SVG tahap 7

Tanggal: 29 Desember 2026
Status: **menunggu persetujuan pemilik produk**

Semua aset mengikuti `2026-12-24-lembar-gaya-svg.md`. Lembar gaya itu belum disetujui secara resmi, jadi koreksi gaya masih bisa mengubah semua aset di sini.

## Cara memeriksa

1. Jalankan `flutter run -d chrome` (build debug).
2. Buka `/debug/aset`. Setiap SVG tampil di atas kartu krem, adegan siang, dan adegan malam.
3. Mainkan satu level untuk melihat aset di tempatnya.

## Isi

| Folder di `assets/svg/` | Jumlah | Isi |
|---|---|---|
| `characters/` | 12 | Dimas, Sri, dan Yoga, masing-masing biasa, senang, stres, dan sakit |
| `supporting/` | 8 | Bu Ratmi, Mbak Tari, Ibu, Bapak, Wulan, Kinan, ditambah Pak Hendra dan Bayu yang sudah ada |
| `events/` | 101 | Gambar untuk semua 117 kartu kejadian |
| `endings/` | 5 | Satu gambar untuk setiap ending |
| `report_icons/` | 10 | Ikon kategori di rapor dan ringkasan malam |
| `app_icons/` | 13 | Lima ikon baru: pinjaman, iklan judi, grup investasi, bagikan, ulangi |
| `landmarks/` | 5 | Penanda di peta kota: menara air, pabrik, pasar, gerobak bakso, angkot |
| `scenery/` | 2 | Kota Sentosa di menu, kalender sobek di layar memuat |
| `level_icons/`, `status_icons/` | 6 | Tidak berubah |

Ukuran semua file sekitar 305 KB. Tidak ada warna baru di palet.

Ikon bagikan dan ulangi belum tampil di layar. Ikon bagikan dipakai di tahap 9.

## Pilihan yang perlu diketahui

- **Kartu yang berlaku di beberapa level tidak menampilkan tokoh pemain.** Gambarnya berisi benda, tempat, atau orang lain. Tanpa aturan ini, Dimas bisa muncul saat pemain menjalankan Sri.
- **Gambar ending juga tanpa wajah,** dengan alasan yang sama.
- **16 kartu berbagi gambar** dengan kartu lain dalam cerita yang sama, misalnya empat kartu arisan.
- **Godaan memakai warna kusam.** Pinjol ilegal digambar dengan umpan di kail. Judi hanya kartu abu-abu dengan tanda tanya, tanpa mesin slot, roda, atau koin yang berkilau.
- **Potret pemain berubah menurut status.** Sakit jika Tenaga 20 atau kurang. Stres jika Mental 30 atau kurang. Senang jika Mental 75 ke atas dan Tenaga 50 ke atas. Angkanya `[TUNING]`.
- **Lambang kesehatan memakai palang hijau,** bukan palang merah, karena lambang Palang Merah dilindungi hukum.

## Yang perlu diputuskan pemilik produk

1. Setujui atau koreksi Sri dan Yoga: rambut, pakaian, dan warna kulit.
2. Setujui atau koreksi enam tokoh pendukung baru. Mbak Tari digambar berkerudung, dan DESIGN belum menyebutkan penampilannya. Setuju?
3. Setujui atau koreksi gambar kejadian per kelompok: umum, godaan, Dimas, Sri, dan Yoga.
4. Setujui lima gambar ending.
5. Setujui ikon rapor dan penanda kota.
6. Setujui lembar gaya dan palet ilustrasi. Setelah itu status di `tool/palette.json` diubah menjadi `approved`.
