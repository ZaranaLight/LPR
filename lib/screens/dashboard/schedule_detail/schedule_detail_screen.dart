// import 'package:lpr_driver/lpr_driver.dart';
//
// class ScheduleDetailScreen extends StatelessWidget {
//   const ScheduleDetailScreen({super.key});
//
//   static const routeName = "schedule_detail";
//
//   static Widget builder(BuildContext context) {
//     return BlocProvider<ScheduleDetailCubit>(
//       create: (c) => ScheduleDetailCubit(),
//       child: ScheduleDetailScreen(),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ScheduleDetailCubit, ScheduleDetailState>(
//       builder: (context, state) {
//         return Scaffold(
//           bottomNavigationBar: SafeArea(
//             child: Container(
//               margin: EdgeInsets.symmetric(
//                 horizontal: Constants.horizontalPadding,
//                 vertical: 10.pw,
//               ),
//               height: 48.pw,
//               child: EmptyButton(
//                 onTap: () {
//                   context.navigator.pop();
//                 },
//                 isShowBorder: true,
//                 title: context.l10n?.back ?? "",
//               ),
//             ),
//           ),
//
//           backgroundColor: ColorRes.white,
//           body: StackedLoader(
//             loading: state.loader,
//             child: Stack(
//               children: [
//                 // AssetsImg(imagePath: AssetRes.mapImg),
//                 GoogleMap(
//                   initialCameraPosition: CameraPosition(
//                     target: LatLng(37.42796133580664, -122.085749655962),
//                     zoom: 14.4746,
//                   ),
//                   mapType: MapType.normal,
//                   zoomControlsEnabled: false,
//                   myLocationEnabled: true,
//                   myLocationButtonEnabled: false,
//                   onMapCreated: (controller) {
//                     // Optional: save controller in Cubit or elsewhere
//                   },
//                 ),
//
//                 Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// Space
//                     60.ph.spaceVertical,
//
//                     /// App Bar
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 25.pw),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           /// Back Button
//                           Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: context.navigator.pop,
//                               borderRadius: BorderRadius.circular(5),
//                               child: Center(
//                                 child: SvgAsset(
//                                   imagePath: AssetRes.arrowLeftIcon,
//                                   height: 28.pw,
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           ///Space
//                           85.pw.spaceHorizontal,
//
//                           /// Title
//                           Expanded(
//                             child: Text(
//                               context.l10n?.tripDetails ?? "",
//                               style: styleW600S20,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     /// Space
//                     24.ph.spaceVertical,
//
//                     /// Trip Detail Card
//                     Expanded(
//                       child: DraggableScrollableSheet(
//                         initialChildSize: 0.65,
//                         minChildSize: 0.3,
//                         maxChildSize: 1,
//
//                         builder: (context, scrollController) {
//                           return BlocBuilder<
//                             ScheduleDetailCubit,
//                             ScheduleDetailState
//                           >(
//                             builder: (context, stops) {
//                               return Container(
//                                 width: double.infinity,
//                                 padding: EdgeInsets.only(top: 16.pw),
//                                 decoration: BoxDecoration(
//                                   color: ColorRes.white,
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: ColorRes.black.withValues(
//                                         alpha: 0.1,
//                                       ),
//                                       offset: Offset(0, -10),
//                                       blurRadius: 15,
//                                       spreadRadius: 0, // spread = 0
//                                     ),
//                                   ],
//                                   borderRadius: BorderRadius.only(
//                                     topLeft: Radius.circular(Constants.horizontalPadding),
//                                     topRight: Radius.circular(Constants.horizontalPadding),
//                                   ),
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     ///Gray lone
//                                     Container(
//                                       width: 48.pw,
//                                       height: 4.pw,
//                                       decoration: BoxDecoration(
//                                         color: ColorRes.borderColor,
//                                         border: Border.all(
//                                           color: ColorRes.borderColor,
//                                         ),
//                                         borderRadius: BorderRadius.circular(
//                                           9999.pw,
//                                         ),
//                                       ),
//                                     ),
//
//                                     /// Space
//                                     22.pw.spaceVertical,
//
//                                     ///Spa
//                                     Expanded(
//                                       child: CustomListView(
//                                         itemCount: 10,
//                                         controller: scrollController,
//                                         separatorBuilder: (context, index) {
//                                           return Container(
//                                             width: double.infinity,
//                                             margin: EdgeInsets.only(
//                                               bottom: 0.pw,
//                                             ),
//                                           );
//                                         },
//                                         itemBuilder: (context, index) {
//                                           return ScheduleDetailTripDetail(
//                                             index: index,
//                                             onTapPickUp: () {
//                                               context.navigator.pushNamed(
//                                                 TripTrackingScreen.routeName,
//                                               );
//                                             },
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
