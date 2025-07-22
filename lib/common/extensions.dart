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
    final hasSymbol = contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\[\]\\/~`+=-]'));

    return hasMinLength && hasUppercase && hasLowercase && hasNumber && hasSymbol;
  }
}

String getStudentTripStatus(Stop? studentStop, int studentId) {
  if(studentStop == null) return 'pending';

  /// studentStatusId is the status of the student at the stop
  /// 1 = Planned, 2 = Completed, 3 = No Show Request, 4 = Missed, 5 = Waiting
  /// 1,2,3,4 are from the API, 5 is from the app logic

  final stopType = studentStop.stopType;
  final studentStatusId = studentStop.studentsList?.firstWhereOrNull((student) => student.studentId == studentId)?.studentTripStatusId;
  return stopType == 'Pickup' && studentStatusId == 1
      ? 'pending' : stopType == 'Pickup' && studentStatusId == 5
      ? 'waiting' : stopType == 'Pickup' && studentStatusId == 4
      ? 'no_show' : stopType == 'Pickup' && studentStatusId == 3
      ? 'no_show_request' : stopType == 'Pickup' && studentStatusId == 2
      ? 'pickup' : stopType == 'Dropoff' && studentStatusId == 2
      ? 'drop_off' : 'pending';
}

extension TripStatusExtension on String {
  TripStatus toTripStatus() {
    switch (toLowerCase()) {
      case 'pending':
        return TripStatus.pending;
      case 'in-progress':
        return TripStatus.active;
      case 'success':
        return TripStatus.success;
      case 'cancelled':
        return TripStatus.cancelled;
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
      case TripStatus.pending:
        return ColorRes.beige;
      case TripStatus.success:
        return ColorRes.darkGrey;
      case TripStatus.cancelled:
        return ColorRes.red2;
    }
  }

  Color get opacityColor {
    switch (this) {
      case TripStatus.active:
        return ColorRes.lightGreen;
      case TripStatus.pending:
        return ColorRes.lightPrimaryColor;
      case TripStatus.success:
        return ColorRes.lightGray3;
      case TripStatus.cancelled:
        return ColorRes.lightRed;
    }
  }
}

extension StudentStatusExtension on String {
  StudentStatus toStudentStatus() {
    switch (toLowerCase()) {
      case 'pickup':
        return StudentStatus.pickup;
      case 'drop_off':
        return StudentStatus.dropOff;
      case 'no_show':
        return StudentStatus.noShow;
      case 'no_show_request':
        return StudentStatus.noShowRequest;
      case 'pending':
        return StudentStatus.pending;
      default:
        throw Exception('Unknown StudentStatus: $this');
    }
  }
}

extension StudentStatusColorExtension on StudentStatus {
  debugPrint(String message) {
    debugPrint('StudentStatus: $this, Message: $message');
  }

  Color get color {
    switch (this) {
      case StudentStatus.pickup:
        return ColorRes.green;
      case StudentStatus.dropOff:
        return ColorRes.green;
      case StudentStatus.noShow:
        return ColorRes.beige;
      case StudentStatus.noShowRequest:
        return ColorRes.beige;
      case StudentStatus.pending:
        return ColorRes.darkGrey;
    }
  }

  Color get opacityColor {
    switch (this) {
      case StudentStatus.pickup:
        return ColorRes.lightGreen;
      case StudentStatus.dropOff:
        return ColorRes.lightGreen;
      case StudentStatus.noShow:
        return ColorRes.lightPrimaryColor;
      case StudentStatus.noShowRequest:
        return ColorRes.lightPrimaryColor;
      case StudentStatus.pending:
        return ColorRes.lightGray3;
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

extension DurationFormatExtension on Duration {
  /// Converts a duration into "07:15" or "00:15"

  String formatDuration() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(inMinutes.remainder(60));
    final seconds = twoDigits(inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}


String capitalizeEnum(dynamic enumValue) {
  final nameList = enumValue.toString().split('_');

  String name = '';
  for (var nameItem in nameList) {
    name += '${nameItem[0].toUpperCase() + nameItem.substring(1)} ';
  }
  return name;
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
      return DateFormat("yyyy-MM-ddTHH:mm:ss+0000").format(toUtc());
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
