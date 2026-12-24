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
  String get menuScreenTitle => 'Menu utama';

  @override
  String get levelSelectScreenTitle => 'Pilih level';

  @override
  String get dayScreenTitle => 'Hari';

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
  String get prototypeNotice => 'Prototipe. Semua angka di versi ini fiksi.';

  @override
  String get playButton => 'Main';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get savedRunDiscarded =>
      'Ronde yang tersimpan tidak bisa dilanjutkan karena datanya rusak atau dari versi lama.';

  @override
  String get contentLoadFailed => 'Data game gagal dimuat.';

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
  String get phaseEvents => 'Kejadian';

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
  String statValue(String label, int value) {
    return '$label $value';
  }

  @override
  String statChange(String label, String change) {
    return '$label $change';
  }

  @override
  String get walletTitle => 'Dompet';

  @override
  String creditScoreLine(int score, int worst) {
    return 'Skor kredit $score (1 lancar, $worst macet)';
  }

  @override
  String debtLine(String lender, String amount, int dueDay) {
    return '$lender: $amount, jatuh tempo hari $dueDay';
  }

  @override
  String debtOverdueLine(String lender, String amount, int dueDay) {
    return '$lender: $amount, telat sejak hari $dueDay';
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
  String get lastChoiceTitle => 'Akibat pilihanmu';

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
  String get hideReportButton => 'Tutup rapor';

  @override
  String get playAgainButton => 'Main lagi';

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
  String get reportDisclaimer => 'Angka di prototipe ini fiksi. Game ini bukan saran keuangan.';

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
}
