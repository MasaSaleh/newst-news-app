class CountryModel {
  final String code;
  final String nameEn;
  final String nameAr;

  const CountryModel(this.code, this.nameEn, this.nameAr);

  String get flag {
    const base = 0x1F1E6;
    return String.fromCharCodes(
      code.toUpperCase().codeUnits.map((c) => base + c - 0x41),
    );
  }

  String name(bool isArabic) => isArabic ? nameAr : nameEn;

  static const CountryModel defaultCountry = CountryModel('us', 'United States', 'الولايات المتحدة');

  static CountryModel byCode(String? code) {
    return countries.firstWhere(
      (c) => c.code == code,
      orElse: () => defaultCountry,
    );
  }

  static const List<CountryModel> countries = [
    CountryModel('ae', 'United Arab Emirates', 'الإمارات'),
    CountryModel('ar', 'Argentina', 'الأرجنتين'),
    CountryModel('at', 'Austria', 'النمسا'),
    CountryModel('au', 'Australia', 'أستراليا'),
    CountryModel('be', 'Belgium', 'بلجيكا'),
    CountryModel('bg', 'Bulgaria', 'بلغاريا'),
    CountryModel('br', 'Brazil', 'البرازيل'),
    CountryModel('ca', 'Canada', 'كندا'),
    CountryModel('ch', 'Switzerland', 'سويسرا'),
    CountryModel('cn', 'China', 'الصين'),
    CountryModel('co', 'Colombia', 'كولومبيا'),
    CountryModel('cu', 'Cuba', 'كوبا'),
    CountryModel('cz', 'Czechia', 'التشيك'),
    CountryModel('de', 'Germany', 'ألمانيا'),
    CountryModel('eg', 'Egypt', 'مصر'),
    CountryModel('fr', 'France', 'فرنسا'),
    CountryModel('gb', 'United Kingdom', 'المملكة المتحدة'),
    CountryModel('gr', 'Greece', 'اليونان'),
    CountryModel('hk', 'Hong Kong', 'هونغ كونغ'),
    CountryModel('hu', 'Hungary', 'المجر'),
    CountryModel('id', 'Indonesia', 'إندونيسيا'),
    CountryModel('ie', 'Ireland', 'أيرلندا'),
    CountryModel('il', 'Israel', 'إسرائيل'),
    CountryModel('in', 'India', 'الهند'),
    CountryModel('it', 'Italy', 'إيطاليا'),
    CountryModel('jp', 'Japan', 'اليابان'),
    CountryModel('kr', 'South Korea', 'كوريا الجنوبية'),
    CountryModel('lt', 'Lithuania', 'ليتوانيا'),
    CountryModel('lv', 'Latvia', 'لاتفيا'),
    CountryModel('ma', 'Morocco', 'المغرب'),
    CountryModel('mx', 'Mexico', 'المكسيك'),
    CountryModel('my', 'Malaysia', 'ماليزيا'),
    CountryModel('ng', 'Nigeria', 'نيجيريا'),
    CountryModel('nl', 'Netherlands', 'هولندا'),
    CountryModel('no', 'Norway', 'النرويج'),
    CountryModel('nz', 'New Zealand', 'نيوزيلندا'),
    CountryModel('ph', 'Philippines', 'الفلبين'),
    CountryModel('pl', 'Poland', 'بولندا'),
    CountryModel('pt', 'Portugal', 'البرتغال'),
    CountryModel('ro', 'Romania', 'رومانيا'),
    CountryModel('rs', 'Serbia', 'صربيا'),
    CountryModel('ru', 'Russia', 'روسيا'),
    CountryModel('sa', 'Saudi Arabia', 'السعودية'),
    CountryModel('se', 'Sweden', 'السويد'),
    CountryModel('sg', 'Singapore', 'سنغافورة'),
    CountryModel('si', 'Slovenia', 'سلوفينيا'),
    CountryModel('sk', 'Slovakia', 'سلوفاكيا'),
    CountryModel('th', 'Thailand', 'تايلاند'),
    CountryModel('tr', 'Türkiye', 'تركيا'),
    CountryModel('tw', 'Taiwan', 'تايوان'),
    CountryModel('ua', 'Ukraine', 'أوكرانيا'),
    CountryModel('us', 'United States', 'الولايات المتحدة'),
    CountryModel('ve', 'Venezuela', 'فنزويلا'),
    CountryModel('za', 'South Africa', 'جنوب أفريقيا'),
  ];
}
