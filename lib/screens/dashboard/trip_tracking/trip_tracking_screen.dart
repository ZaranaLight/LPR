import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_tracking/map_navigation_screen.dart';

class TripTrackingScreen extends StatelessWidget {
  const TripTrackingScreen({super.key});

  static const routeName = "trip_tracking";

  static Widget builder(BuildContext context) {
    final argsModel = context.args is TripDetailArgs
        ? context.args as TripDetailArgs
        : null;

    return BlocProvider<TripTrackingCubit>(
      create: (c) => TripTrackingCubit(argsModel),
      child: TripTrackingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body: BlocBuilder<TripTrackingCubit, TripTrackingState>(
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: [
                /// Back Button
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Constants.horizontalPadding,
                  ),
                  child: Column(
                    children: [
                      /// space
                      9.ph.spaceVertical,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              decoration: BoxDecoration(
                                color: ColorRes.white,
                                borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(30),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    // subtle shadow
                                    offset: Offset(0, 4),
                                    // horizontal, vertical
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: Ink(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(30),
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(30),
                                    ),
                                    onTap: () => context.navigator.pop(true),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: 8.ph,
                                        right: 11.pw,
                                        left: 8.pw,
                                        bottom: 8.ph,
                                      ),
                                      child: SvgAsset(
                                        imagePath: AssetRes.backIcon,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              decoration: BoxDecoration(
                                color: ColorRes.white,
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(30),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    // subtle shadow
                                    offset: Offset(0, 4),
                                    // horizontal, vertical
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: Ink(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(30),
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(30),
                                    ),
                                    onTap: context
                                        .read<TripTrackingCubit>()
                                        .onPageChanged,
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: 6.ph,
                                        right: 6.pw,
                                        left: 6.pw,
                                        bottom: 6.ph,
                                      ),
                                      child: SvgAsset(
                                        imagePath: AssetRes.flipIcon,
                                        height: 17.pw,
                                        color: ColorRes.black5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      /// space
                      9.ph.spaceVertical,
                    ],
                  ),
                ),

                Expanded(
                  child: Stack(
                    children: [
                      MapNavigationScreen(parentContext: context),
                      AnimatedSwitcher(
                        duration: 300.milliseconds,
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          final rotateAnim = Tween(begin: pi, end: 0.0).animate(animation);
                          final opacityAnim = Tween<double>(begin: 0.0, end: 1.0).animate(animation);

                          return AnimatedBuilder(
                            animation: rotateAnim,
                            child: child,
                            builder: (context, child) {
                              final isUnder = (ValueKey(state.pageIndex) != child?.key);

                              var tilt = ((animation.value - 0.5).abs() - 0.5) * 0.003;
                              tilt *= isUnder ? -1.0 : 1.0;

                              return Opacity(
                                opacity: opacityAnim.value,
                                child: Transform(
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.001)
                                    ..rotateY(rotateAnim.value + tilt),
                                  alignment: Alignment.center,
                                  child: child,
                                ),
                              );
                            },
                          );
                        },
                        child: Builder(
                          key: ValueKey(state.pageIndex),
                          builder: (context) {
                            if (state.pageIndex == 0) {
                              return TrackingScreen(parentContext: context);
                            }
                            return SizedBox();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
