import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('en'),
    Locale('ur'),
  ];

  static const delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final localizations =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(localizations != null, 'AppLocalizations not found in context');
    return localizations!;
  }

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      'appName': 'Fazi Fragrances Admin',
      'brandTagline': 'Luxury fragrance inventory and catalog control',
      'loginTitle': 'Welcome back',
      'loginSubtitle': 'Sign in to manage the Fazi Fragrances admin panel.',
      'username': 'Username',
      'password': 'Password',
      'signIn': 'Sign in',
      'demoHint': 'Use any non-empty username and password for this UI phase.',
      'dashboard': 'Dashboard',
      'perfumes': 'Perfumes',
      'categories': 'Categories',
      'settings': 'Settings',
      'logout': 'Logout',
      'theme': 'Theme',
      'language': 'Language',
      'english': 'English',
      'urdu': 'Urdu',
      'darkMode': 'Dark',
      'lightMode': 'Light',
      'overview': 'Overview',
      'totalPerfumes': 'Total perfumes',
      'availableSizes': 'Available sizes',
      'outOfStockSizes': 'Out of stock sizes',
      'totalCategories': 'Total categories',
      'inventoryStatus': 'Inventory status',
      'catalogHighlights': 'Catalog highlights',
      'managePerfumes': 'Manage perfumes',
      'addPerfume': 'Add perfume',
      'editPerfume': 'Edit perfume',
      'deletePerfume': 'Delete perfume',
      'deleteConfirmation': 'Are you sure you want to remove this item?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'save': 'Save',
      'nameEnglish': 'Name (English)',
      'nameUrdu': 'Name (Urdu)',
      'brand': 'Brand / House',
      'descriptionEnglish': 'Description (English)',
      'descriptionUrdu': 'Description (Urdu)',
      'topNotes': 'Top notes',
      'middleNotes': 'Middle notes',
      'baseNotes': 'Base notes',
      'gender': 'Gender',
      'type': 'Type',
      'sizes': 'Sizes',
      'price': 'Price',
      'availability': 'Availability',
      'images': 'Images',
      'imageUrlsHint': 'Comma separated image URLs or placeholders',
      'boxPack': 'Box Pack',
      'decanted': 'Decanted',
      'men': 'Men',
      'women': 'Women',
      'unisex': 'Unisex',
      'inStock': 'In stock',
      'outOfStock': 'Out of stock',
      'quickActions': 'Quick actions',
      'manageCategories': 'Manage categories',
      'configureSettings': 'Configure settings',
      'brands': 'Brands',
      'genderTags': 'Gender tags',
      'addBrand': 'Add brand',
      'addGenderTag': 'Add gender tag',
      'whatsAppNumber': 'WhatsApp number',
      'adminPassword': 'Admin password',
      'updateSettings': 'Update settings',
      'currentPassword': 'Current password',
      'newPassword': 'New password',
      'confirmPassword': 'Confirm password',
      'loginFailed': 'Enter both username and password to continue.',
      'settingsSaved': 'Settings updated for the UI prototype.',
      'brandSaved': 'Category data updated.',
      'perfumeSaved': 'Perfume catalog updated.',
      'searchPlaceholder': 'Search perfumes, brands, or notes',
      'adminPanel': 'Admin panel',
      'mockedAuth': 'Mocked auth flow enabled for phase one.',
      'noItems': 'Nothing here yet.',
      'collection': 'Collection',
      'notes': 'Notes',
      'productImages': 'Product images',
      'size5ml': '5ml',
      'size10ml': '10ml',
      'size30ml': '30ml',
      'size50ml': '50ml',
      'addEntry': 'Add entry',
      'close': 'Close',
      'inventoryMix': 'Inventory mix',
      'activeCatalog': 'Active catalog',
      'responsiveHint':
          'Optimized for desktop, tablet, and compact web layouts.',
    },
    'ur': {
      'appName': 'فاضی فرےگرینسز ایڈمن',
      'brandTagline': 'لگژری خوشبوؤں کی انوینٹری اور کیٹلاگ کنٹرول',
      'loginTitle': 'خوش آمدید',
      'loginSubtitle':
          'فاضی فرےگرینسز ایڈمن پینل منیج کرنے کے لیے سائن اِن کریں۔',
      'username': 'یوزرنیم',
      'password': 'پاس ورڈ',
      'signIn': 'سائن اِن',
      'demoHint':
          'اس UI مرحلے میں کوئی بھی خالی نہ ہونے والا یوزرنیم اور پاس ورڈ استعمال کریں۔',
      'dashboard': 'ڈیش بورڈ',
      'perfumes': 'پرفیومز',
      'categories': 'کیٹیگریز',
      'settings': 'سیٹنگز',
      'logout': 'لاگ آؤٹ',
      'theme': 'تھیم',
      'language': 'زبان',
      'english': 'انگریزی',
      'urdu': 'اردو',
      'darkMode': 'ڈارک',
      'lightMode': 'لائٹ',
      'overview': 'جائزہ',
      'totalPerfumes': 'کل پرفیومز',
      'availableSizes': 'دستیاب سائز',
      'outOfStockSizes': 'آؤٹ آف اسٹاک سائز',
      'totalCategories': 'کل کیٹیگریز',
      'inventoryStatus': 'انوینٹری اسٹیٹس',
      'catalogHighlights': 'کیٹلاگ ہائی لائٹس',
      'managePerfumes': 'پرفیومز منیج کریں',
      'addPerfume': 'پرفیوم شامل کریں',
      'editPerfume': 'پرفیوم ایڈٹ کریں',
      'deletePerfume': 'پرفیوم حذف کریں',
      'deleteConfirmation': 'کیا آپ واقعی اس آئٹم کو حذف کرنا چاہتے ہیں؟',
      'cancel': 'منسوخ',
      'delete': 'حذف کریں',
      'save': 'محفوظ کریں',
      'nameEnglish': 'نام (انگریزی)',
      'nameUrdu': 'نام (اردو)',
      'brand': 'برانڈ / ہاؤس',
      'descriptionEnglish': 'تفصیل (انگریزی)',
      'descriptionUrdu': 'تفصیل (اردو)',
      'topNotes': 'ٹاپ نوٹس',
      'middleNotes': 'مڈل نوٹس',
      'baseNotes': 'بیس نوٹس',
      'gender': 'جینڈر',
      'type': 'قسم',
      'sizes': 'سائزز',
      'price': 'قیمت',
      'availability': 'دستیابی',
      'images': 'امیجز',
      'imageUrlsHint': 'کاما سے الگ امیج URLs یا پلیس ہولڈرز',
      'boxPack': 'باکس پیک',
      'decanted': 'ڈیکینٹڈ',
      'men': 'مرد',
      'women': 'خواتین',
      'unisex': 'یونیسیکس',
      'inStock': 'دستیاب',
      'outOfStock': 'ختم',
      'quickActions': 'فوری ایکشنز',
      'manageCategories': 'کیٹیگریز منیج کریں',
      'configureSettings': 'سیٹنگز ترتیب دیں',
      'brands': 'برانڈز',
      'genderTags': 'جینڈر ٹیگز',
      'addBrand': 'برانڈ شامل کریں',
      'addGenderTag': 'جینڈر ٹیگ شامل کریں',
      'whatsAppNumber': 'واٹس ایپ نمبر',
      'adminPassword': 'ایڈمن پاس ورڈ',
      'updateSettings': 'سیٹنگز اپڈیٹ کریں',
      'currentPassword': 'موجودہ پاس ورڈ',
      'newPassword': 'نیا پاس ورڈ',
      'confirmPassword': 'پاس ورڈ کی تصدیق',
      'loginFailed':
          'جاری رکھنے کے لیے یوزرنیم اور پاس ورڈ دونوں درج کریں۔',
      'settingsSaved': 'UI پروٹوٹائپ کے لیے سیٹنگز اپڈیٹ ہو گئیں۔',
      'brandSaved': 'کیٹیگری ڈیٹا اپڈیٹ ہو گیا۔',
      'perfumeSaved': 'پرفیوم کیٹلاگ اپڈیٹ ہو گیا۔',
      'searchPlaceholder': 'پرفیومز، برانڈز یا نوٹس تلاش کریں',
      'adminPanel': 'ایڈمن پینل',
      'mockedAuth': 'پہلے مرحلے کے لیے موکڈ آتھ فلو فعال ہے۔',
      'noItems': 'ابھی کچھ موجود نہیں۔',
      'collection': 'کلیکشن',
      'notes': 'نوٹس',
      'productImages': 'پروڈکٹ امیجز',
      'size5ml': '5ml',
      'size10ml': '10ml',
      'size30ml': '30ml',
      'size50ml': '50ml',
      'addEntry': 'اندراج شامل کریں',
      'close': 'بند کریں',
      'inventoryMix': 'انوینٹری مکس',
      'activeCatalog': 'فعال کیٹلاگ',
      'responsiveHint':
          'ڈیسک ٹاپ، ٹیبلیٹ اور کمپیکٹ ویب لے آؤٹ کے لیے موزوں۔',
    },
  };

  String get localeCode => _localizedValues.containsKey(locale.languageCode)
      ? locale.languageCode
      : 'en';

  String text(String key) => _localizedValues[localeCode]![key] ?? key;

  TextDirection get textDirection =>
      localeCode == 'ur' ? TextDirection.rtl : TextDirection.ltr;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales.any(
        (supportedLocale) => supportedLocale.languageCode == locale.languageCode,
      );

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AppLocalizations(locale));

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
