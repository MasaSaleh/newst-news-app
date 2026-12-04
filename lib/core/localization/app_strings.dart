import 'package:flutter/widgets.dart';

class AppStrings {
  static const List<Locale> supportedLocales = [Locale('en'), Locale('ar')];

  static const Map<String, Map<String, String>> _dictionaries = {
    'ar': _ar,
  };

  static String translate(String key, String languageCode) {
    return _dictionaries[languageCode]?[key] ?? key;
  }

  static const Map<String, String> _ar = {
    'Skip': 'تخطي',
    'Next': 'التالي',
    'Get Started': 'ابدأ الآن',
    'Trending News': 'الأخبار الرائجة',
    'Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what’s trending right now!':
        'ابقَ على اطلاع بأهم الأخبار العاجلة في عرض مميز. اسحب لتكتشف الأكثر رواجاً الآن!',
    'Pick What You Love': 'اختر ما تحب',
    'No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds':
        'لا مزيد من التصفح بلا نهاية! اختر مواضيعك المفضلة مثل التقنية والسياسة والرياضة واحصل على أخبار تناسبك خلال ثوانٍ',
    'Save It. Read It Later. Stay Smart.': 'احفظه. اقرأه لاحقاً. ابقَ مطّلعاً.',
    'Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!':
        'وجدت شيئاً مثيراً؟ اضغط على أيقونة الحفظ وارجع إليه في أي وقت. لن تفقد خبراً مهماً بعد اليوم!',

    'Welcome to Newts': 'أهلاً بك في نيوست',
    'Email': 'البريد الإلكتروني',
    'Password': 'كلمة المرور',
    'Confirm Password': 'تأكيد كلمة المرور',
    'Sign In': 'تسجيل الدخول',
    'Sign Up': 'إنشاء حساب',
    "Don't have an account ?": 'ليس لديك حساب؟',
    'Have an account ?': 'لديك حساب؟',
    'Please enter your email': 'الرجاء إدخال البريد الإلكتروني',
    'Please enter a valid email': 'الرجاء إدخال بريد إلكتروني صحيح',
    'Please enter your password': 'الرجاء إدخال كلمة المرور',
    'Password must be at least 6 characters': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
    'Please confirm your password': 'الرجاء تأكيد كلمة المرور',
    'Passwords do not match': 'كلمتا المرور غير متطابقتين',

    'Home': 'الرئيسية',
    'Search': 'بحث',
    'Bookmark': 'المحفوظات',
    'Profile': 'الملف الشخصي',

    'Categories': 'التصنيفات',
    'View all': 'عرض الكل',
    'Top News': 'أهم الأخبار',
    'Politics': 'سياسة',
    'Tech': 'تقنية',
    'Business': 'أعمال',
    'Sports': 'رياضة',
    'Health': 'صحة',
    'Science': 'علوم',
    'Trending': 'رائج',
    'No news found': 'لا توجد أخبار',
    'Try again': 'حاول مرة أخرى',

    'The connection timed out. Please try again.': 'انتهت مهلة الاتصال. حاول مرة أخرى.',
    'No internet connection.': 'لا يوجد اتصال بالإنترنت.',
    'Something went wrong. Please try again.': 'حدث خطأ ما. حاول مرة أخرى.',

    'News Details': 'تفاصيل الخبر',
    'By': 'بقلم',
    'No details available for this article.': 'لا توجد تفاصيل لهذا الخبر.',
    'Read full article': 'اقرأ الخبر كاملاً',
    'Could not open the article': 'تعذّر فتح الخبر',

    'Type at least 2 letters to search': 'اكتب حرفين على الأقل للبحث',
    'No results for': 'لا توجد نتائج لـ',

    'All': 'الكل',
    'No saved news yet.\nTap the bookmark icon on any news to save it.':
        'لا توجد أخبار محفوظة بعد.\nاضغط على أيقونة الحفظ في أي خبر لحفظه.',
    'Saved to bookmarks': 'تم الحفظ في المحفوظات',
    'Removed from bookmarks': 'تمت الإزالة من المحفوظات',

    'Profile Info': 'معلومات الحساب',
    'Personal Info': 'المعلومات الشخصية',
    'Language': 'اللغة',
    'Country': 'الدولة',
    'Terms & Conditions': 'الشروط والأحكام',
    'Logout': 'تسجيل الخروج',
    'User Name': 'اسم المستخدم',
    'Phone': 'رقم الهاتف',
    'Save': 'حفظ',
    'Saved': 'تم الحفظ',
    'Select your language': 'اختر لغتك',
    'Select your country': 'اختر دولتك',
    'Please enter your name': 'الرجاء إدخال الاسم',
    'Are you sure you want to log out?': 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
    'Cancel': 'إلغاء',
    'Coming soon': 'قريباً',
    'Take a photo': 'التقاط صورة',
    'Choose from gallery': 'اختيار من المعرض',
    'Terms text':
        'باستخدامك لتطبيق نيوست فإنك توافق على أن الأخبار المعروضة مصدرها NewsAPI والمواقع الإخبارية التابعة لها، '
        'وأن التطبيق لا يتحمل مسؤولية محتواها. نحن نحفظ بياناتك (الاسم والبريد والمحفوظات) على جهازك فقط '
        'ولا نرسلها لأي جهة. يمكنك حذفها في أي وقت بتسجيل الخروج أو حذف التطبيق.',
  };
}

extension TranslateExtension on BuildContext {
  String tr(String key) {
    return AppStrings.translate(key, Localizations.localeOf(this).languageCode);
  }

  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
}
