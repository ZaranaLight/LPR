import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/onboarding/model/onboarding_model.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ///Space
        AssetsImg(imagePath: model.image, width: 251.pw,height: 288.pw,),

        ///Space
        100.pw.spaceVertical,

        ///Title
        Text(
          model.title,
          style: styleW600S24.copyWith(fontSize: 35, color: ColorRes.black2),
        ),

        ///Space
        30.pw.spaceVertical,

        ///Description
        Padding(
          padding:   EdgeInsets.symmetric(horizontal: 39.pw),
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
