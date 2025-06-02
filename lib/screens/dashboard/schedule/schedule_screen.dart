import 'package:lpr_driver/lpr_driver.dart' hide ScheduleCubit;
import 'package:lpr_driver/screens/dashboard/schedule/cubit/schedule_cubit.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  static const routeName = "schedule";

  static Widget builder(BuildContext context) {
    return BlocProvider<ScheduleCubit>(
      create: (c) => ScheduleCubit(),
      child: ScheduleScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
