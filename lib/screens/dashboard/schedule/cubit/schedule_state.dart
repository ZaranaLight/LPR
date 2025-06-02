part of 'schedule_cubit.dart';

class ScheduleState extends Equatable {
  const ScheduleState({this.loader = false});

  final bool loader;

  ScheduleState copyWith({bool? loader}) {
    return ScheduleState(loader: loader ?? this.loader);
  }

  @override
  List<Object> get props => [loader];
}
