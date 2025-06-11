import 'package:intl/intl.dart';
import 'package:lpr_driver/lpr_driver.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const routeName = "notification";

  static Widget builder(BuildContext context) {
    return BlocProvider<NotificationCubit>(
      create: (c) => NotificationCubit(),
      child: NotificationScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      builder: (context, state) {
        final today = DateTime.now();
        final yesterday = today.subtract(Duration(days: 1));

        final todayList = state.notifications
            .where(
              (n) =>
                  n.dateTime.day == today.day &&
                  n.dateTime.month == today.month &&
                  n.dateTime.year == today.year,
            )
            .toList();

        final yesterdayList = state.notifications
            .where(
              (n) =>
                  n.dateTime.day == yesterday.day &&
                  n.dateTime.month == yesterday.month &&
                  n.dateTime.year == yesterday.year,
            )
            .toList();

        // Combine into one list with section headers
        final displayList = <dynamic>[];

        if (todayList.isNotEmpty) {
          displayList.add('Today');
          displayList.addAll(todayList);
        }
        if (yesterdayList.isNotEmpty) {
          displayList.add(
            'Yesterday, ${DateFormat('MMM d').format(yesterday)}',
          );
          displayList.addAll(yesterdayList);
        }

        return Scaffold(
          body: StackedLoader(
            loading: state.loader,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///AppBar
                CommonAppbar(title: context.l10n?.notifications ?? ""),

                /// Space
                4.pw.spaceVertical,

                /// Notification List
                Expanded(
                  child: CustomListView(
                    itemCount: displayList.length,
                    padding: EdgeInsets.only(
                      bottom: Constants.safeAreaPadding.bottom + 20.pw,
                    ),
                    separatorBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 28),
                        width: double.infinity,
                        child: displayList[index].runtimeType == String
                            ? SizedBox()
                            : Divider(color: ColorRes.borderColor2),
                      );
                    },
                    itemBuilder: (context, index) {
                      final item = displayList[index];
                      if (item is String) {
                        return sectionTitle(item);
                      } else if (item is NotificationModel) {
                        return notificationTile(item);
                      } else {
                        return SizedBox.shrink(); // Fallback
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Util to check same calendar day
  bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Widget to render section title like "Today" / "Yesterday"
  Widget sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 5.pw,
        top: 10.pw,
        left: 28.pw,
        right: 28.pw,
      ),
      child: Text(title, style: styleW500S16.copyWith(color: ColorRes.gray)),
    );
  }

  Widget notificationTile(NotificationModel n) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(5.pw),
        child: Container(
          margin: EdgeInsets.only(
            bottom: 12.pw,
            top: 16.pw,
            left: Constants.horizontalPadding,
            right: Constants.horizontalPadding,
          ),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(10.pw),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.pw),
                  border: Border.all(
                    width: 1.5.pw,
                    color: ColorRes.borderColor,
                  ),
                ),
                child: AssetsImg(
                  imagePath: AssetRes.notificationImg,
                  width: 20.pw,
                  height: 20.pw,
                ),
              ),

              ///Space
              12.pw.spaceHorizontal,

              /// Notification Text
              Expanded(
                child: Column(
                  spacing: 8.pw,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n.title,
                      style: styleW500S16.copyWith(
                        color: ColorRes.black2,
                        height: 0,
                      ),
                    ),
                    Text(
                      n.message,
                      style: styleW400S12.copyWith(
                        color: ColorRes.gray,
                        height: 0,
                      ),
                    ),
                    Text(
                      '${n.dateTime.toMmmDdYyyy.toString()} • ${n.dateTime.formatTime}',
                      style: styleW400S12.copyWith(color: ColorRes.primary2),
                    ),
                  ],
                ),
              ),

              ///Space
              12.pw.spaceHorizontal,

              /// Notification Status Dot
              if (n.isUnread)
                Container(
                  width: 10.pw,
                  height: 10.pw,
                  decoration: BoxDecoration(
                    color: ColorRes.primary2,
                    borderRadius: BorderRadius.circular(50.pw),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
