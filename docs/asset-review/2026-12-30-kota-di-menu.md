# Review aset: kota bergerak di menu utama

Tanggal: 30 Desember 2026
Status: **menunggu persetujuan pemilik produk**

## Yang perlu diputuskan

1. Setujui gambar di bawah. Lihat langsung di menu utama atau di `/debug/aset` (build debug).
2. Dengarkan klakson angkot lewat speaker HP. Sentuh angkot di menu untuk membunyikannya.
3. Setujui dua teks baru di Pengaturan: "Kota bergerak" dan "Angkot, awan, dan asap pabrik di menu utama."

## Gambar

| File di `assets/svg/` | Isi | Perubahan |
|---|---|---|
| `scenery/city_panorama` | Latar kota | Diubah: trotoar ditambah. Angkot, gerobak, menara air, dan asap dipisah agar bisa bergerak |
| `landmarks/angkot_body` | Bodi angkot tanpa roda | Baru |
| `landmarks/angkot_wheel` | Roda dengan jeruji, supaya putarannya terlihat | Baru |
| `landmarks/cloud` | Awan | Baru |

Menara air dan gerobak bakso memakai gambar peta kota yang sudah ada. Adegan tidur ikut memakai kota yang baru, dalam keadaan diam. Tidak ada warna baru di palet.

## Suara

| File di `assets/audio/` | Kapan terdengar |
|---|---|
| `horn` | Angkot di menu disentuh |

Klakson dibuat oleh `tool/build_sounds.py`, jadi tidak ada lisensi pihak lain. Klakson ikut mati jika suara dimatikan di Pengaturan.
