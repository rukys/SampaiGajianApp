# Format konten

Semua konten ada di `assets/data/` dalam bentuk JSON. Key memakai `snake_case`. Key yang tidak dikenal dianggap error, jadi salah ketik nama key ketahuan oleh `dart run tool/validate_content.dart`. Contoh konten dengan angka fiksi ada di `test/fixtures/content/`.

Uang selalu berupa rupiah bulat (`int`). Bunga dan denda ditulis per sejuta per hari (`*_per_million_per_day`), dan setiap biaya dibulatkan ke atas.

## Daftar file

| File | Key teratas |
|---|---|
| `levels.json` | `levels`, `tuning_notes` (opsional) |
| `endings.json` | `rules`, `endings` |
| `temptations.json` | `credit_score`, `loan_products`, `gambling` (opsional), `investment_schemes` (opsional), `tuning_notes` (opsional) |
| `sources.json` | `sources` |
| `city.json` | satu objek `City`: `id`, `name`, `prices`, `locations`, `characters` |
| `help.json` | `contacts` |
| `plans.json` | `daily_actions`, `personal_goals`, `tuning_notes` (opsional) |
| `events/*.json` | `events`, `tuning_notes` (opsional) |

`city.json` dan `help.json` boleh tidak ada. File kejadian boleh dipecah sesuka hati, tetapi `id` harus unik di semua file.

Susunan file kejadian sekarang:

| Folder | Isi |
|---|---|
| `events/common/` | Kartu untuk dua level atau lebih: `daily.json`, `social.json`, `money.json`, `life.json`, `stories.json`, `temptations.json` |
| `events/level_1/dimas.json` | Kartu khusus Dimas |
| `events/level_2/sri.json` | Kartu khusus Sri |
| `events/level_3/yoga.json` | Kartu khusus Yoga |

Folder kejadian baru harus didaftarkan di `pubspec.yaml`.

## Angka nyata

Gaji, kebutuhan wajib, harga di kota, dan kontak bantuan adalah data nyata. Setiap angka wajib punya `source_id` yang ada di `sources.json`.

Jika datanya belum ada, tulis `null` bersama `"source_id": "pending_official_data"`. Validator menganggapnya peringatan, atau error jika dijalankan dengan `--release`.

Ronde tidak bisa dimulai selama gaji, kebutuhan wajib, atau bunga pinjaman masih `null`.

Angka yang tidak punya sumber resmi (pulsa, kiriman keluarga, bunga paylater dan pinjol ilegal) memakai sumber `game_design_numbers`. Angka boleh fiksi asalkan sumbernya di `sources.json` diberi `"is_fiction": true`. Validator menganggapnya peringatan, atau error jika dijalankan dengan `--release`, jadi angka fiksi tidak bisa ikut rilis.

## `levels.json`

```json
{
  "id": "level_1",
  "number": 1,
  "character_name": "...",
  "character_summary": "...",
  "portrait": "characters/dimas_neutral",
  "expressions": {
    "happy": "characters/dimas_happy",
    "stressed": "characters/dimas_stressed",
    "sick": "characters/dimas_sick"
  },
  "unlock_after_level_id": null,
  "days_per_run": 30,
  "salary_rupiah": null,
  "salary_source_id": "pending_official_data",
  "fixed_expenses": [
    {"id": "rent", "label": "Kos", "category": "housing", "amount_rupiah": null, "amount_source_id": "pending_official_data"}
  ],
  "starting_stats": {"money_rupiah": 0, "energy": 70, "mood": 60, "relationships": 60},
  "starting_flags": [],
  "day_plan": {
    "morning": {"slots": [], "min_random_cards": 0, "max_random_cards": 1},
    "midday": {"slots": [{"category": "food", "chance_percent": 100}]},
    "events": {"min_random_cards": 1, "max_random_cards": 2},
    "night": {"min_random_cards": 0, "max_random_cards": 1}
  },
  "starting_routines": [
    {"id": "meals", "category": "food", "label": "...", "effects": {"money": -20000, "energy": 6}, "effects_when_broke": {"energy": -12}}
  ],
  "scheduled_events": [
    {"event_id": "...", "min_day": 8, "max_day": 10, "alternative_event_ids": ["...", "..."]}
  ],
  "exhausted_event_id": "...",
  "tuning_notes": "..."
}
```

`character_summary` dan `portrait` boleh tidak ada. Keduanya tampil di lembar level pada peta kota. `portrait` adalah jalur file di `assets/svg/` tanpa `.svg`, dan filenya wajib ada. `expressions` juga boleh tidak ada. Isinya potret pengganti saat status pemain sangat baik atau buruk.

- `starting_routines`: rutinitas yang berjalan setiap pagi sejak hari 1. `id` yang sama hanya boleh ada satu. `effects_when_broke` dipakai jika uang tidak cukup, dan tidak boleh mengurangi uang.
- `scheduled_events`: kartu yang pasti muncul di satu hari antara `min_day` dan `max_day`. Harinya diundi saat ronde dimulai. `alternative_event_ids` boleh tidak ada. Jika diisi, satu kartu dipilih acak dari `event_id` dan semua alternatifnya.

Urutan tarik kartu di setiap fase:

1. Kejadian lanjutan yang sudah jatuh tempo dan milik fase ini.
2. Satu kartu untuk setiap `slot`, dari kategori slot itu, jika undian `chance_percent` berhasil.
3. Kartu acak sebanyak `min_random_cards` sampai `max_random_cards`, dipilih berdasarkan `weight`. Kartu yang belum pernah muncul di ronde ini berbobot 3 kali.

Fase siang dilewati jika tidak ada kartu.

Satu kartu paling banyak muncul sekali dalam sehari.

## `city.json`

```json
{
  "id": "kota_sentosa",
  "name": "Kota Sentosa",
  "prices": [{"id": "...", "label": "...", "amount_rupiah": null, "source_id": "pending_official_data"}],
  "locations": [{"level_number": 1, "name": "Gang Melati"}],
  "characters": [{"id": "bayu", "name": "Bayu", "portrait": "supporting/bayu"}]
}
```

- `locations`: satu lokasi untuk setiap nomor level. Lokasi yang levelnya belum punya konten tetap tampil di peta, terkunci atau "sedang disiapkan".
- `characters`: tokoh pendukung. `npc_id` di kartu kejadian wajib ada di daftar ini. `portrait` boleh tidak ada.

## Kartu kejadian

```json
{
  "id": "loan_offer",
  "levels": [1],
  "category": "temptation",
  "phase": "events",
  "weight": 2,
  "conditions": {
    "min_day": 3, "max_day": 20,
    "requires_flags": [], "excludes_flags": [],
    "min_money_rupiah": null, "max_money_rupiah": 1000000,
    "min_energy": null, "max_energy": null,
    "min_mood": null, "max_mood": null,
    "min_relationships": null, "max_relationships": null,
    "min_gambling_addiction": null,
    "min_credit_score": null, "max_credit_score": null,
    "requires_overdue_debt_type": null,
    "max_occurrences": 2
  },
  "follow_up_only": false,
  "npc_id": null,
  "illustration": null,
  "pack_id": null,
  "calendar_note": null,
  "text": "...",
  "choices": [
    {
      "label": "...",
      "effects": {"money": -100000, "energy": 0, "mood": 5, "relationships": 0, "gambling_addiction": 0},
      "set_flags": [], "clear_flags": [],
      "follow_up": {"event_id": "...", "after_days": 2},
      "take_loan": "loan_product_id",
      "place_bet": "gambling_offer_id",
      "invest_in": "investment_scheme_id",
      "spending_category": null,
      "set_routine": null
    }
  ]
}
```

- `phase`: `morning`, `midday`, `events`, `night`.
- `category`: `food`, `transport`, `housing`, `family`, `social`, `work`, `health`, `shopping`, `temptation`, `debt`, `gambling`, `investment_scam`, `other`.
- Di rapor, pengeluaran sebuah pilihan masuk ke `spending_category`. Jika kosong, masuk ke `category` kartunya.
- Setiap kartu punya 2 atau 3 pilihan. Isi `effects` yang tidak ditulis dianggap 0.
- Status dibatasi 0 sampai 100. Uang tidak dibatasi dan boleh minus.
- Kartu `follow_up_only: true` hanya muncul lewat `follow_up` dan boleh punya `weight` 0. Kejadian lanjutan muncul tanpa memeriksa `conditions`.
- `max_credit_score`: pemain yang belum punya skor kredit dianggap memenuhi syarat ini. `min_credit_score` sebaliknya.
- `requires_overdue_debt_type`: kartu hanya muncul jika ada utang jenis itu yang sedang telat bayar.
- Satu pilihan paling banyak punya satu dari `take_loan`, `place_bet`, dan `invest_in`.
- `place_bet` dan `invest_in` mengambil uang sesuai `temptations.json`, jadi `effects.money` harus 0. Pilihannya terkunci jika uang tidak cukup, dan setiap kartu wajib punya pilihan tanpa keduanya.
- Pilihan dengan `place_bet` wajib menaikkan `gambling_addiction` dan berkategori `gambling`. Pilihan dengan `invest_in` berkategori `investment_scam`.
- `set_routine` mengganti rutinitas dengan `id` yang sama. Bentuknya sama dengan isi `starting_routines`. Biayanya mulai dihitung di hari yang sama.
- `calendar_note` membuat kartu lanjutan tampil di Kalender sebelum harinya. Kartu tanpa catatan ini tetap menjadi kejutan.
- `illustration` adalah path di dalam `assets/svg` tanpa `.svg`, misalnya `events/loan_offer`. Setiap kartu di `assets/data/` wajib punya ilustrasi. Kartu dalam cerita yang sama boleh memakai gambar yang sama. Kartu untuk beberapa level tidak boleh menampilkan tokoh pemain.
- Teks untuk pemain tidak boleh kosong, dan tidak boleh memuat em dash, emoji, atau nama dari `tool/banned_terms.txt`.

## `plans.json`

```json
{
  "daily_actions": [
    {
      "id": "...", "levels": [1], "category": "food", "label": "...", "description": "...",
      "effects": {"money": -9000, "energy": -7},
      "save_to_goal_rupiah": null,
      "repays_debt_early": false,
      "covers_routine_tomorrow": null
    }
  ],
  "personal_goals": [
    {
      "level": 1, "category": "shopping", "title": "...", "reason": "...",
      "reached_text": "...", "missed_text": "...",
      "price_rupiah": 300000, "reward": {"mood": 18}, "illustration": "goals/futsal_shoes"
    }
  ]
}
```

- Pemain memilih paling banyak satu `daily_actions` setiap hari.
- `save_to_goal_rupiah` memindahkan uang ke celengan. Kegiatan ini hilang setelah semua keinginan tercapai.
- `repays_debt_early` hanya tampil saat pemain punya utang.
- `covers_routine_tomorrow` berisi `id` rutinitas yang besok tidak dibayar.
- Setiap level boleh punya beberapa `personal_goals`. Urutannya mengikuti urutan di file: yang berikutnya terbuka setelah yang sebelumnya tercapai. `title` di satu level harus berbeda.

## `temptations.json`

```json
{
  "credit_score": {"starting_score": 1, "best_score": 1, "worst_score": 5, "late_payment_increase": 1},
  "loan_products": [
    {
      "id": "fast_loan",
      "type": "illegal_online_loan",
      "lender_name": "...",
      "principal_rupiah": 1000000,
      "upfront_fee_rupiah": 200000,
      "interest_rate_per_million_per_day": null,
      "interest_rate_source_id": "pending_official_data",
      "late_fee_rate_per_million_per_day": null,
      "late_fee_rate_source_id": "pending_official_data",
      "tenor_days": 7,
      "installment_count": 1,
      "missed_payment_event_id": "..."
    }
  ],
  "gambling": {
    "addiction_points_per_extra_weight": 15,
    "offers": [
      {"id": "small_bet", "stake_rupiah": 50000, "payout_rupiah": 80000, "win_chance_percent": 55}
    ]
  },
  "investment_schemes": [
    {
      "id": "...",
      "name": "...",
      "deposit_rupiah": 300000,
      "shown_profit_percent": 10,
      "profit_shown_after_days": 2,
      "collapse_after_days": 4
    }
  ]
}
```

- `type`: `legal_online_loan`, `illegal_online_loan`, `pay_later`, `online_gambling`, `investment_scam`.
- Pemain menerima `principal_rupiah - upfront_fee_rupiah`.
- Bunga dihitung setiap hari dari sisa pokok. Denda dihitung setiap hari setelah tagihan lewat jatuh tempo.
- `installment_count` (bawaan 1) membagi pokok menjadi beberapa cicilan dengan jarak hari yang sama. `tenor_days` adalah hari cicilan terakhir dan harus habis dibagi `installment_count`.
- Di malam hari jatuh tempo atau sesudahnya, cicilan yang jatuh tempo dibayar otomatis bersama bunga dan dendanya jika uang cukup. Jika tidak cukup, skor kredit naik satu kali per cicilan.
- `missed_payment_event_id` (opsional): kartu yang muncul saat telat bayar. Jika fasenya `night`, kartu muncul malam itu juga. Jika fase lain, kartu muncul hari berikutnya.
- Bunga pinjol legal wajib punya sumber. Bunga setiap pinjol ilegal harus lebih tinggi dari semua pinjol legal.
- `gambling.offers`: `payout_rupiah` adalah uang yang kembali jika menang, sudah termasuk `stake_rupiah`. Nilai harapan wajib negatif, artinya `payout_rupiah x win_chance_percent` harus di bawah `stake_rupiah x 100`.
- `gambling.addiction_points_per_extra_weight` (opsional): setiap kelipatan angka ini di kecanduan menambah `weight` kartu `gambling` sebanyak 1.
- `investment_schemes`: saldo yang tampil di Dompet naik `shown_profit_percent` setelah `profit_shown_after_days`. Semua dana hilang di pagi hari ke-`collapse_after_days` sejak setoran pertama, tanpa bisa ditarik. Kartu ajakan yang bukan lanjutan wajib punya `max_day` supaya dana hilang sebelum level selesai. Samakan jarak `follow_up` kartunya dengan angka di sini.

## `endings.json`

```json
{
  "rules": {"near_zero_money_max_rupiah": 100000, "debt_limit_rupiah": 2000000, "bad_debt_overdue_days": 3},
  "endings": [
    {"type": "secure", "stars": 3, "title": "...", "text": "...", "closing_line": "...", "illustration": null}
  ]
}
```

Setiap jenis `secure`, `getting_by`, `in_debt`, `burnout`, dan `estranged_family` harus ada tepat satu kali.

Ending diperiksa di akhir setiap hari:

1. Jika mental 0, ending-nya `burnout`.
2. Jika tidak, dan hubungan 0, ending-nya `estranged_family`.
3. Jika tidak, di hari terakhir pemeriksaan berikut berlaku berurutan:
   - Utang telat minimal `bad_debt_overdue_days` hari, total utang di atas `debt_limit_rupiah`, atau uang minus, memberi `in_debt`.
   - Masih ada utang, atau uang paling banyak `near_zero_money_max_rupiah`, memberi `getting_by`.
   - Selain itu `secure`.

## `sources.json` dan `help.json`

```json
{"sources": [{"id": "...", "title": "...", "publisher": "...", "year": 2026, "note": "...", "is_fiction": false}]}
{"contacts": [{"id": "...", "name": "...", "description": "...", "contact": null, "source_id": "pending_official_data", "last_checked_on": null}]}
```
