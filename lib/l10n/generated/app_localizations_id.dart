// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Sampai Gajian';

  @override
  String get levelSelectScreenTitle => 'Pilih level';

  @override
  String get endingGalleryScreenTitle => 'Galeri ending';

  @override
  String get sourcesScreenTitle => 'Sumber data';

  @override
  String get helpScreenTitle => 'Butuh bantuan?';

  @override
  String get settingsScreenTitle => 'Pengaturan';

  @override
  String get aboutScreenTitle => 'Tentang';

  @override
  String get assetGalleryScreenTitle => 'Galeri aset';

  @override
  String get prototypeNotice => 'Versi uji. Sebagian angka masih fiksi, lihat Sumber data.';

  @override
  String get playButton => 'Main';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get savedRunDiscarded =>
      'Ronde terakhir tidak bisa dilanjutkan karena datanya rusak. Bintang dan level yang sudah terbuka tetap aman.';

  @override
  String get contentLoadFailed => 'Data game tidak bisa dimuat. Tutup lalu buka lagi game ini.';

  @override
  String get loadingLabel => 'Memuat';

  @override
  String get backToMenuTooltip => 'Kembali ke menu';

  @override
  String levelLabel(int number) {
    return 'Level $number';
  }

  @override
  String levelSummary(int days, String salary) {
    return '$days hari sampai gajian. Gaji $salary.';
  }

  @override
  String startLevelButton(String name) {
    return 'Main sebagai $name';
  }

  @override
  String get runStartFailed => 'Level ini belum bisa dimainkan karena datanya belum lengkap.';

  @override
  String get replaceRunTitle => 'Mulai ronde baru?';

  @override
  String get replaceRunMessage => 'Ronde yang sedang berjalan akan dihapus.';

  @override
  String get replaceRunConfirm => 'Mulai ronde baru';

  @override
  String get cancelButton => 'Batal';

  @override
  String dayHeader(int day, int total, String phase) {
    return 'Hari $day/$total · $phase';
  }

  @override
  String get phaseMorning => 'Pagi';

  @override
  String get phaseMidday => 'Siang';

  @override
  String get phaseEvents => 'Sore';

  @override
  String get phaseNight => 'Malam';

  @override
  String get statMoney => 'Uang';

  @override
  String get statEnergy => 'Tenaga';

  @override
  String get statMood => 'Mental';

  @override
  String get statRelationships => 'Hubungan';

  @override
  String statChange(String label, String change) {
    return '$label $change';
  }

  @override
  String debtLine(String lender, String amount, int dueDay) {
    return '$lender: $amount, jatuh tempo hari $dueDay';
  }

  @override
  String get startWorkButton => 'Berangkat kerja';

  @override
  String get finishWorkButton => 'Selesai jam kerja';

  @override
  String get goHomeButton => 'Pulang ke kos';

  @override
  String get sleepButton => 'Tidur';

  @override
  String loanReceived(String lender, String amount) {
    return 'Pinjaman $lender cair $amount';
  }

  @override
  String nightSummaryTitle(int day) {
    return 'Ringkasan hari $day';
  }

  @override
  String get summarySalary => 'Gaji masuk';

  @override
  String summaryLoan(String lender) {
    return 'Pinjaman $lender cair';
  }

  @override
  String summaryInterest(String lender) {
    return 'Bunga $lender';
  }

  @override
  String summaryLateFee(String lender) {
    return 'Denda $lender';
  }

  @override
  String summaryRepaid(String lender) {
    return 'Bayar utang $lender';
  }

  @override
  String summaryMissed(String lender) {
    return 'Telat bayar $lender';
  }

  @override
  String summaryCreditScore(int score) {
    return 'Skor kredit sekarang $score';
  }

  @override
  String get summaryNoMoneyChange => 'Tidak ada uang keluar atau masuk hari ini.';

  @override
  String get summaryRemaining => 'Sisa uang';

  @override
  String get dueTomorrowTitle => 'Jatuh tempo besok';

  @override
  String get nothingDueTomorrow => 'Tidak ada tagihan besok.';

  @override
  String get exitToMenuTitle => 'Keluar ke menu?';

  @override
  String get exitToMenuMessage =>
      'Pilihan hari ini belum tersimpan. Saat lanjut nanti, kamu mulai lagi dari pagi hari ini.';

  @override
  String get exitToMenuConfirm => 'Keluar ke menu';

  @override
  String get stayButton => 'Tetap main';

  @override
  String endingStars(int stars, int max) {
    return '$stars dari $max bintang';
  }

  @override
  String get remainingMoneyLabel => 'Sisa uang';

  @override
  String get remainingDebtLabel => 'Sisa utang';

  @override
  String get interestAndFeesLabel => 'Bunga dan denda';

  @override
  String get gamblingLossLabel => 'Hilang di judi';

  @override
  String get scamLossLabel => 'Hilang di investasi bodong';

  @override
  String get viewReportButton => 'Lihat rapor';

  @override
  String get menuButton => 'Ke menu';

  @override
  String get reportTitle => 'Rapor';

  @override
  String get reportSpendingTitle => 'Pengeluaran per kategori';

  @override
  String get reportKeyDecisionsTitle => 'Keputusan paling berpengaruh';

  @override
  String keyDecisionChosen(int day, String choice) {
    return 'Hari $day, kamu memilih \"$choice\".';
  }

  @override
  String keyDecisionAlternative(String choice, String ending, String money, String debt) {
    return 'Kalau waktu itu kamu memilih \"$choice\", hasilnya kira-kira: $ending, sisa uang $money, sisa utang $debt.';
  }

  @override
  String get reportNoKeyDecisions => 'Tidak ada pilihan yang mengubah hasil akhir.';

  @override
  String get reportDisclaimer =>
      'Game ini simulasi, bukan saran keuangan. Sebagian angka di versi uji ini masih fiksi.';

  @override
  String get reportCalculating => 'Menghitung rapor';

  @override
  String get categoryFood => 'Makan';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryHousing => 'Tempat tinggal';

  @override
  String get categoryFamily => 'Keluarga';

  @override
  String get categorySocial => 'Sosial';

  @override
  String get categoryWork => 'Kerja';

  @override
  String get categoryHealth => 'Kesehatan';

  @override
  String get categoryShopping => 'Belanja';

  @override
  String get categoryTemptation => 'Godaan';

  @override
  String get categoryDebt => 'Utang';

  @override
  String get categoryGambling => 'Judi';

  @override
  String get categoryInvestmentScam => 'Investasi bodong';

  @override
  String get categoryOther => 'Lainnya';

  @override
  String lockedButtonSemantics(String label) {
    return '$label, belum bisa dipakai';
  }

  @override
  String statOutOf(String label, int value, int max) {
    return '$label $value dari $max';
  }

  @override
  String starsOutOf(int count, int total) {
    return '$count dari $total bintang';
  }

  @override
  String appWithBadge(String label, int count) {
    return '$label, $count baru';
  }

  @override
  String get adLabel => 'Iklan';

  @override
  String get overdueTag => 'Terlambat';

  @override
  String get appChat => 'Chat';

  @override
  String get appWallet => 'Dompet';

  @override
  String get appNotifications => 'Notifikasi';

  @override
  String get appCalendar => 'Kalender';

  @override
  String levelNodeLocked(int number) {
    return 'Level $number, terkunci';
  }

  @override
  String levelNodeCompleted(int number, int stars) {
    return 'Level $number, $stars bintang';
  }

  @override
  String dueOnDay(int day) {
    return 'Jatuh tempo hari $day';
  }

  @override
  String get debugStyleSheetNotice =>
      'Lembar gaya ini belum disetujui. Ikon bertanda garis putus-putus masih menyusul.';

  @override
  String get debugScenesSection => 'Adegan';

  @override
  String get debugComponentsSection => 'Komponen';

  @override
  String get debugAssetsSection => 'Aset SVG';

  @override
  String get debugSceneDay => 'Siang';

  @override
  String get debugSceneNight => 'Malam';

  @override
  String get debugSceneEnding => 'Ending baik';

  @override
  String get debugSceneEndingPlain => 'Ending buruk';

  @override
  String get debugAssetsEmpty => 'Belum ada aset SVG.';

  @override
  String get debugSampleDeclineButton => 'Tolak ajakan';

  @override
  String get debugSampleDangerButton => 'Reset progres';

  @override
  String get debugSampleNeutralRibbon => 'Terjerat utang';

  @override
  String get debugSampleCardTitle => 'Ringkasan hari ini';

  @override
  String get debugSampleCardLine => 'Makan siang di warteg';

  @override
  String get debugSampleContactName => 'Bayu';

  @override
  String get debugSampleContactMessage => 'Nanti malam nongkrong di kafe baru, yuk.';

  @override
  String get debugSamplePlayerMessage => 'Gajian masih lama, lain kali ya.';

  @override
  String get debugSampleAdText => 'Cair 5 menit tanpa syarat. Pinjaman sampai Rp1.000.000.';

  @override
  String get debugSampleAdAccept => 'Ajukan pinjaman';

  @override
  String get debugSampleAdDecline => 'Hapus pesannya';

  @override
  String get debugSampleFastLender => 'Cair Kilat';

  @override
  String get debugSamplePayLater => 'NantiAja';

  @override
  String debugSampleInterest(String amount) {
    return 'Bunga $amount per hari';
  }

  @override
  String get debugSampleCreditLabel => '2: Dalam perhatian';

  @override
  String get debugSamplePhoneContent => 'Isi aplikasi yang dipilih tampil di sini.';

  @override
  String get debugOpenDialogButton => 'Buka dialog';

  @override
  String get debugOpenSheetButton => 'Buka bottom sheet';

  @override
  String get debugSampleSheetText => 'Bottom sheet memakai warna sheet dan pegangan di atas.';

  @override
  String get debugReplayStarsButton => 'Putar ulang bintang';

  @override
  String debugMoneySemantics(String amount) {
    return 'Uang $amount';
  }

  @override
  String get retryButton => 'Coba lagi';

  @override
  String get preparingMonth => 'Menyiapkan bulan baru...';

  @override
  String get backButton => 'Kembali';

  @override
  String get closeButton => 'Tutup';

  @override
  String moneyCounterSemantics(String amount) {
    return 'Uang $amount';
  }

  @override
  String get corruptSaveTitle => 'Ronde rusak';

  @override
  String get startNewRoundButton => 'Mulai ronde baru';

  @override
  String totalStarsCounter(int count, int total) {
    return '$count/$total';
  }

  @override
  String locationLevelLabel(int number, String location) {
    return 'Level $number, $location';
  }

  @override
  String levelNodeOpen(int number, String location) {
    return 'Level $number, $location, terbuka';
  }

  @override
  String get bestStarsLabel => 'Bintang terbaik';

  @override
  String get lockedLevelTitle => 'Masih terkunci';

  @override
  String lockedLevelMessage(int level, int requiredDay) {
    return 'Selesaikan level $level sampai hari $requiredDay untuk membuka.';
  }

  @override
  String get levelInPreparationTitle => 'Sedang disiapkan';

  @override
  String get levelInPreparationMessage =>
      'Level ini sedang disiapkan. Tunggu pembaruan berikutnya.';

  @override
  String statusPanelSemantics(String name) {
    return 'Status $name';
  }

  @override
  String get chatEmpty => 'Belum ada pesan hari ini.';

  @override
  String get walletBalanceLabel => 'Saldo';

  @override
  String get walletTodayTitle => 'Transaksi hari ini';

  @override
  String get walletDebtsTitle => 'Utang';

  @override
  String get walletNoDebt => 'Belum ada utang. Pertahankan.';

  @override
  String get creditScoreLabel => 'Skor kredit';

  @override
  String debtInterestSoFar(String amount) {
    return 'Bunga dan denda $amount';
  }

  @override
  String get notificationsEmpty => 'Belum ada notifikasi hari ini.';

  @override
  String billDueToday(String lender, String amount) {
    return 'Tagihan $lender $amount jatuh tempo hari ini.';
  }

  @override
  String billDueTomorrow(String lender, String amount) {
    return 'Tagihan $lender $amount jatuh tempo besok.';
  }

  @override
  String billOverdue(String lender, String amount, int dueDay) {
    return 'Tagihan $lender $amount telat sejak hari $dueDay.';
  }

  @override
  String calendarTitle(int day, int total) {
    return 'Hari $day dari $total';
  }

  @override
  String get calendarToday => 'Hari ini';

  @override
  String get calendarDue => 'Jatuh tempo';

  @override
  String calendarPayday(int total) {
    return 'Gajian berikutnya setelah hari $total.';
  }

  @override
  String calendarDaySemantics(int day) {
    return 'Hari $day';
  }

  @override
  String calendarDayTodaySemantics(int day) {
    return 'Hari $day, hari ini';
  }

  @override
  String calendarDayDueSemantics(int day) {
    return 'Hari $day, ada tagihan jatuh tempo';
  }

  @override
  String eventFromCharacter(String name) {
    return 'Dari $name';
  }

  @override
  String endingLevelLine(int number, String location) {
    return 'Level $number, $location';
  }

  @override
  String get retryLevelButton => 'Ulangi';

  @override
  String get backToMapButton => 'Kembali ke peta';

  @override
  String get reportTotalsTitle => 'Uang yang hilang';

  @override
  String reportCategoryBar(String category, String amount) {
    return '$category $amount';
  }

  @override
  String get reportNoSpending => 'Belum ada pengeluaran yang tercatat.';

  @override
  String get sourcesIntro =>
      'Gaji, biaya wajib, bunga, dan denda di game ini punya acuan di bawah. Angka yang belum punya data resmi ditandai fiksi. Harga di kartu kejadian hanya perkiraan untuk permainan.';

  @override
  String get sourcesCityNote =>
      'Kota Sentosa adalah kota fiktif. Semua tokoh, tempat, dan merek di game ini juga fiktif.';

  @override
  String get sourceFictionTag => 'Fiksi';

  @override
  String sourcePublisherYear(String publisher, String year) {
    return '$publisher, $year';
  }

  @override
  String sourceUsedFor(String items) {
    return 'Dipakai untuk: $items';
  }

  @override
  String sourceUseSalary(int number) {
    return 'gaji level $number';
  }

  @override
  String sourceUseInterest(String lender) {
    return 'bunga $lender';
  }

  @override
  String sourceUseLateFee(String lender) {
    return 'denda $lender';
  }

  @override
  String get helpIntro =>
      'Kalau kamu atau orang dekatmu sedang terjerat utang pinjol atau judi online, kamu tidak sendirian. Ada lembaga resmi yang bisa dihubungi.';

  @override
  String get helpContactsPending =>
      'Daftar kontak resmi sedang diperiksa dan akan ditambahkan sebelum game dirilis.';

  @override
  String get helpContactPending => 'Kontak resmi sedang diperiksa.';

  @override
  String helpLastChecked(String date) {
    return 'Terakhir diperiksa $date';
  }

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String get textSizeSmall => 'Kecil';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Besar';

  @override
  String get settingsSound => 'Suara';

  @override
  String get settingsVibration => 'Getar';

  @override
  String get settingsMovingCity => 'Kota bergerak';

  @override
  String get settingsMovingCityDescription => 'Angkot, awan, dan asap pabrik di menu utama.';

  @override
  String get characterNameFieldLabel => 'Nama panggilan';

  @override
  String characterNameFieldHelper(String name) {
    return 'Kosongkan untuk memakai $name.';
  }

  @override
  String get settingsCharacterNames => 'Nama karakter';

  @override
  String get settingsCharacterNamesDescription =>
      'Disimpan di perangkat ini dan tidak dikirim ke kami.';

  @override
  String get renameCharacterTitle => 'Ganti nama';

  @override
  String renameCharacterHint(int number) {
    return 'Level $number · Ganti nama';
  }

  @override
  String renameCharacterSemantics(String name, int number) {
    return 'Ganti nama $name, Level $number';
  }

  @override
  String get saveNameButton => 'Simpan nama';

  @override
  String get settingsResetTitle => 'Reset progres';

  @override
  String get settingsResetDescription =>
      'Menghapus bintang, level yang terbuka, nama karakter, dan ronde yang sedang berjalan.';

  @override
  String get resetProgressConfirmMessage =>
      'Semua bintang, level yang terbuka, nama karakter, dan ronde yang sedang berjalan akan dihapus. Ini tidak bisa dibatalkan.';

  @override
  String get resetProgressConfirmButton => 'Hapus progres';

  @override
  String get resetProgressDone => 'Progres sudah dihapus.';

  @override
  String aboutVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutDescription =>
      'Sampai Gajian adalah game simulasi tentang bertahan sampai gajian berikutnya, sambil menghadapi godaan pinjol, judi online, paylater, dan investasi bodong.';

  @override
  String get aboutDisclaimer => 'Game ini simulasi, bukan saran keuangan.';

  @override
  String get aboutPrivacy =>
      'Tanpa akun, tanpa iklan, dan tanpa analitik. Game ini tidak mengirim data apa pun. Progresmu hanya tersimpan di perangkat ini.';

  @override
  String levelNodePreparing(int number) {
    return 'Level $number, sedang disiapkan';
  }

  @override
  String get loanOfferLabel => 'Pinjaman';

  @override
  String get notEnoughMoneyNote => 'Uangmu tidak cukup untuk pilihan yang terkunci.';

  @override
  String betLost(String amount) {
    return 'Kalah, $amount hilang';
  }

  @override
  String betWon(String amount) {
    return 'Menang, uangmu bertambah $amount';
  }

  @override
  String summaryInvestmentLost(String scheme) {
    return 'Dana di $scheme hilang';
  }

  @override
  String summaryInstallmentPaid(String lender, int remaining) {
    return 'Cicilan $lender, sisa $remaining kali';
  }

  @override
  String installmentDueOnDay(String amount, int day, int remaining) {
    return 'Cicilan $amount jatuh tempo hari $day, sisa $remaining kali bayar';
  }

  @override
  String get walletInvestmentsTitle => 'Investasi';

  @override
  String walletInvestmentNote(String amount) {
    return 'Saldo menurut aplikasinya. Uang yang kamu setor $amount.';
  }

  @override
  String sleepDay(int day) {
    return 'Hari $day';
  }

  @override
  String sleepDaysUntilPayday(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari lagi gajian',
      one: 'Besok gajian',
    );
    return '$_temp0';
  }

  @override
  String get sleepPayday => 'Hari gajian';

  @override
  String sleepAllDaysPassed(int total) {
    return '$total hari terlewati';
  }

  @override
  String get sleepSkip => 'Ketuk untuk lewati';

  @override
  String chatTyping(String name) {
    return '$name sedang mengetik';
  }

  @override
  String get sleepRestless => 'Susah tidur. Pikiran ke mana-mana.';

  @override
  String greetCharacter(String name) {
    return 'Sapa $name';
  }

  @override
  String get greetingHappy => 'Lagi enak badan, enak pikiran.';

  @override
  String get greetingCalm => 'Aman. Masih bisa jalan.';

  @override
  String get greetingStressed => 'Kepala lagi penuh. Pengen jeda sebentar.';

  @override
  String get greetingSick => 'Badan rasanya remuk. Pengen rebahan.';

  @override
  String get calendarPassed => 'Sudah lewat';

  @override
  String calendarDayPassedSemantics(int day) {
    return 'Hari $day, sudah lewat';
  }

  @override
  String get debtPaidOff => 'Lunas';

  @override
  String debtPaidOffSemantics(String lender, String amount) {
    return '$lender, lunas, $amount';
  }

  @override
  String get appPlan => 'Rencana';

  @override
  String get planGoalTitle => 'Keinginan bulan ini';

  @override
  String get planGoalSaved => 'Celengan';

  @override
  String planGoalProgress(String saved, String price) {
    return '$saved dari $price';
  }

  @override
  String planGoalProgressSemantics(String goal, String saved, String price) {
    return '$goal, celengan $saved dari $price';
  }

  @override
  String get planGoalReachedStamp => 'Tercapai';

  @override
  String planGoalWithdraw(String amount) {
    return 'Ambil lagi $amount';
  }

  @override
  String get planGoalReturnNote => 'Isi celengan kembali ke dompet di hari terakhir.';

  @override
  String get planActionsTitle => 'Satu kegiatan hari ini';

  @override
  String get planActionsHint => 'Pilih satu. Besok bisa pilih lagi.';

  @override
  String get planActionDone => 'Sudah dipilih. Besok bisa pilih lagi.';

  @override
  String get planActionTooExpensive => 'Uangmu belum cukup.';

  @override
  String planActionSemantics(String action, String description) {
    return '$action. $description';
  }

  @override
  String get planRoutinesTitle => 'Kebiasaan sekarang';

  @override
  String planRoutineCost(String amount) {
    return '$amount per hari';
  }

  @override
  String get planRoutineFree => 'Gratis';

  @override
  String get planRoutineCoveredTomorrow => 'Besok sudah beres';

  @override
  String get planRoutineCoveredToday => 'Hari ini sudah beres';

  @override
  String routineBrokeEffect(String category) {
    return '$category: uangnya tidak cukup';
  }

  @override
  String categoryChange(String category, String amount) {
    return '$category $amount';
  }

  @override
  String goalDepositEffect(String amount) {
    return 'Celengan +$amount';
  }

  @override
  String get goalReachedEffect => 'Keinginan tercapai';

  @override
  String get goalReachedTitle => 'Tercapai!';

  @override
  String get goalReachedButton => 'Mantap';

  @override
  String summaryRoutineBroke(String routine) {
    return '$routine: uangnya tidak cukup';
  }

  @override
  String get summaryGoalDeposit => 'Masuk celengan';

  @override
  String summaryGoalReached(String goal) {
    return 'Beli $goal';
  }

  @override
  String get summaryGoalWithdrawn => 'Ambil dari celengan';

  @override
  String get summaryGoalReturned => 'Isi celengan kembali';

  @override
  String get calendarPlanned => 'Ada acara';

  @override
  String get calendarUpcomingTitle => 'Akan datang';

  @override
  String calendarUpcomingRow(int day, String note) {
    return 'Hari $day: $note';
  }

  @override
  String calendarDayPlannedSemantics(int day) {
    return 'Hari $day, ada acara';
  }

  @override
  String levelGoalLine(String goal, String price) {
    return 'Keinginan: $goal, $price';
  }

  @override
  String levelGoalReached(String goal) {
    return 'Keinginan pernah tercapai: $goal';
  }

  @override
  String get settingsSoundDescription => 'Bunyi tombol, uang, bintang, dan malam.';

  @override
  String get planNextGoalTitle => 'Keinginan berikutnya';

  @override
  String guideTitle(int step, int total) {
    return 'Petunjuk $step dari $total';
  }

  @override
  String get guideStatsStep =>
      'Uang, tenaga, mental, dan hubungan berubah di setiap pilihan. Kalau mental atau hubungan habis, bulan ini berakhir lebih cepat.';

  @override
  String get guidePlanStep =>
      'Buka Rencana untuk memilih satu kegiatan bebas setiap hari. Isi celengan di sana kalau mau membeli keinginanmu.';

  @override
  String get guidePhoneStep =>
      'Chat berisi kabar orang. Dompet mencatat utang. Kalender menandai jatuh tempo dan acara yang akan datang.';

  @override
  String get guideNightStep =>
      'Tombol besar di bawah melanjutkan hari. Setiap kali kamu tidur, permainan tersimpan.';

  @override
  String get guideNextButton => 'Lanjut';

  @override
  String get guideSkipButton => 'Lewati';

  @override
  String get guideDoneButton => 'Mulai main';

  @override
  String endingsSeenCounter(int seen, int total) {
    return '$seen/$total';
  }

  @override
  String endingsSeenSemantics(int seen, int total) {
    return '$seen dari $total ending sudah didapat';
  }

  @override
  String get endingGalleryEmpty =>
      'Belum ada ending. Selesaikan satu bulan untuk membuka yang pertama.';

  @override
  String endingTileSemantics(String title) {
    return '$title, sudah didapat. Buka untuk membaca lagi.';
  }

  @override
  String get unseenEndingMark => '?';

  @override
  String unseenEndingSemantics(String hint) {
    return 'Ending belum didapat. Petunjuk: $hint';
  }

  @override
  String get dailyChallengeMenuButton => 'Tantangan';

  @override
  String get endingGalleryMenuButton => 'Galeri';

  @override
  String get dailyChallengeTitle => 'Tantangan harian';

  @override
  String challengeDateLabel(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String challengeTag(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Tantangan harian $dateString';
  }

  @override
  String get dailyChallengeExplanation =>
      'Hari ini semua pemain mendapat undian kejadian yang sama di setiap level. Yang membedakan hasilnya hanya pilihanmu. Undiannya berganti setiap hari, dan kamu boleh mengulang.';

  @override
  String get challengeNotPlayedToday => 'Belum selesai dimainkan hari ini';

  @override
  String challengeBestToday(int stars, String money, String debt) {
    return 'Terbaik hari ini: $stars bintang, sisa uang $money, utang $debt';
  }

  @override
  String challengeLevelSemantics(String level, String description) {
    return '$level. $description';
  }

  @override
  String get settingsUnlockAllLevels => 'Buka semua level';

  @override
  String get settingsUnlockAllLevelsDescription =>
      'Untuk guru dan fasilitator. Bintang dan progres tidak berubah.';

  @override
  String get shareButton => 'Bagikan';

  @override
  String get shareReportTitle => 'Bagikan rapor';

  @override
  String get shareReportNote => 'Nama karaktermu tidak ikut di gambar ini.';

  @override
  String shareReportImageLabel(String ending) {
    return 'Gambar rapor: $ending';
  }

  @override
  String shareReportMessage(String ending) {
    return 'Hasil bulan ini di Sampai Gajian: $ending.';
  }

  @override
  String get shareDownloaded =>
      'Browser ini tidak bisa membagikan langsung. Gambar rapor sudah diunduh.';

  @override
  String get shareFailed => 'Gambar rapor belum bisa dibagikan. Coba lagi.';

  @override
  String get shareDisclaimer => 'Game ini simulasi, bukan saran keuangan.';
}
