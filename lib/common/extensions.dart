import 'package:intl/intl.dart';
import 'package:lpr_driver/lpr_driver.dart';

extension DateTimeFormat on DateTime {
  String formatDateFromDateTime() {
    final formattedDate = DateFormat('dd MMM yyyy').format(this);
    return formattedDate;
  }

  String chatMsgFormattedDateTime() {
    final formattedDate = DateFormat('hh:mm a').format(this);
    return formattedDate;
  }
}

extension ValidationExt on String {
  bool isEmailValid() {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(this);
  }

  bool isPhoneValid() {
    return RegExp(r"(^(?:[+0]9)?[0-9]{10,12}$)").hasMatch(this);
  }

  bool isValidPassword() {
    final hasMinLength = length >= 8;
    final hasUppercase = contains(RegExp(r'[A-Z]'));
    final hasLowercase = contains(RegExp(r'[a-z]'));
    final hasNumber = contains(RegExp(r'[0-9]'));
    final hasSymbol = contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\[\]\\/~`+=-]'));

    return hasMinLength &&
        hasUppercase &&
        hasLowercase &&
        hasNumber &&
        hasSymbol;
  }
}

extension TripStatusExtension on String {
  TripStatus toTripStatus() {
    switch (toLowerCase()) {
      case 'upcoming':
        return TripStatus.upcoming;
      case 'active':
        return TripStatus.active;
      case 'completed':
        return TripStatus.completed;
      case 'cancelled':
        return TripStatus.cancelled;
      case 'pending':
        return TripStatus.pending;
      default:
        throw Exception('Unknown TripStatus: $this');
    }
  }
}

extension TripStatusColorExtension on TripStatus {
  debugPrint(String message) {
    debugPrint('TripStatus: $this, Message: $message');
  }

  Color get color {
    switch (this) {
      case TripStatus.active:
        return ColorRes.green;
      case TripStatus.upcoming:
        return ColorRes.primary2;
      case TripStatus.completed:
        return ColorRes.darkGrey;
      case TripStatus.cancelled:
        return ColorRes.red2;
      case TripStatus.pending:
        return ColorRes.primary2;
    }
  }

  Color get opacityColor {
    switch (this) {
      case TripStatus.active:
        return ColorRes.lightGreen;
      case TripStatus.upcoming:
        return ColorRes.lightPrimaryColor;
      case TripStatus.completed:
        return ColorRes.lightGray3;
      case TripStatus.cancelled:
        return ColorRes.lightRed;
      case TripStatus.pending:
        return ColorRes.lightPrimaryColor;
    }
  }
}

extension TimeFormatExtension on String {
  /// Converts a string like "07:15:00" into "07:15 AM" or "07:15 PM"
  String toAmPmTime() {
    try {
      final parsedTime = DateFormat("HH:mm:ss").parse(this);
      return DateFormat("hh:mm a").format(parsedTime); // 12-hr format
    } catch (e) {
      return this; // fallback in case of error
    }
  }
}


String capitalizeEnum(dynamic enumValue) {
  final name = enumValue.toString().split('.').last;
  return name[0].toUpperCase() + name.substring(1);
}

extension StringFormatingExt on String {
  Color? get toColor {
    try {
      String colorString = this;
      // Remove the '#' if it exists
      colorString = colorString.replaceFirst('#', '');

      // If it's a 6-character color, add full opacity (FF)
      if (colorString.length == 6) {
        colorString = 'FF$colorString';
      }

      // Convert hex to integer and create a Color object
      return Color(int.parse(colorString, radix: 16));
    } catch (e) {
      return null;
    }
  }

  double? get tryDouble {
    try {
      final value = double.tryParse(this);
      if (value != null && !value.isNaN) {
        return value;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  int? get tryInt {
    try {
      final value = int.tryParse(this);
      if (value != null && !value.isNaN) {
        return value;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  DateTime? get tryDateTimeFromUtc {
    try {
      return DateFormat("yyyy-MM-dd hh:mm:ss").tryParse(this, true);
    } catch (e) {
      return null;
    }
  }

  DateTime? get tryDate {
    try {
      return DateFormat("yyyy-MM-dd").tryParse(this);
    } catch (e) {
      return null;
    }
  }

  DateTime? get tryDateDdMmmmYyyy {
    try {
      return DateFormat("dd MMMM yyyy").tryParse(this);
    } catch (e) {
      return null;
    }
  }
}

extension NumFormatingExt on num {
  String? get toAmount {
    try {
      final formatter = NumberFormat('#,##,###');
      return formatter.format(this);
    } catch (e) {
      return null;
    }
  }
}

extension DateFormatingExt on DateTime {
  String? get toYyyyMmDd {
    try {
      return DateFormat("yyyy-MM-dd").format(this);
    } catch (e) {
      return null;
    }
  }
  String? get toDdMmYyyy {
    try {
      return DateFormat("dd/MM/yyyy").format(this);
    } catch (e) {
      return null;
    }
  }

  String? get toDdMmmYyyy {
    try {
      return DateFormat("dd MMM, yyyy").format(this);
    } catch (e) {
      return null;
    }
  }

  String? get toDdMmmmYyyy {
    try {
      return DateFormat("dd MMMM yyyy").format(this);
    } catch (e) {
      return null;
    }
  }

  String? get toMmmDdYyyy {
    try {
      return DateFormat("MMM dd, yyyy").format(this);
    } catch (e) {
      return null;
    }
  }

  String? get toYyyyMmDdHhMmSsUtc {
    try {
      return DateFormat("yyyy-MM-dd HH:mm:ss").format(toUtc());
    } catch (e) {
      return null;
    }
  }

  String? get formatTime {
    return DateFormat('hh:mm a').format(this); // Example: 10:00 AM
  }
}

extension NavigatorExtention on BuildContext {
  AppLocalizations? get l10n => AppLocalizations.of(this);

  NavigatorState get navigator => Navigator.of(this);

  Object? get args => ModalRoute.of(this)?.settings.arguments;
}

extension NumUtils on num {
  Duration get milliseconds => Duration(microseconds: (this * 1000).round());

  Duration get seconds => Duration(milliseconds: (this * 1000).round());

  Duration get minutes =>
      Duration(seconds: (this * Duration.secondsPerMinute).round());

  Duration get hours =>
      Duration(minutes: (this * Duration.minutesPerHour).round());

  Duration get days => Duration(hours: (this * Duration.hoursPerDay).round());
}

extension SpaceExtention on num {
  /// Vertical Space
  Widget get spaceVertical => SizedBox(height: toDouble());

  /// Horizontal Space
  Widget get spaceHorizontal => SizedBox(width: toDouble());
}

/// IterableExtension
extension IterableExtension<T> on Iterable<T> {
  /// The first element satisfying [test], or `null` if there are none.
  T? firstWhereOrNull(bool Function(T element) test) {
    for (var element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

/// DoubleExtension
extension DoubleExtension on double {
  /// prettify
  String get prettify =>
      // toStringAsFixed guarantees the specified number of fractional
      // digits, so the regular expression is simpler than it would need to
      // be for more general cases.
      toStringAsFixed(2).replaceFirst(RegExp(r'\.?0*$'), '');
}
