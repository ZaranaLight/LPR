import 'package:lpr_driver/lpr_driver.dart';

class TripListWidget extends StatelessWidget {
  const TripListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomListView(
      itemCount: 20,
      padding: EdgeInsets.only(
        left: 24.pw,
        right: 24.pw,
        bottom: Constants.safeAreaPadding.bottom,
      ),
      itemBuilder: (ctx, ind) {
        return InkWell(
          onTap: () {

          },
          borderRadius: BorderRadius.circular(5.pw),
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8.ph),
            padding: EdgeInsets.all(20.pw),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ColorRes.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Your trip card content here
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Dominion Day School", style: styleW700S20),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 5.ph,
                      ),
                      decoration: BoxDecoration(
                        color: ColorRes.borderColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        "Upcoming",
                        style: styleW400S12.copyWith(color: ColorRes.darkGrey),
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
