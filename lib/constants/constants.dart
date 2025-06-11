import 'package:lpr_driver/lpr_driver.dart';

class Constants {
  static bool isTablet = false;
  static const double figmaPageHeight = 844;
  static const double figmaPageWidth = 390;
  static double deviceHeight = 0;
  static double deviceWidth = 0;
  static EdgeInsets safeAreaPadding = EdgeInsets.zero;
  static double horizontalPadding =  isTablet ? 15.pw : 25.pw;
}
