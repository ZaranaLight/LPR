import 'package:lpr_driver/lpr_driver.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key});

  static const routeName = "trip_detail";

  static Widget builder(BuildContext context) {
    final bool isScheduleScreen = context.args == true;
    return BlocProvider<TripDetailCubit>(
      create: (c) => TripDetailCubit(isScheduleScreen),
      child: TripDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripDetailCubit, TripDetailState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: BottomButtonWidget(
            isScheduleScreen: state.isScheduleScreen,
          ),
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: state.loader,
            child: Stack(
              children: [
                // AssetsImg(imagePath: AssetRes.mapImg),
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(37.42796133580664, -122.085749655962),
                    zoom: 14.4746,
                  ),
                  mapType: MapType.normal,
                  zoomControlsEnabled: false,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  onMapCreated: (controller) {
                    // Optional: save controller in Cubit or elsewhere
                  },
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    60.ph.spaceVertical,

                    /// App Bar
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 25.pw),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          /// Back Button
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: context.navigator.pop,
                              borderRadius: BorderRadius.circular(5),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: SvgAsset(
                                    imagePath: AssetRes.arrowLeftIcon,
                                    width: 20.pw,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          ///Space
                          85.pw.spaceHorizontal,

                          /// Title
                          Expanded(
                            child: Text(
                              context.l10n?.tripDetails ?? "",
                              style: styleW600S20,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Space
                    24.ph.spaceVertical,

                    /// Trip Detail Card
                    Expanded(
                      child: DraggableScrollableSheet(
                        initialChildSize: 0.57,
                        minChildSize: 0.3,
                        maxChildSize: 1,
                        builder: (context, scrollController) {
                          return BlocBuilder<TripDetailCubit, TripDetailState>(
                            builder: (context, stops) {
                              return Container(
                                width: double.infinity,
                                padding: EdgeInsets.only(top: 16.pw),
                                decoration: BoxDecoration(
                                  color: ColorRes.white,
                                  border: Border.all(
                                    color: ColorRes.borderColor,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorRes.black.withValues(
                                        alpha: 0.1,
                                      ), // #0000001A = 10% black
                                      offset: Offset(0, -10),
                                      blurRadius: 15,
                                      spreadRadius: 0,
                                    ),
                                    BoxShadow(
                                      color: ColorRes.black.withValues(
                                        alpha: 0.1,
                                      ), // #0000001A = 10% black
                                      offset: Offset(0, -4),
                                      blurRadius: 6,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(24.pw),
                                    topRight: Radius.circular(24.pw),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    ///Gray lone
                                    Container(
                                      width: 48.pw,
                                      height: 4.pw,
                                      decoration: BoxDecoration(
                                        color: ColorRes.borderColor,
                                        border: Border.all(
                                          color: ColorRes.borderColor,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          9999.pw,
                                        ),
                                      ),
                                    ),

                                    /// Space
                                    22.pw.spaceVertical,

                                    ///Spa
                                    Expanded(
                                      child: RawScrollbar(
                                        controller: context
                                            .read<TripDetailCubit>()
                                            .scrollController,
                                        thickness: 8.pw,
                                        trackColor: ColorRes.greyShade9,
                                        radius: Radius.circular(20.pw),
                                        child: CustomListView(
                                          itemCount: 10,
                                          controller: scrollController,
                                          separatorBuilder: (context, index) {
                                            return Container(
                                              width: double.infinity,
                                              margin: EdgeInsets.only(
                                                bottom: 0.pw,
                                              ),
                                            );
                                          },
                                          itemBuilder: (context, index) {
                                            return TripDetailBottomSheetWidget(
                                              index: index,
                                              onTapPickUp: () {
                                                context.navigator.pushNamed(
                                                  TripTrackingScreen.routeName,
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
