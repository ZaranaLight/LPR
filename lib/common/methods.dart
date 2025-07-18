import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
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

String formatRemainingDistance(int meters) {
  if (meters >= 1000) {
    final double kilometers = meters / 1000;
    // Using toStringAsFixed to round to 1 decimal place for kilometers.
    return '${kilometers.toStringAsFixed(1)} km';
  } else {
    return '$meters m';
  }
}

String formatRemainingDuration(Duration duration) {
  // Get total number of hours, minutes, and seconds.
  final int hours = duration.inHours;
  final int minutes = duration.inMinutes.remainder(60);
  final int seconds = duration.inSeconds.remainder(60);

  // Build the output based on the conditions.
  if (hours > 0) {
    // When hours are present, format as "HH:MM".
    return '$hours hours $minutes minutes';
  } else if (minutes > 5) {
    // Otherwise, format as "MM" minutes.
    return '$minutes minutes';
  } else if (minutes > 0) {
    // When there are fewer than 5 minutes, format as "MM:SS".
    return '$minutes minutes $seconds seconds';
  } else {
    // When there are fewer than 1 minutes, format as "SS".
    return '$seconds seconds';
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
  await PrefService.removeKey(PrefKeys.isOnBoarding);
  await PrefService.removeKey(PrefKeys.amStopWaitingTime);
  await PrefService.removeKey(PrefKeys.pmStopWaitingTime);
}

Future<LatLng> getCurrentLocation() async {
  Position position = await Geolocator.getCurrentPosition(
    locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
  );
  GlobalData.latitude = position.latitude;
  GlobalData.longitude = position.longitude;

  return LatLng(latitude: GlobalData.latitude, longitude: GlobalData.longitude);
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

Future<void> loadAssetImage(String image) async {
  await loadImage(AssetImage(image));
}

Future<void> loadImage(ImageProvider provider) {
  final config = ImageConfiguration(
    bundle: rootBundle,
    devicePixelRatio: 1,
    platform: defaultTargetPlatform,
  );
  final Completer<void> completer = Completer();
  final ImageStream stream = provider.resolve(config);

  late final ImageStreamListener listener;

  listener = ImageStreamListener(
    (ImageInfo image, bool sync) {
      debugPrint("Image ${image.debugLabel} finished loading");
      completer.complete();
      stream.removeListener(listener);
    },
    onError: (dynamic exception, StackTrace? stackTrace) {
      completer.complete();
      stream.removeListener(listener);
      FlutterError.reportError(
        FlutterErrorDetails(
          context: ErrorDescription('image failed to load'),
          library: 'image resource service',
          exception: exception,
          stack: stackTrace,
          silent: true,
        ),
      );
    },
  );

  stream.addListener(listener);
  return completer.future;
}

Map? getMapFromStr(String? str) {
  if (str == null) {
    return null;
  }
  try {
    final data = jsonDecode(str);
    if (data is Map) {
      return data;
    }
    return null;
  } catch (e) {
    return null;
  }
}