import 'package:intl/intl.dart';
import 'package:lpr_driver/common/widget/app_bottom_sheet.dart';
import 'package:lpr_driver/lpr_driver.dart';

void hideKeyboard({BuildContext? context}) {
  context ??= navigatorKey.currentContext;
  if (context == null) {
    return;
  }
  if (FocusScope.of(context).hasFocus) {
    FocusScope.of(context).requestFocus(FocusNode());
  }
}

String formatDateRange(DateTime start, DateTime end) {
  final startMonthYear = DateFormat('MMM yyyy').format(start);
  final endMonthYear = DateFormat('MMM yyyy').format(end);

  final startFormat = DateFormat('MMM dd'); // e.g. Apr 02
  final endFormat = DateFormat('MMM dd, yyyy'); // e.g. May 01, 2025

  // If both months and years are same
  if (startMonthYear == endMonthYear) {
    return '${startFormat.format(start)} – ${DateFormat('MMM dd, yyyy').format(end)}';
  }

  // If month/year differs
  return '${startFormat.format(start)} – ${endFormat.format(end)}';
}

Future<void> logoutUser() async {
  await PrefService.removeKey(PrefKeys.tokens);
  await PrefService.removeKey(PrefKeys.tokenType);
  await PrefService.removeKey(PrefKeys.userData);
}

Future<bool> checkLocationPermission(BuildContext context) async {
  final permission = await Permission.location.request();
  if (!context.mounted) return false;
  if (permission.isGranted || permission.isLimited) {
    return true;
  } else if (permission.isDenied ||
      permission.isPermanentlyDenied ||
      permission.isRestricted) {
    openAppBottomShit(
      context: context,
      title: context.l10n?.locationPermission,
      content: context.l10n?.locationPermissionContent,
      btnText: context.l10n?.openSettings,
      image: AssetRes.locationIcon,
      imgColor: ColorRes.black,
      // Replace with relevant asset if needed
      onBtnTap: () {
        openAppSettings();
        context.navigator.pop();
      },
    );
    return false;
  }
  return false;
}
