import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[delegate, ...GlobalMaterialLocalizations.delegates];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('id')];

  /// No description provided for @appTitle.
  ///
  /// In id, this message translates to:
  /// **'Sampai Gajian'**
  String get appTitle;

  /// No description provided for @levelSelectScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih level'**
  String get levelSelectScreenTitle;

  /// No description provided for @endingGalleryScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Galeri ending'**
  String get endingGalleryScreenTitle;

  /// No description provided for @sourcesScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Sumber data'**
  String get sourcesScreenTitle;

  /// No description provided for @helpScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Butuh bantuan?'**
  String get helpScreenTitle;

  /// No description provided for @settingsScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsScreenTitle;

  /// No description provided for @aboutScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Tentang'**
  String get aboutScreenTitle;

  /// No description provided for @assetGalleryScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Galeri aset'**
  String get assetGalleryScreenTitle;

  /// No description provided for @prototypeNotice.
  ///
  /// In id, this message translates to:
  /// **'Versi uji. Sebagian angka masih fiksi, lihat Sumber data.'**
  String get prototypeNotice;

  /// No description provided for @playButton.
  ///
  /// In id, this message translates to:
  /// **'Main'**
  String get playButton;

  /// No description provided for @continueButton.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan'**
  String get continueButton;

  /// No description provided for @savedRunDiscarded.
  ///
  /// In id, this message translates to:
  /// **'Ronde terakhir tidak bisa dilanjutkan karena datanya rusak. Bintang dan level yang sudah terbuka tetap aman.'**
  String get savedRunDiscarded;

  /// No description provided for @contentLoadFailed.
  ///
  /// In id, this message translates to:
  /// **'Data game tidak bisa dimuat. Tutup lalu buka lagi game ini.'**
  String get contentLoadFailed;

  /// No description provided for @loadingLabel.
  ///
  /// In id, this message translates to:
  /// **'Memuat'**
  String get loadingLabel;

  /// No description provided for @backToMenuTooltip.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke menu'**
  String get backToMenuTooltip;

  /// No description provided for @levelLabel.
  ///
  /// In id, this message translates to:
  /// **'Level {number}'**
  String levelLabel(int number);

  /// No description provided for @levelSummary.
  ///
  /// In id, this message translates to:
  /// **'{days} hari sampai gajian. Gaji {salary}.'**
  String levelSummary(int days, String salary);

  /// No description provided for @startLevelButton.
  ///
  /// In id, this message translates to:
  /// **'Main sebagai {name}'**
  String startLevelButton(String name);

  /// No description provided for @runStartFailed.
  ///
  /// In id, this message translates to:
  /// **'Level ini belum bisa dimainkan karena datanya belum lengkap.'**
  String get runStartFailed;

  /// No description provided for @replaceRunTitle.
  ///
  /// In id, this message translates to:
  /// **'Mulai ronde baru?'**
  String get replaceRunTitle;

  /// No description provided for @replaceRunMessage.
  ///
  /// In id, this message translates to:
  /// **'Ronde yang sedang berjalan akan dihapus.'**
  String get replaceRunMessage;

  /// No description provided for @replaceRunConfirm.
  ///
  /// In id, this message translates to:
  /// **'Mulai ronde baru'**
  String get replaceRunConfirm;

  /// No description provided for @cancelButton.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancelButton;

  /// No description provided for @dayHeader.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}/{total} · {phase}'**
  String dayHeader(int day, int total, String phase);

  /// No description provided for @phaseMorning.
  ///
  /// In id, this message translates to:
  /// **'Pagi'**
  String get phaseMorning;

  /// No description provided for @phaseMidday.
  ///
  /// In id, this message translates to:
  /// **'Siang'**
  String get phaseMidday;

  /// No description provided for @phaseEvents.
  ///
  /// In id, this message translates to:
  /// **'Sore'**
  String get phaseEvents;

  /// No description provided for @phaseNight.
  ///
  /// In id, this message translates to:
  /// **'Malam'**
  String get phaseNight;

  /// No description provided for @statMoney.
  ///
  /// In id, this message translates to:
  /// **'Uang'**
  String get statMoney;

  /// No description provided for @statEnergy.
  ///
  /// In id, this message translates to:
  /// **'Tenaga'**
  String get statEnergy;

  /// No description provided for @statMood.
  ///
  /// In id, this message translates to:
  /// **'Mental'**
  String get statMood;

  /// No description provided for @statRelationships.
  ///
  /// In id, this message translates to:
  /// **'Hubungan'**
  String get statRelationships;

  /// No description provided for @statChange.
  ///
  /// In id, this message translates to:
  /// **'{label} {change}'**
  String statChange(String label, String change);

  /// No description provided for @debtLine.
  ///
  /// In id, this message translates to:
  /// **'{lender}: {amount}, jatuh tempo hari {dueDay}'**
  String debtLine(String lender, String amount, int dueDay);

  /// No description provided for @startWorkButton.
  ///
  /// In id, this message translates to:
  /// **'Berangkat kerja'**
  String get startWorkButton;

  /// No description provided for @finishWorkButton.
  ///
  /// In id, this message translates to:
  /// **'Selesai jam kerja'**
  String get finishWorkButton;

  /// No description provided for @goHomeButton.
  ///
  /// In id, this message translates to:
  /// **'Pulang ke kos'**
  String get goHomeButton;

  /// No description provided for @sleepButton.
  ///
  /// In id, this message translates to:
  /// **'Tidur'**
  String get sleepButton;

  /// No description provided for @loanReceived.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman {lender} cair {amount}'**
  String loanReceived(String lender, String amount);

  /// No description provided for @nightSummaryTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan hari {day}'**
  String nightSummaryTitle(int day);

  /// No description provided for @summarySalary.
  ///
  /// In id, this message translates to:
  /// **'Gaji masuk'**
  String get summarySalary;

  /// No description provided for @summaryLoan.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman {lender} cair'**
  String summaryLoan(String lender);

  /// No description provided for @summaryInterest.
  ///
  /// In id, this message translates to:
  /// **'Bunga {lender}'**
  String summaryInterest(String lender);

  /// No description provided for @summaryLateFee.
  ///
  /// In id, this message translates to:
  /// **'Denda {lender}'**
  String summaryLateFee(String lender);

  /// No description provided for @summaryRepaid.
  ///
  /// In id, this message translates to:
  /// **'Bayar utang {lender}'**
  String summaryRepaid(String lender);

  /// No description provided for @summaryMissed.
  ///
  /// In id, this message translates to:
  /// **'Telat bayar {lender}'**
  String summaryMissed(String lender);

  /// No description provided for @summaryCreditScore.
  ///
  /// In id, this message translates to:
  /// **'Skor kredit sekarang {score}'**
  String summaryCreditScore(int score);

  /// No description provided for @summaryNoMoneyChange.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada uang keluar atau masuk hari ini.'**
  String get summaryNoMoneyChange;

  /// No description provided for @summaryRemaining.
  ///
  /// In id, this message translates to:
  /// **'Sisa uang'**
  String get summaryRemaining;

  /// No description provided for @dueTomorrowTitle.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo besok'**
  String get dueTomorrowTitle;

  /// No description provided for @nothingDueTomorrow.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada tagihan besok.'**
  String get nothingDueTomorrow;

  /// No description provided for @exitToMenuTitle.
  ///
  /// In id, this message translates to:
  /// **'Keluar ke menu?'**
  String get exitToMenuTitle;

  /// No description provided for @exitToMenuMessage.
  ///
  /// In id, this message translates to:
  /// **'Pilihan hari ini belum tersimpan. Saat lanjut nanti, kamu mulai lagi dari pagi hari ini.'**
  String get exitToMenuMessage;

  /// No description provided for @exitToMenuConfirm.
  ///
  /// In id, this message translates to:
  /// **'Keluar ke menu'**
  String get exitToMenuConfirm;

  /// No description provided for @stayButton.
  ///
  /// In id, this message translates to:
  /// **'Tetap main'**
  String get stayButton;

  /// No description provided for @endingStars.
  ///
  /// In id, this message translates to:
  /// **'{stars} dari {max} bintang'**
  String endingStars(int stars, int max);

  /// No description provided for @remainingMoneyLabel.
  ///
  /// In id, this message translates to:
  /// **'Sisa uang'**
  String get remainingMoneyLabel;

  /// No description provided for @remainingDebtLabel.
  ///
  /// In id, this message translates to:
  /// **'Sisa utang'**
  String get remainingDebtLabel;

  /// No description provided for @interestAndFeesLabel.
  ///
  /// In id, this message translates to:
  /// **'Bunga dan denda'**
  String get interestAndFeesLabel;

  /// No description provided for @gamblingLossLabel.
  ///
  /// In id, this message translates to:
  /// **'Hilang di judi'**
  String get gamblingLossLabel;

  /// No description provided for @scamLossLabel.
  ///
  /// In id, this message translates to:
  /// **'Hilang di investasi bodong'**
  String get scamLossLabel;

  /// No description provided for @viewReportButton.
  ///
  /// In id, this message translates to:
  /// **'Lihat rapor'**
  String get viewReportButton;

  /// No description provided for @menuButton.
  ///
  /// In id, this message translates to:
  /// **'Ke menu'**
  String get menuButton;

  /// No description provided for @reportTitle.
  ///
  /// In id, this message translates to:
  /// **'Rapor'**
  String get reportTitle;

  /// No description provided for @reportSpendingTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran per kategori'**
  String get reportSpendingTitle;

  /// No description provided for @reportKeyDecisionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Keputusan paling berpengaruh'**
  String get reportKeyDecisionsTitle;

  /// No description provided for @keyDecisionChosen.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}, kamu memilih \"{choice}\".'**
  String keyDecisionChosen(int day, String choice);

  /// No description provided for @keyDecisionAlternative.
  ///
  /// In id, this message translates to:
  /// **'Kalau waktu itu kamu memilih \"{choice}\", hasilnya kira-kira: {ending}, sisa uang {money}, sisa utang {debt}.'**
  String keyDecisionAlternative(String choice, String ending, String money, String debt);

  /// No description provided for @reportNoKeyDecisions.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pilihan yang mengubah hasil akhir.'**
  String get reportNoKeyDecisions;

  /// No description provided for @reportDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Game ini simulasi, bukan saran keuangan. Sebagian angka di versi uji ini masih fiksi.'**
  String get reportDisclaimer;

  /// No description provided for @reportCalculating.
  ///
  /// In id, this message translates to:
  /// **'Menghitung rapor'**
  String get reportCalculating;

  /// No description provided for @categoryFood.
  ///
  /// In id, this message translates to:
  /// **'Makan'**
  String get categoryFood;

  /// No description provided for @categoryTransport.
  ///
  /// In id, this message translates to:
  /// **'Transport'**
  String get categoryTransport;

  /// No description provided for @categoryHousing.
  ///
  /// In id, this message translates to:
  /// **'Tempat tinggal'**
  String get categoryHousing;

  /// No description provided for @categoryFamily.
  ///
  /// In id, this message translates to:
  /// **'Keluarga'**
  String get categoryFamily;

  /// No description provided for @categorySocial.
  ///
  /// In id, this message translates to:
  /// **'Sosial'**
  String get categorySocial;

  /// No description provided for @categoryWork.
  ///
  /// In id, this message translates to:
  /// **'Kerja'**
  String get categoryWork;

  /// No description provided for @categoryHealth.
  ///
  /// In id, this message translates to:
  /// **'Kesehatan'**
  String get categoryHealth;

  /// No description provided for @categoryShopping.
  ///
  /// In id, this message translates to:
  /// **'Belanja'**
  String get categoryShopping;

  /// No description provided for @categoryTemptation.
  ///
  /// In id, this message translates to:
  /// **'Godaan'**
  String get categoryTemptation;

  /// No description provided for @categoryDebt.
  ///
  /// In id, this message translates to:
  /// **'Utang'**
  String get categoryDebt;

  /// No description provided for @categoryGambling.
  ///
  /// In id, this message translates to:
  /// **'Judi'**
  String get categoryGambling;

  /// No description provided for @categoryInvestmentScam.
  ///
  /// In id, this message translates to:
  /// **'Investasi bodong'**
  String get categoryInvestmentScam;

  /// No description provided for @categoryOther.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get categoryOther;

  /// No description provided for @lockedButtonSemantics.
  ///
  /// In id, this message translates to:
  /// **'{label}, belum bisa dipakai'**
  String lockedButtonSemantics(String label);

  /// No description provided for @statOutOf.
  ///
  /// In id, this message translates to:
  /// **'{label} {value} dari {max}'**
  String statOutOf(String label, int value, int max);

  /// No description provided for @starsOutOf.
  ///
  /// In id, this message translates to:
  /// **'{count} dari {total} bintang'**
  String starsOutOf(int count, int total);

  /// No description provided for @appWithBadge.
  ///
  /// In id, this message translates to:
  /// **'{label}, {count} baru'**
  String appWithBadge(String label, int count);

  /// No description provided for @adLabel.
  ///
  /// In id, this message translates to:
  /// **'Iklan'**
  String get adLabel;

  /// No description provided for @overdueTag.
  ///
  /// In id, this message translates to:
  /// **'Terlambat'**
  String get overdueTag;

  /// No description provided for @appChat.
  ///
  /// In id, this message translates to:
  /// **'Chat'**
  String get appChat;

  /// No description provided for @appWallet.
  ///
  /// In id, this message translates to:
  /// **'Dompet'**
  String get appWallet;

  /// No description provided for @appNotifications.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get appNotifications;

  /// No description provided for @appCalendar.
  ///
  /// In id, this message translates to:
  /// **'Kalender'**
  String get appCalendar;

  /// No description provided for @levelNodeLocked.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, terkunci'**
  String levelNodeLocked(int number);

  /// No description provided for @levelNodeCompleted.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, {stars} bintang'**
  String levelNodeCompleted(int number, int stars);

  /// No description provided for @dueOnDay.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo hari {day}'**
  String dueOnDay(int day);

  /// No description provided for @debugStyleSheetNotice.
  ///
  /// In id, this message translates to:
  /// **'Lembar gaya ini belum disetujui. Ikon bertanda garis putus-putus masih menyusul.'**
  String get debugStyleSheetNotice;

  /// No description provided for @debugScenesSection.
  ///
  /// In id, this message translates to:
  /// **'Adegan'**
  String get debugScenesSection;

  /// No description provided for @debugComponentsSection.
  ///
  /// In id, this message translates to:
  /// **'Komponen'**
  String get debugComponentsSection;

  /// No description provided for @debugAssetsSection.
  ///
  /// In id, this message translates to:
  /// **'Aset SVG'**
  String get debugAssetsSection;

  /// No description provided for @debugSceneDay.
  ///
  /// In id, this message translates to:
  /// **'Siang'**
  String get debugSceneDay;

  /// No description provided for @debugSceneNight.
  ///
  /// In id, this message translates to:
  /// **'Malam'**
  String get debugSceneNight;

  /// No description provided for @debugSceneEnding.
  ///
  /// In id, this message translates to:
  /// **'Ending baik'**
  String get debugSceneEnding;

  /// No description provided for @debugSceneEndingPlain.
  ///
  /// In id, this message translates to:
  /// **'Ending buruk'**
  String get debugSceneEndingPlain;

  /// No description provided for @debugAssetsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada aset SVG.'**
  String get debugAssetsEmpty;

  /// No description provided for @debugSampleDeclineButton.
  ///
  /// In id, this message translates to:
  /// **'Tolak ajakan'**
  String get debugSampleDeclineButton;

  /// No description provided for @debugSampleDangerButton.
  ///
  /// In id, this message translates to:
  /// **'Reset progres'**
  String get debugSampleDangerButton;

  /// No description provided for @debugSampleNeutralRibbon.
  ///
  /// In id, this message translates to:
  /// **'Terjerat utang'**
  String get debugSampleNeutralRibbon;

  /// No description provided for @debugSampleCardTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan hari ini'**
  String get debugSampleCardTitle;

  /// No description provided for @debugSampleCardLine.
  ///
  /// In id, this message translates to:
  /// **'Makan siang di warteg'**
  String get debugSampleCardLine;

  /// No description provided for @debugSampleContactName.
  ///
  /// In id, this message translates to:
  /// **'Bayu'**
  String get debugSampleContactName;

  /// No description provided for @debugSampleContactMessage.
  ///
  /// In id, this message translates to:
  /// **'Nanti malam nongkrong di kafe baru, yuk.'**
  String get debugSampleContactMessage;

  /// No description provided for @debugSamplePlayerMessage.
  ///
  /// In id, this message translates to:
  /// **'Gajian masih lama, lain kali ya.'**
  String get debugSamplePlayerMessage;

  /// No description provided for @debugSampleAdText.
  ///
  /// In id, this message translates to:
  /// **'Cair 5 menit tanpa syarat. Pinjaman sampai Rp1.000.000.'**
  String get debugSampleAdText;

  /// No description provided for @debugSampleAdAccept.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pinjaman'**
  String get debugSampleAdAccept;

  /// No description provided for @debugSampleAdDecline.
  ///
  /// In id, this message translates to:
  /// **'Hapus pesannya'**
  String get debugSampleAdDecline;

  /// No description provided for @debugSampleFastLender.
  ///
  /// In id, this message translates to:
  /// **'Cair Kilat'**
  String get debugSampleFastLender;

  /// No description provided for @debugSamplePayLater.
  ///
  /// In id, this message translates to:
  /// **'NantiAja'**
  String get debugSamplePayLater;

  /// No description provided for @debugSampleInterest.
  ///
  /// In id, this message translates to:
  /// **'Bunga {amount} per hari'**
  String debugSampleInterest(String amount);

  /// No description provided for @debugSampleCreditLabel.
  ///
  /// In id, this message translates to:
  /// **'2: Dalam perhatian'**
  String get debugSampleCreditLabel;

  /// No description provided for @debugSamplePhoneContent.
  ///
  /// In id, this message translates to:
  /// **'Isi aplikasi yang dipilih tampil di sini.'**
  String get debugSamplePhoneContent;

  /// No description provided for @debugOpenDialogButton.
  ///
  /// In id, this message translates to:
  /// **'Buka dialog'**
  String get debugOpenDialogButton;

  /// No description provided for @debugOpenSheetButton.
  ///
  /// In id, this message translates to:
  /// **'Buka bottom sheet'**
  String get debugOpenSheetButton;

  /// No description provided for @debugSampleSheetText.
  ///
  /// In id, this message translates to:
  /// **'Bottom sheet memakai warna sheet dan pegangan di atas.'**
  String get debugSampleSheetText;

  /// No description provided for @debugReplayStarsButton.
  ///
  /// In id, this message translates to:
  /// **'Putar ulang bintang'**
  String get debugReplayStarsButton;

  /// No description provided for @debugMoneySemantics.
  ///
  /// In id, this message translates to:
  /// **'Uang {amount}'**
  String debugMoneySemantics(String amount);

  /// No description provided for @retryButton.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi'**
  String get retryButton;

  /// No description provided for @preparingMonth.
  ///
  /// In id, this message translates to:
  /// **'Menyiapkan bulan baru...'**
  String get preparingMonth;

  /// No description provided for @backButton.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get backButton;

  /// No description provided for @closeButton.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get closeButton;

  /// No description provided for @moneyCounterSemantics.
  ///
  /// In id, this message translates to:
  /// **'Uang {amount}'**
  String moneyCounterSemantics(String amount);

  /// No description provided for @corruptSaveTitle.
  ///
  /// In id, this message translates to:
  /// **'Ronde rusak'**
  String get corruptSaveTitle;

  /// No description provided for @startNewRoundButton.
  ///
  /// In id, this message translates to:
  /// **'Mulai ronde baru'**
  String get startNewRoundButton;

  /// No description provided for @totalStarsCounter.
  ///
  /// In id, this message translates to:
  /// **'{count}/{total}'**
  String totalStarsCounter(int count, int total);

  /// No description provided for @locationLevelLabel.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, {location}'**
  String locationLevelLabel(int number, String location);

  /// No description provided for @levelNodeOpen.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, {location}, terbuka'**
  String levelNodeOpen(int number, String location);

  /// No description provided for @bestStarsLabel.
  ///
  /// In id, this message translates to:
  /// **'Bintang terbaik'**
  String get bestStarsLabel;

  /// No description provided for @lockedLevelTitle.
  ///
  /// In id, this message translates to:
  /// **'Masih terkunci'**
  String get lockedLevelTitle;

  /// No description provided for @lockedLevelMessage.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan level {level} sampai hari {requiredDay} untuk membuka.'**
  String lockedLevelMessage(int level, int requiredDay);

  /// No description provided for @levelInPreparationTitle.
  ///
  /// In id, this message translates to:
  /// **'Sedang disiapkan'**
  String get levelInPreparationTitle;

  /// No description provided for @levelInPreparationMessage.
  ///
  /// In id, this message translates to:
  /// **'Level ini sedang disiapkan. Tunggu pembaruan berikutnya.'**
  String get levelInPreparationMessage;

  /// No description provided for @statusPanelSemantics.
  ///
  /// In id, this message translates to:
  /// **'Status {name}'**
  String statusPanelSemantics(String name);

  /// No description provided for @chatEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pesan hari ini.'**
  String get chatEmpty;

  /// No description provided for @walletBalanceLabel.
  ///
  /// In id, this message translates to:
  /// **'Saldo'**
  String get walletBalanceLabel;

  /// No description provided for @walletTodayTitle.
  ///
  /// In id, this message translates to:
  /// **'Transaksi hari ini'**
  String get walletTodayTitle;

  /// No description provided for @walletDebtsTitle.
  ///
  /// In id, this message translates to:
  /// **'Utang'**
  String get walletDebtsTitle;

  /// No description provided for @walletNoDebt.
  ///
  /// In id, this message translates to:
  /// **'Belum ada utang. Pertahankan.'**
  String get walletNoDebt;

  /// No description provided for @creditScoreLabel.
  ///
  /// In id, this message translates to:
  /// **'Skor kredit'**
  String get creditScoreLabel;

  /// No description provided for @debtInterestSoFar.
  ///
  /// In id, this message translates to:
  /// **'Bunga dan denda {amount}'**
  String debtInterestSoFar(String amount);

  /// No description provided for @notificationsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada notifikasi hari ini.'**
  String get notificationsEmpty;

  /// No description provided for @billDueToday.
  ///
  /// In id, this message translates to:
  /// **'Tagihan {lender} {amount} jatuh tempo hari ini.'**
  String billDueToday(String lender, String amount);

  /// No description provided for @billDueTomorrow.
  ///
  /// In id, this message translates to:
  /// **'Tagihan {lender} {amount} jatuh tempo besok.'**
  String billDueTomorrow(String lender, String amount);

  /// No description provided for @billOverdue.
  ///
  /// In id, this message translates to:
  /// **'Tagihan {lender} {amount} telat sejak hari {dueDay}.'**
  String billOverdue(String lender, String amount, int dueDay);

  /// No description provided for @calendarTitle.
  ///
  /// In id, this message translates to:
  /// **'Hari {day} dari {total}'**
  String calendarTitle(int day, int total);

  /// No description provided for @calendarToday.
  ///
  /// In id, this message translates to:
  /// **'Hari ini'**
  String get calendarToday;

  /// No description provided for @calendarDue.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo'**
  String get calendarDue;

  /// No description provided for @calendarPayday.
  ///
  /// In id, this message translates to:
  /// **'Gajian berikutnya setelah hari {total}.'**
  String calendarPayday(int total);

  /// No description provided for @calendarDaySemantics.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}'**
  String calendarDaySemantics(int day);

  /// No description provided for @calendarDayTodaySemantics.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}, hari ini'**
  String calendarDayTodaySemantics(int day);

  /// No description provided for @calendarDayDueSemantics.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}, ada tagihan jatuh tempo'**
  String calendarDayDueSemantics(int day);

  /// No description provided for @eventFromCharacter.
  ///
  /// In id, this message translates to:
  /// **'Dari {name}'**
  String eventFromCharacter(String name);

  /// No description provided for @endingLevelLine.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, {location}'**
  String endingLevelLine(int number, String location);

  /// No description provided for @retryLevelButton.
  ///
  /// In id, this message translates to:
  /// **'Ulangi'**
  String get retryLevelButton;

  /// No description provided for @backToMapButton.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke peta'**
  String get backToMapButton;

  /// No description provided for @reportTotalsTitle.
  ///
  /// In id, this message translates to:
  /// **'Uang yang hilang'**
  String get reportTotalsTitle;

  /// No description provided for @reportCategoryBar.
  ///
  /// In id, this message translates to:
  /// **'{category} {amount}'**
  String reportCategoryBar(String category, String amount);

  /// No description provided for @reportNoSpending.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengeluaran yang tercatat.'**
  String get reportNoSpending;

  /// No description provided for @sourcesIntro.
  ///
  /// In id, this message translates to:
  /// **'Gaji, biaya wajib, bunga, dan denda di game ini punya acuan di bawah. Angka yang belum punya data resmi ditandai fiksi. Harga di kartu kejadian hanya perkiraan untuk permainan.'**
  String get sourcesIntro;

  /// No description provided for @sourcesCityNote.
  ///
  /// In id, this message translates to:
  /// **'Kota Sentosa adalah kota fiktif. Semua tokoh, tempat, dan merek di game ini juga fiktif.'**
  String get sourcesCityNote;

  /// No description provided for @sourceFictionTag.
  ///
  /// In id, this message translates to:
  /// **'Fiksi'**
  String get sourceFictionTag;

  /// No description provided for @sourcePublisherYear.
  ///
  /// In id, this message translates to:
  /// **'{publisher}, {year}'**
  String sourcePublisherYear(String publisher, String year);

  /// No description provided for @sourceUsedFor.
  ///
  /// In id, this message translates to:
  /// **'Dipakai untuk: {items}'**
  String sourceUsedFor(String items);

  /// No description provided for @sourceUseSalary.
  ///
  /// In id, this message translates to:
  /// **'gaji level {number}'**
  String sourceUseSalary(int number);

  /// No description provided for @sourceUseInterest.
  ///
  /// In id, this message translates to:
  /// **'bunga {lender}'**
  String sourceUseInterest(String lender);

  /// No description provided for @sourceUseLateFee.
  ///
  /// In id, this message translates to:
  /// **'denda {lender}'**
  String sourceUseLateFee(String lender);

  /// No description provided for @helpIntro.
  ///
  /// In id, this message translates to:
  /// **'Kalau kamu atau orang dekatmu sedang terjerat utang pinjol atau judi online, kamu tidak sendirian. Ada lembaga resmi yang bisa dihubungi.'**
  String get helpIntro;

  /// No description provided for @helpContactsPending.
  ///
  /// In id, this message translates to:
  /// **'Daftar kontak resmi sedang diperiksa dan akan ditambahkan sebelum game dirilis.'**
  String get helpContactsPending;

  /// No description provided for @helpContactPending.
  ///
  /// In id, this message translates to:
  /// **'Kontak resmi sedang diperiksa.'**
  String get helpContactPending;

  /// No description provided for @helpLastChecked.
  ///
  /// In id, this message translates to:
  /// **'Terakhir diperiksa {date}'**
  String helpLastChecked(String date);

  /// No description provided for @settingsTextSize.
  ///
  /// In id, this message translates to:
  /// **'Ukuran teks'**
  String get settingsTextSize;

  /// No description provided for @textSizeSmall.
  ///
  /// In id, this message translates to:
  /// **'Kecil'**
  String get textSizeSmall;

  /// No description provided for @textSizeNormal.
  ///
  /// In id, this message translates to:
  /// **'Normal'**
  String get textSizeNormal;

  /// No description provided for @textSizeLarge.
  ///
  /// In id, this message translates to:
  /// **'Besar'**
  String get textSizeLarge;

  /// No description provided for @settingsSound.
  ///
  /// In id, this message translates to:
  /// **'Suara'**
  String get settingsSound;

  /// No description provided for @settingsVibration.
  ///
  /// In id, this message translates to:
  /// **'Getar'**
  String get settingsVibration;

  /// No description provided for @settingsMovingCity.
  ///
  /// In id, this message translates to:
  /// **'Kota bergerak'**
  String get settingsMovingCity;

  /// No description provided for @settingsMovingCityDescription.
  ///
  /// In id, this message translates to:
  /// **'Angkot, awan, dan asap pabrik di menu utama.'**
  String get settingsMovingCityDescription;

  /// No description provided for @characterNameFieldLabel.
  ///
  /// In id, this message translates to:
  /// **'Nama panggilan'**
  String get characterNameFieldLabel;

  /// No description provided for @characterNameFieldHelper.
  ///
  /// In id, this message translates to:
  /// **'Kosongkan untuk memakai {name}.'**
  String characterNameFieldHelper(String name);

  /// No description provided for @settingsCharacterNames.
  ///
  /// In id, this message translates to:
  /// **'Nama karakter'**
  String get settingsCharacterNames;

  /// No description provided for @settingsCharacterNamesDescription.
  ///
  /// In id, this message translates to:
  /// **'Disimpan di perangkat ini dan tidak dikirim ke kami.'**
  String get settingsCharacterNamesDescription;

  /// No description provided for @renameCharacterTitle.
  ///
  /// In id, this message translates to:
  /// **'Ganti nama'**
  String get renameCharacterTitle;

  /// No description provided for @renameCharacterHint.
  ///
  /// In id, this message translates to:
  /// **'Level {number} · Ganti nama'**
  String renameCharacterHint(int number);

  /// No description provided for @renameCharacterSemantics.
  ///
  /// In id, this message translates to:
  /// **'Ganti nama {name}, Level {number}'**
  String renameCharacterSemantics(String name, int number);

  /// No description provided for @saveNameButton.
  ///
  /// In id, this message translates to:
  /// **'Simpan nama'**
  String get saveNameButton;

  /// No description provided for @settingsResetTitle.
  ///
  /// In id, this message translates to:
  /// **'Reset progres'**
  String get settingsResetTitle;

  /// No description provided for @settingsResetDescription.
  ///
  /// In id, this message translates to:
  /// **'Menghapus bintang, level yang terbuka, nama karakter, dan ronde yang sedang berjalan.'**
  String get settingsResetDescription;

  /// No description provided for @resetProgressConfirmMessage.
  ///
  /// In id, this message translates to:
  /// **'Semua bintang, level yang terbuka, nama karakter, dan ronde yang sedang berjalan akan dihapus. Ini tidak bisa dibatalkan.'**
  String get resetProgressConfirmMessage;

  /// No description provided for @resetProgressConfirmButton.
  ///
  /// In id, this message translates to:
  /// **'Hapus progres'**
  String get resetProgressConfirmButton;

  /// No description provided for @resetProgressDone.
  ///
  /// In id, this message translates to:
  /// **'Progres sudah dihapus.'**
  String get resetProgressDone;

  /// No description provided for @aboutVersion.
  ///
  /// In id, this message translates to:
  /// **'Versi {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutDescription.
  ///
  /// In id, this message translates to:
  /// **'Sampai Gajian adalah game simulasi tentang bertahan sampai gajian berikutnya, sambil menghadapi godaan pinjol, judi online, paylater, dan investasi bodong.'**
  String get aboutDescription;

  /// No description provided for @aboutDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Game ini simulasi, bukan saran keuangan.'**
  String get aboutDisclaimer;

  /// No description provided for @aboutPrivacy.
  ///
  /// In id, this message translates to:
  /// **'Tanpa akun, tanpa iklan, dan tanpa analitik. Game ini tidak mengirim data apa pun. Progresmu hanya tersimpan di perangkat ini.'**
  String get aboutPrivacy;

  /// No description provided for @levelNodePreparing.
  ///
  /// In id, this message translates to:
  /// **'Level {number}, sedang disiapkan'**
  String levelNodePreparing(int number);

  /// No description provided for @loanOfferLabel.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman'**
  String get loanOfferLabel;

  /// No description provided for @notEnoughMoneyNote.
  ///
  /// In id, this message translates to:
  /// **'Uangmu tidak cukup untuk pilihan yang terkunci.'**
  String get notEnoughMoneyNote;

  /// No description provided for @betLost.
  ///
  /// In id, this message translates to:
  /// **'Kalah, {amount} hilang'**
  String betLost(String amount);

  /// No description provided for @betWon.
  ///
  /// In id, this message translates to:
  /// **'Menang, uangmu bertambah {amount}'**
  String betWon(String amount);

  /// No description provided for @summaryInvestmentLost.
  ///
  /// In id, this message translates to:
  /// **'Dana di {scheme} hilang'**
  String summaryInvestmentLost(String scheme);

  /// No description provided for @summaryInstallmentPaid.
  ///
  /// In id, this message translates to:
  /// **'Cicilan {lender}, sisa {remaining} kali'**
  String summaryInstallmentPaid(String lender, int remaining);

  /// No description provided for @installmentDueOnDay.
  ///
  /// In id, this message translates to:
  /// **'Cicilan {amount} jatuh tempo hari {day}, sisa {remaining} kali bayar'**
  String installmentDueOnDay(String amount, int day, int remaining);

  /// No description provided for @walletInvestmentsTitle.
  ///
  /// In id, this message translates to:
  /// **'Investasi'**
  String get walletInvestmentsTitle;

  /// No description provided for @walletInvestmentNote.
  ///
  /// In id, this message translates to:
  /// **'Saldo menurut aplikasinya. Uang yang kamu setor {amount}.'**
  String walletInvestmentNote(String amount);

  /// No description provided for @sleepDay.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}'**
  String sleepDay(int day);

  /// No description provided for @sleepDaysUntilPayday.
  ///
  /// In id, this message translates to:
  /// **'{days, plural, =1{Besok gajian} other{{days} hari lagi gajian}}'**
  String sleepDaysUntilPayday(int days);

  /// No description provided for @sleepPayday.
  ///
  /// In id, this message translates to:
  /// **'Hari gajian'**
  String get sleepPayday;

  /// No description provided for @sleepAllDaysPassed.
  ///
  /// In id, this message translates to:
  /// **'{total} hari terlewati'**
  String sleepAllDaysPassed(int total);

  /// No description provided for @sleepSkip.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk lewati'**
  String get sleepSkip;

  /// No description provided for @chatTyping.
  ///
  /// In id, this message translates to:
  /// **'{name} sedang mengetik'**
  String chatTyping(String name);

  /// No description provided for @sleepRestless.
  ///
  /// In id, this message translates to:
  /// **'Susah tidur. Pikiran ke mana-mana.'**
  String get sleepRestless;

  /// No description provided for @greetCharacter.
  ///
  /// In id, this message translates to:
  /// **'Sapa {name}'**
  String greetCharacter(String name);

  /// No description provided for @greetingHappy.
  ///
  /// In id, this message translates to:
  /// **'Lagi enak badan, enak pikiran.'**
  String get greetingHappy;

  /// No description provided for @greetingCalm.
  ///
  /// In id, this message translates to:
  /// **'Aman. Masih bisa jalan.'**
  String get greetingCalm;

  /// No description provided for @greetingStressed.
  ///
  /// In id, this message translates to:
  /// **'Kepala lagi penuh. Pengen jeda sebentar.'**
  String get greetingStressed;

  /// No description provided for @greetingSick.
  ///
  /// In id, this message translates to:
  /// **'Badan rasanya remuk. Pengen rebahan.'**
  String get greetingSick;

  /// No description provided for @calendarPassed.
  ///
  /// In id, this message translates to:
  /// **'Sudah lewat'**
  String get calendarPassed;

  /// No description provided for @calendarDayPassedSemantics.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}, sudah lewat'**
  String calendarDayPassedSemantics(int day);

  /// No description provided for @debtPaidOff.
  ///
  /// In id, this message translates to:
  /// **'Lunas'**
  String get debtPaidOff;

  /// No description provided for @debtPaidOffSemantics.
  ///
  /// In id, this message translates to:
  /// **'{lender}, lunas, {amount}'**
  String debtPaidOffSemantics(String lender, String amount);

  /// No description provided for @appPlan.
  ///
  /// In id, this message translates to:
  /// **'Rencana'**
  String get appPlan;

  /// No description provided for @planGoalTitle.
  ///
  /// In id, this message translates to:
  /// **'Keinginan bulan ini'**
  String get planGoalTitle;

  /// No description provided for @planGoalSaved.
  ///
  /// In id, this message translates to:
  /// **'Celengan'**
  String get planGoalSaved;

  /// No description provided for @planGoalProgress.
  ///
  /// In id, this message translates to:
  /// **'{saved} dari {price}'**
  String planGoalProgress(String saved, String price);

  /// No description provided for @planGoalProgressSemantics.
  ///
  /// In id, this message translates to:
  /// **'{goal}, celengan {saved} dari {price}'**
  String planGoalProgressSemantics(String goal, String saved, String price);

  /// No description provided for @planGoalReachedStamp.
  ///
  /// In id, this message translates to:
  /// **'Tercapai'**
  String get planGoalReachedStamp;

  /// No description provided for @planGoalWithdraw.
  ///
  /// In id, this message translates to:
  /// **'Ambil lagi {amount}'**
  String planGoalWithdraw(String amount);

  /// No description provided for @planGoalReturnNote.
  ///
  /// In id, this message translates to:
  /// **'Isi celengan kembali ke dompet di hari terakhir.'**
  String get planGoalReturnNote;

  /// No description provided for @planActionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Satu kegiatan hari ini'**
  String get planActionsTitle;

  /// No description provided for @planActionsHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih satu. Besok bisa pilih lagi.'**
  String get planActionsHint;

  /// No description provided for @planActionDone.
  ///
  /// In id, this message translates to:
  /// **'Sudah dipilih. Besok bisa pilih lagi.'**
  String get planActionDone;

  /// No description provided for @planActionTooExpensive.
  ///
  /// In id, this message translates to:
  /// **'Uangmu belum cukup.'**
  String get planActionTooExpensive;

  /// No description provided for @planActionSemantics.
  ///
  /// In id, this message translates to:
  /// **'{action}. {description}'**
  String planActionSemantics(String action, String description);

  /// No description provided for @planRoutinesTitle.
  ///
  /// In id, this message translates to:
  /// **'Kebiasaan sekarang'**
  String get planRoutinesTitle;

  /// No description provided for @planRoutineCost.
  ///
  /// In id, this message translates to:
  /// **'{amount} per hari'**
  String planRoutineCost(String amount);

  /// No description provided for @planRoutineFree.
  ///
  /// In id, this message translates to:
  /// **'Gratis'**
  String get planRoutineFree;

  /// No description provided for @planRoutineCoveredTomorrow.
  ///
  /// In id, this message translates to:
  /// **'Besok sudah beres'**
  String get planRoutineCoveredTomorrow;

  /// No description provided for @planRoutineCoveredToday.
  ///
  /// In id, this message translates to:
  /// **'Hari ini sudah beres'**
  String get planRoutineCoveredToday;

  /// No description provided for @routineBrokeEffect.
  ///
  /// In id, this message translates to:
  /// **'{category}: uangnya tidak cukup'**
  String routineBrokeEffect(String category);

  /// No description provided for @categoryChange.
  ///
  /// In id, this message translates to:
  /// **'{category} {amount}'**
  String categoryChange(String category, String amount);

  /// No description provided for @goalDepositEffect.
  ///
  /// In id, this message translates to:
  /// **'Celengan +{amount}'**
  String goalDepositEffect(String amount);

  /// No description provided for @goalReachedEffect.
  ///
  /// In id, this message translates to:
  /// **'Keinginan tercapai'**
  String get goalReachedEffect;

  /// No description provided for @goalReachedTitle.
  ///
  /// In id, this message translates to:
  /// **'Tercapai!'**
  String get goalReachedTitle;

  /// No description provided for @goalReachedButton.
  ///
  /// In id, this message translates to:
  /// **'Mantap'**
  String get goalReachedButton;

  /// No description provided for @summaryRoutineBroke.
  ///
  /// In id, this message translates to:
  /// **'{routine}: uangnya tidak cukup'**
  String summaryRoutineBroke(String routine);

  /// No description provided for @summaryGoalDeposit.
  ///
  /// In id, this message translates to:
  /// **'Masuk celengan'**
  String get summaryGoalDeposit;

  /// No description provided for @summaryGoalReached.
  ///
  /// In id, this message translates to:
  /// **'Beli {goal}'**
  String summaryGoalReached(String goal);

  /// No description provided for @summaryGoalWithdrawn.
  ///
  /// In id, this message translates to:
  /// **'Ambil dari celengan'**
  String get summaryGoalWithdrawn;

  /// No description provided for @summaryGoalReturned.
  ///
  /// In id, this message translates to:
  /// **'Isi celengan kembali'**
  String get summaryGoalReturned;

  /// No description provided for @calendarPlanned.
  ///
  /// In id, this message translates to:
  /// **'Ada acara'**
  String get calendarPlanned;

  /// No description provided for @calendarUpcomingTitle.
  ///
  /// In id, this message translates to:
  /// **'Akan datang'**
  String get calendarUpcomingTitle;

  /// No description provided for @calendarUpcomingRow.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}: {note}'**
  String calendarUpcomingRow(int day, String note);

  /// No description provided for @calendarDayPlannedSemantics.
  ///
  /// In id, this message translates to:
  /// **'Hari {day}, ada acara'**
  String calendarDayPlannedSemantics(int day);

  /// No description provided for @levelGoalLine.
  ///
  /// In id, this message translates to:
  /// **'Keinginan: {goal}, {price}'**
  String levelGoalLine(String goal, String price);

  /// No description provided for @levelGoalReached.
  ///
  /// In id, this message translates to:
  /// **'Keinginan pernah tercapai: {goal}'**
  String levelGoalReached(String goal);

  /// No description provided for @settingsSoundDescription.
  ///
  /// In id, this message translates to:
  /// **'Bunyi tombol, uang, bintang, dan malam.'**
  String get settingsSoundDescription;

  /// No description provided for @planNextGoalTitle.
  ///
  /// In id, this message translates to:
  /// **'Keinginan berikutnya'**
  String get planNextGoalTitle;

  /// No description provided for @guideTitle.
  ///
  /// In id, this message translates to:
  /// **'Petunjuk {step} dari {total}'**
  String guideTitle(int step, int total);

  /// No description provided for @guideStatsStep.
  ///
  /// In id, this message translates to:
  /// **'Uang, tenaga, mental, dan hubungan berubah di setiap pilihan. Kalau mental atau hubungan habis, bulan ini berakhir lebih cepat.'**
  String get guideStatsStep;

  /// No description provided for @guidePlanStep.
  ///
  /// In id, this message translates to:
  /// **'Buka Rencana untuk memilih satu kegiatan bebas setiap hari. Isi celengan di sana kalau mau membeli keinginanmu.'**
  String get guidePlanStep;

  /// No description provided for @guidePhoneStep.
  ///
  /// In id, this message translates to:
  /// **'Chat berisi kabar orang. Dompet mencatat utang. Kalender menandai jatuh tempo dan acara yang akan datang.'**
  String get guidePhoneStep;

  /// No description provided for @guideNightStep.
  ///
  /// In id, this message translates to:
  /// **'Tombol besar di bawah melanjutkan hari. Setiap kali kamu tidur, permainan tersimpan.'**
  String get guideNightStep;

  /// No description provided for @guideNextButton.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get guideNextButton;

  /// No description provided for @guideSkipButton.
  ///
  /// In id, this message translates to:
  /// **'Lewati'**
  String get guideSkipButton;

  /// No description provided for @guideDoneButton.
  ///
  /// In id, this message translates to:
  /// **'Mulai main'**
  String get guideDoneButton;

  /// No description provided for @endingsSeenCounter.
  ///
  /// In id, this message translates to:
  /// **'{seen}/{total}'**
  String endingsSeenCounter(int seen, int total);

  /// No description provided for @endingsSeenSemantics.
  ///
  /// In id, this message translates to:
  /// **'{seen} dari {total} ending sudah didapat'**
  String endingsSeenSemantics(int seen, int total);

  /// No description provided for @endingGalleryEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada ending. Selesaikan satu bulan untuk membuka yang pertama.'**
  String get endingGalleryEmpty;

  /// No description provided for @endingTileSemantics.
  ///
  /// In id, this message translates to:
  /// **'{title}, sudah didapat. Buka untuk membaca lagi.'**
  String endingTileSemantics(String title);

  /// No description provided for @unseenEndingMark.
  ///
  /// In id, this message translates to:
  /// **'?'**
  String get unseenEndingMark;

  /// No description provided for @unseenEndingSemantics.
  ///
  /// In id, this message translates to:
  /// **'Ending belum didapat. Petunjuk: {hint}'**
  String unseenEndingSemantics(String hint);

  /// No description provided for @dailyChallengeMenuButton.
  ///
  /// In id, this message translates to:
  /// **'Tantangan'**
  String get dailyChallengeMenuButton;

  /// No description provided for @endingGalleryMenuButton.
  ///
  /// In id, this message translates to:
  /// **'Galeri'**
  String get endingGalleryMenuButton;

  /// No description provided for @dailyChallengeTitle.
  ///
  /// In id, this message translates to:
  /// **'Tantangan harian'**
  String get dailyChallengeTitle;

  /// No description provided for @challengeDateLabel.
  ///
  /// In id, this message translates to:
  /// **'{date}'**
  String challengeDateLabel(DateTime date);

  /// No description provided for @challengeTag.
  ///
  /// In id, this message translates to:
  /// **'Tantangan harian {date}'**
  String challengeTag(DateTime date);

  /// No description provided for @dailyChallengeExplanation.
  ///
  /// In id, this message translates to:
  /// **'Hari ini semua pemain mendapat undian kejadian yang sama di setiap level. Yang membedakan hasilnya hanya pilihanmu. Undiannya berganti setiap hari, dan kamu boleh mengulang.'**
  String get dailyChallengeExplanation;

  /// No description provided for @challengeNotPlayedToday.
  ///
  /// In id, this message translates to:
  /// **'Belum selesai dimainkan hari ini'**
  String get challengeNotPlayedToday;

  /// No description provided for @challengeBestToday.
  ///
  /// In id, this message translates to:
  /// **'Terbaik hari ini: {stars} bintang, sisa uang {money}, utang {debt}'**
  String challengeBestToday(int stars, String money, String debt);

  /// No description provided for @challengeLevelSemantics.
  ///
  /// In id, this message translates to:
  /// **'{level}. {description}'**
  String challengeLevelSemantics(String level, String description);

  /// No description provided for @settingsUnlockAllLevels.
  ///
  /// In id, this message translates to:
  /// **'Buka semua level'**
  String get settingsUnlockAllLevels;

  /// No description provided for @settingsUnlockAllLevelsDescription.
  ///
  /// In id, this message translates to:
  /// **'Untuk guru dan fasilitator. Bintang dan progres tidak berubah.'**
  String get settingsUnlockAllLevelsDescription;

  /// No description provided for @shareButton.
  ///
  /// In id, this message translates to:
  /// **'Bagikan'**
  String get shareButton;

  /// No description provided for @shareReportTitle.
  ///
  /// In id, this message translates to:
  /// **'Bagikan rapor'**
  String get shareReportTitle;

  /// No description provided for @shareReportNote.
  ///
  /// In id, this message translates to:
  /// **'Nama karaktermu tidak ikut di gambar ini.'**
  String get shareReportNote;

  /// No description provided for @shareReportImageLabel.
  ///
  /// In id, this message translates to:
  /// **'Gambar rapor: {ending}'**
  String shareReportImageLabel(String ending);

  /// No description provided for @shareReportMessage.
  ///
  /// In id, this message translates to:
  /// **'Hasil bulan ini di Sampai Gajian: {ending}.'**
  String shareReportMessage(String ending);

  /// No description provided for @shareDownloaded.
  ///
  /// In id, this message translates to:
  /// **'Browser ini tidak bisa membagikan langsung. Gambar rapor sudah diunduh.'**
  String get shareDownloaded;

  /// No description provided for @shareFailed.
  ///
  /// In id, this message translates to:
  /// **'Gambar rapor belum bisa dibagikan. Coba lagi.'**
  String get shareFailed;

  /// No description provided for @shareDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Game ini simulasi, bukan saran keuangan.'**
  String get shareDisclaimer;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
