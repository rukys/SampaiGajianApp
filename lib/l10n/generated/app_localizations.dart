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

  /// No description provided for @menuScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Menu utama'**
  String get menuScreenTitle;

  /// No description provided for @levelSelectScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih level'**
  String get levelSelectScreenTitle;

  /// No description provided for @dayScreenTitle.
  ///
  /// In id, this message translates to:
  /// **'Hari'**
  String get dayScreenTitle;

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
  /// **'Prototipe. Semua angka di versi ini fiksi.'**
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
  /// **'Ronde yang tersimpan tidak bisa dilanjutkan karena datanya rusak atau dari versi lama.'**
  String get savedRunDiscarded;

  /// No description provided for @contentLoadFailed.
  ///
  /// In id, this message translates to:
  /// **'Data game gagal dimuat.'**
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
  /// **'Kejadian'**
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

  /// No description provided for @statValue.
  ///
  /// In id, this message translates to:
  /// **'{label} {value}'**
  String statValue(String label, int value);

  /// No description provided for @statChange.
  ///
  /// In id, this message translates to:
  /// **'{label} {change}'**
  String statChange(String label, String change);

  /// No description provided for @walletTitle.
  ///
  /// In id, this message translates to:
  /// **'Dompet'**
  String get walletTitle;

  /// No description provided for @creditScoreLine.
  ///
  /// In id, this message translates to:
  /// **'Skor kredit {score} (1 lancar, {worst} macet)'**
  String creditScoreLine(int score, int worst);

  /// No description provided for @debtLine.
  ///
  /// In id, this message translates to:
  /// **'{lender}: {amount}, jatuh tempo hari {dueDay}'**
  String debtLine(String lender, String amount, int dueDay);

  /// No description provided for @debtOverdueLine.
  ///
  /// In id, this message translates to:
  /// **'{lender}: {amount}, telat sejak hari {dueDay}'**
  String debtOverdueLine(String lender, String amount, int dueDay);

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

  /// No description provided for @lastChoiceTitle.
  ///
  /// In id, this message translates to:
  /// **'Akibat pilihanmu'**
  String get lastChoiceTitle;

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

  /// No description provided for @hideReportButton.
  ///
  /// In id, this message translates to:
  /// **'Tutup rapor'**
  String get hideReportButton;

  /// No description provided for @playAgainButton.
  ///
  /// In id, this message translates to:
  /// **'Main lagi'**
  String get playAgainButton;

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
  /// **'Angka di prototipe ini fiksi. Game ini bukan saran keuangan.'**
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

  /// No description provided for @debugPendingIcon.
  ///
  /// In id, this message translates to:
  /// **'Ikon menyusul'**
  String get debugPendingIcon;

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
