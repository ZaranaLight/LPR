import 'package:lpr_driver/lpr_driver.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    Constants.isTablet = MediaQuery.of(context).size.width > 600;
    Constants.deviceHeight = MediaQuery.of(context).size.height;
    Constants.deviceWidth = MediaQuery.of(context).size.width;
    Constants.safeAreaPadding = MediaQuery.of(context).padding;
    return BlocProvider<AppCubit>(
      create: (context) => AppCubit(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          return OKToast(
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: state.locale,
              initialRoute: RouteManager.initialRoute,
              onGenerateRoute: RouteManager.onGenerateRoute,
              theme: ThemeData(
                scaffoldBackgroundColor: ColorRes.scaffoldBGColor,
                scrollbarTheme: ScrollbarThemeData(
                  thumbColor: WidgetStateProperty.all(ColorRes.greyShade9),
                  trackColor: WidgetStateProperty.all(ColorRes.greyShade9),
                  trackBorderColor: WidgetStateProperty.all(
                    ColorRes.greyShade9,
                  ),
                ),
                colorScheme: const ColorScheme.light().copyWith(
                  primary: ColorRes.primary,
                  secondary: ColorRes.black,
                  surface: ColorRes.white,
                ),
                fontFamily: AssetRes.plusJakartaSans,
              ),
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
            ),
          );
        },
      ),
    );
  }
}
