import 'package:flutter/widgets.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../localization/app_strings.dart';

class TimeFormatter {
  static void init() {
    timeago.setLocaleMessages('ar', timeago.ArMessages());
  }

  static String long(BuildContext context, DateTime? date) {
    if (date == null) return '';
    return timeago.format(date, locale: context.isArabic ? 'ar' : 'en');
  }

  static String short(BuildContext context, DateTime? date) {
    if (date == null) return '';
    final ar = context.isArabic;
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return ar ? 'الآن' : 'now';
    if (diff.inMinutes < 60) return ar ? 'منذ ${diff.inMinutes} د' : '${diff.inMinutes} m ago';
    if (diff.inHours < 24) return ar ? 'منذ ${diff.inHours} س' : '${diff.inHours} h ago';
    if (diff.inDays < 7) return ar ? 'منذ ${diff.inDays} ي' : '${diff.inDays} d ago';
    return '${date.day}/${date.month}/${date.year}';
  }
}
