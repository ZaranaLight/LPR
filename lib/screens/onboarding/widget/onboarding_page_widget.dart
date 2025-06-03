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
        100.pw.spaceVertical,

        ///Space
        AssetsImg(imagePath: model.image, width: 220.pw),

        ///Space
        80.pw.spaceVertical,

        ///Title
        Text(
          model.title,
          style: styleW600S24.copyWith(fontSize: 32, color: ColorRes.black2),
        ),

        ///Space
        30.pw.spaceVertical,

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
