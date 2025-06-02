import 'package:lpr_driver/lpr_driver.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key});

  static const routeName = "trip_detail";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripDetailCubit>(
      create: (c) => TripDetailCubit(),
      child: TripDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripDetailCubit, TripDetailState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: state.loader,
            child: Stack(
              children: [
                AssetsImg(imagePath: AssetRes.mapImg),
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
                              child: Center(
                                child: SvgAsset(
                                  imagePath: AssetRes.arrowLeftIcon,
                                  height: 28.pw,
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
                              style: styleW500S24,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Space
                    230.ph.spaceVertical,

                    /// Background Map
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(top: 26.pw),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          boxShadow: [
                            BoxShadow(
                              color: ColorRes.black.withValues(alpha: 0.1),
                              // Color with opacity
                              offset: Offset(0, -10),
                              // x = 0, y = 4
                              blurRadius: 15,
                              // blur = 10
                              spreadRadius: 0, // spread = 0
                            ),
                          ],
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24.pw),
                            topRight: Radius.circular(24.pw),
                          ),
                        ),
                        child: CustomSingleChildScroll(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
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
                                  borderRadius: BorderRadius.circular(9999.pw),
                                ),
                              ),

                              ///Space
                              24.pw.spaceVertical,

                              CustomListView(
                                itemCount: 10,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) {
                                  return Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.only(bottom: 0.pw),
                                  );
                                },
                                itemBuilder: (context, index) {
                                  final double contentCellHeight = 16.pw;
                                  return Stack(
                                    children: [
                                      Positioned(
                                        left: 37.pw,
                                        child: SizedBox(
                                          width: 2,
                                          height: index + 1 == 10
                                              ? 10
                                              : (12 * contentCellHeight) - 30,
                                          child: SvgAsset(
                                            imagePath: AssetRes.dashedLineIcon,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 25.pw,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 28.pw,
                                              height: 28.pw,
                                              decoration: BoxDecoration(
                                                color: index + 1 == 10
                                                    ? ColorRes.black2
                                                    : ColorRes.primary2,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      9999.pw,
                                                    ),
                                              ),
                                              child: Center(
                                                child: index + 1 == 10
                                                    ? SvgAsset(
                                                        imagePath: AssetRes
                                                            .finalDestinationIcon,
                                                      )
                                                    : Text(
                                                        (index + 1).toString(),
                                                        style: styleW400S16
                                                            .copyWith(
                                                              color: ColorRes
                                                                  .white,
                                                            ),
                                                      ),
                                              ),
                                            ),

                                            /// Space
                                            24.pw.spaceHorizontal,

                                            /// Trip Details
                                            Expanded(
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          "Ronald Richardsonal",
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: styleW500S20
                                                              .copyWith(
                                                                color: ColorRes
                                                                    .black2,
                                                              ),
                                                        ),
                                                      ),

                                                      /// Space
                                                      8.pw.spaceHorizontal,

                                                      Material(
                                                        color:
                                                            Colors.transparent,
                                                        child: InkWell(
                                                          onTap: () {},
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                9999.pw,
                                                              ),
                                                          child: Container(
                                                            height: 28.pw,
                                                            margin:
                                                                EdgeInsets.only(
                                                                  left: 0.pw,
                                                                ),
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      12.pw,
                                                                  vertical:
                                                                      5.pw,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    9999.pw,
                                                                  ),
                                                              color: ColorRes
                                                                  .lightPrimaryColor,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                context
                                                                        .l10n
                                                                        ?.pickup ??
                                                                    "",
                                                                style: styleW400S14
                                                                    .copyWith(
                                                                      color: ColorRes
                                                                          .primary2,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  ///Space
                                                  18.pw.spaceVertical,

                                                  /// Address
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      SvgAsset(
                                                        imagePath: AssetRes
                                                            .tripActiveIcon,
                                                        width: 16.pw,
                                                      ),

                                                      /// Space
                                                      8.pw.spaceHorizontal,
                                                      Expanded(
                                                        child: Text(
                                                          "2.5 miles • 8 mins to next stop",
                                                          style: styleW400S14
                                                              .copyWith(
                                                                color: ColorRes
                                                                    .greyShade6,
                                                              ),
                                                        ),
                                                      ),

                                                      /// Space
                                                      8.pw.spaceHorizontal,

                                                      /// Time
                                                      Center(
                                                        child: Text(
                                                          "8:00 AM",
                                                          style: styleW400S14
                                                              .copyWith(
                                                                color: ColorRes
                                                                    .greyShade6,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  ///Space
                                                  16.pw.spaceVertical,

                                                  /// Divider
                                                  Divider(
                                                    color: ColorRes.borderColor,
                                                  ),

                                                  ///Space
                                                  24.pw.spaceVertical,
                                                ],
                                              ),
                                            ),

                                            /// Space
                                            24.pw.spaceHorizontal,


                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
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
