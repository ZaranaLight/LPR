import 'package:lpr_driver/lpr_driver.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  static const routeName = "trips";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripsCubit>(
      create: (c) => TripsCubit(),
      child: TripsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
