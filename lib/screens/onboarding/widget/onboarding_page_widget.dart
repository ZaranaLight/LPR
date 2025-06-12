import 'package:lpr_driver/lpr_driver.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ///Space
        100.ph.spaceVertical,

        ///Space
        AssetsImg(
          imagePath: model.image,
          height: Constants.isTablet ? 150.pw : 288.pw,
        ),

        ///Space
        Constants.isTablet ? 30.ph.spaceVertical : 80.ph.spaceVertical,

        ///Title
        Text(model.title, style: styleW600S32.copyWith(color: ColorRes.black2)),

        ///Space
        30.ph.spaceVertical,

        ///Description
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Constants.horizontalPadding,
          ),
          child: Text(
            model.description,
            textAlign: TextAlign.center,
            style: styleW400S16.copyWith(color: ColorRes.black3),
          ),
        ),
      ],
    );
  }
}
