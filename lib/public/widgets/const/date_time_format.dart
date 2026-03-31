import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class DateTimeFormat {
  /// يتم تشغيل التهيئة مرة واحدة فقط
  static bool _initialized = false;

  static Future<void> _init() async {
    if (!_initialized) {
      await initializeDateFormatting("en", null);
      _initialized = true;
    }
  }

  // ---------------------------------------------------------------------------
  // 1) تنسيق TimeOfDay إلى String
  // ---------------------------------------------------------------------------
  static String formatTime(TimeOfDay time, {String? format}) {
    _init();
    final dateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      time.hour,
      time.minute,
    );
    return DateFormat(format ?? 'HH:mm a', 'en_US').format(dateTime);
  }

  // ---------------------------------------------------------------------------
  // 2) تنسيق String تاريخ (yyyy-MM-dd → أي فورمات)
  // ---------------------------------------------------------------------------
  static String dateFormat(String dateString, {String? format}) {
    _init();
    final date = DateFormat("yyyy-MM-dd").parse(dateString);
    return DateFormat(format ?? "dd/MM/yyyy").format(date);
  }

  // ---------------------------------------------------------------------------
  // 3) إضافة ":00" لوقت نصّي
  // ---------------------------------------------------------------------------
  static String formatStringTime(String time) {
    final startTime = time.split(" ")[0];
    return "$startTime:00";
  }

  // ---------------------------------------------------------------------------
  // 4) تنسيق DateTime → timeAgo أو فورمات عادي
  // ---------------------------------------------------------------------------
  static String formatDate(DateTime? dateTime, {String? format}) {
    _init();
    if (dateTime == null) return '';

    if (format == 'timeAgo') {
      final diff = DateTime.now().difference(dateTime);

      if (diff.inSeconds < 60) return 'Just now';
      if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
      if (diff.inHours < 24) {
        return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
      }
      if (diff.inDays < 7) {
        return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
      }

      if (diff.inDays < 30) {
        final weeks = (diff.inDays / 7).floor();
        return '$weeks week${weeks > 1 ? 's' : ''} ago';
      }

      if (diff.inDays < 365) {
        final months = (diff.inDays / 30).floor();
        return '$months month${months > 1 ? 's' : ''} ago';
      }

      final years = (diff.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }

    return DateFormat(format ?? "dd/MM/yyyy HH:mm a", 'en_US').format(dateTime);
  }

  // ---------------------------------------------------------------------------
  // 5) تحويل أي String تاريخ—بفورمات مخصص—ثم تنسيقه
  // ---------------------------------------------------------------------------
  static String formatStringDate(
    String dateString, {
    String? format,
    String? pattern,
    bool isFormatted = false,
  }) {
    _init();

    final date = isFormatted
        ? DateTime.parse(dateString)
        : parseCustomDate(dateString, pattern: pattern);

    return DateFormat(format ?? "dd/MM/yyyy", 'en_US').format(date);
  }

  // ---------------------------------------------------------------------------
  // 6) تحويل String تاريخ بأي Pattern إلى DateTime
  // مثال pattern: "/" أو "-"
  // ---------------------------------------------------------------------------
  static DateTime parseCustomDate(String dateString, {String? pattern}) {
    final splitter = pattern ?? " ";
    final onlyDate = dateString.split(splitter)[0];

    final parts = onlyDate.split(pattern ?? "/");
    final day = parts[0];
    final month = parts[1];
    final year = parts[2];

    return DateTime.parse("$year-$month-$day 00:00:00");
  }
}
