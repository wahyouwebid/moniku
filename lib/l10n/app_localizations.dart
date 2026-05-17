import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id')
  ];

  /// App name
  ///
  /// In en, this message translates to:
  /// **'Moniku'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Money Management'**
  String get appTagline;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appVersion;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonError;

  /// No description provided for @commonEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get commonEmpty;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get commonSuccess;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get commonFilter;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @commonThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get commonThisWeek;

  /// No description provided for @commonThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get commonThisMonth;

  /// No description provided for @commonRemaining.
  ///
  /// In en, this message translates to:
  /// **'remaining'**
  String get commonRemaining;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get homeTotalBalance;

  /// No description provided for @homeMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get homeMonthlyIncome;

  /// No description provided for @homeMonthlyExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get homeMonthlyExpense;

  /// No description provided for @homeRecentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get homeRecentTransactions;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get homeSeeAll;

  /// No description provided for @homeMonthlyOverview.
  ///
  /// In en, this message translates to:
  /// **'Monthly Overview'**
  String get homeMonthlyOverview;

  /// No description provided for @homeNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get homeNoTransactions;

  /// No description provided for @homeStartAdding.
  ///
  /// In en, this message translates to:
  /// **'Start adding your transactions'**
  String get homeStartAdding;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! 👋'**
  String get homeWelcome;

  /// No description provided for @transactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionTitle;

  /// No description provided for @transactionIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get transactionIncome;

  /// No description provided for @transactionExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get transactionExpense;

  /// No description provided for @transactionAddTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get transactionAddTransaction;

  /// No description provided for @transactionEditTransaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get transactionEditTransaction;

  /// No description provided for @transactionTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get transactionTransactionTitle;

  /// No description provided for @transactionAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get transactionAmount;

  /// No description provided for @transactionDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get transactionDate;

  /// No description provided for @transactionCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get transactionCategory;

  /// No description provided for @transactionNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get transactionNotes;

  /// No description provided for @transactionType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transactionType;

  /// No description provided for @transactionTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Enter transaction title'**
  String get transactionTitleHint;

  /// No description provided for @transactionAmountHint.
  ///
  /// In en, this message translates to:
  /// **'0'**
  String get transactionAmountHint;

  /// No description provided for @transactionNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional notes...'**
  String get transactionNotesHint;

  /// No description provided for @transactionSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get transactionSelectCategory;

  /// No description provided for @transactionSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get transactionSelectDate;

  /// No description provided for @transactionDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get transactionDeleteConfirm;

  /// No description provided for @transactionDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get transactionDeleteMessage;

  /// No description provided for @transactionSaved.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved'**
  String get transactionSaved;

  /// No description provided for @transactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionDeleted;

  /// No description provided for @transactionNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get transactionNoTransactions;

  /// No description provided for @transactionNoTransactionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Add your first transaction'**
  String get transactionNoTransactionsDesc;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food & Dining'**
  String get categoryFood;

  /// No description provided for @categoryTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get categoryTransport;

  /// No description provided for @categoryBills.
  ///
  /// In en, this message translates to:
  /// **'Bills & Utilities'**
  String get categoryBills;

  /// No description provided for @categoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get categoryShopping;

  /// No description provided for @categoryEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get categoryEntertainment;

  /// No description provided for @categoryHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// No description provided for @categoryEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get categoryEducation;

  /// No description provided for @categorySalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get categorySalary;

  /// No description provided for @categoryBonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get categoryBonus;

  /// No description provided for @categoryFreelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get categoryFreelance;

  /// No description provided for @categoryInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get categoryInvestment;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @savingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get savingsTitle;

  /// No description provided for @savingsTotalSavings.
  ///
  /// In en, this message translates to:
  /// **'Total Savings'**
  String get savingsTotalSavings;

  /// No description provided for @savingsTotalTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get savingsTotalTarget;

  /// No description provided for @savingsActiveGoals.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get savingsActiveGoals;

  /// No description provided for @savingsMonthlyGrowth.
  ///
  /// In en, this message translates to:
  /// **'Monthly Growth'**
  String get savingsMonthlyGrowth;

  /// No description provided for @savingsAddSavings.
  ///
  /// In en, this message translates to:
  /// **'Add Savings Goal'**
  String get savingsAddSavings;

  /// No description provided for @savingsEditSavings.
  ///
  /// In en, this message translates to:
  /// **'Edit Savings Goal'**
  String get savingsEditSavings;

  /// No description provided for @savingsGoalName.
  ///
  /// In en, this message translates to:
  /// **'Goal Name'**
  String get savingsGoalName;

  /// No description provided for @savingsTargetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target Amount'**
  String get savingsTargetAmount;

  /// No description provided for @savingsCurrentAmount.
  ///
  /// In en, this message translates to:
  /// **'Current Amount'**
  String get savingsCurrentAmount;

  /// No description provided for @savingsCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get savingsCurrent;

  /// No description provided for @savingsDeadline.
  ///
  /// In en, this message translates to:
  /// **'Target Date'**
  String get savingsDeadline;

  /// No description provided for @savingsProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get savingsProgress;

  /// No description provided for @savingsGoalNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Emergency Fund'**
  String get savingsGoalNameHint;

  /// No description provided for @savingsTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Target amount'**
  String get savingsTargetHint;

  /// No description provided for @savingsCurrentHint.
  ///
  /// In en, this message translates to:
  /// **'Current savings'**
  String get savingsCurrentHint;

  /// No description provided for @savingsNoSavings.
  ///
  /// In en, this message translates to:
  /// **'No savings goals'**
  String get savingsNoSavings;

  /// No description provided for @savingsNoSavingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Create your first savings goal'**
  String get savingsNoSavingsDesc;

  /// No description provided for @savingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Savings goal saved'**
  String get savingsSaved;

  /// No description provided for @savingsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Savings goal deleted'**
  String get savingsDeleted;

  /// No description provided for @savingsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this savings goal?'**
  String get savingsDeleteConfirm;

  /// No description provided for @savingsDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get savingsDeleteMessage;

  /// No description provided for @savingsBankInfo.
  ///
  /// In en, this message translates to:
  /// **'Bank Information'**
  String get savingsBankInfo;

  /// No description provided for @savingsBankName.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get savingsBankName;

  /// No description provided for @savingsBankNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. BCA, Mandiri'**
  String get savingsBankNameHint;

  /// No description provided for @savingsAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get savingsAccountType;

  /// No description provided for @savingsAccountTypeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Savings, Deposit'**
  String get savingsAccountTypeHint;

  /// No description provided for @savingsSavingsChart.
  ///
  /// In en, this message translates to:
  /// **'Savings Progress'**
  String get savingsSavingsChart;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDesc.
  ///
  /// In en, this message translates to:
  /// **'Change application language'**
  String get settingsLanguageDesc;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeDesc.
  ///
  /// In en, this message translates to:
  /// **'Change application theme'**
  String get settingsThemeDesc;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsCurrency;

  /// No description provided for @settingsCurrencyDesc.
  ///
  /// In en, this message translates to:
  /// **'Change currency format'**
  String get settingsCurrencyDesc;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsAboutApp.
  ///
  /// In en, this message translates to:
  /// **'About Moniku'**
  String get settingsAboutApp;

  /// No description provided for @settingsAppVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsAppVersion;

  /// No description provided for @settingsDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get settingsDeveloper;

  /// No description provided for @settingsDeveloperName.
  ///
  /// In en, this message translates to:
  /// **'wahyou.web.id'**
  String get settingsDeveloperName;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferences;

  /// No description provided for @settingsAppInfo.
  ///
  /// In en, this message translates to:
  /// **'App Information'**
  String get settingsAppInfo;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageId.
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get languageId;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String validationRequired(String field);

  /// No description provided for @validationInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get validationInvalidAmount;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
