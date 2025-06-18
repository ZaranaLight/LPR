part of 'schedule_detail_cubit.dart';

class ScheduleDetailState extends Equatable {
  const ScheduleDetailState({this.loader = false});

  final bool loader;

  ScheduleDetailState copyWith({bool? loader}) {
    return ScheduleDetailState(loader: loader ?? this.loader);
  }

  @override
  List<Object?> get props => [loader];
}
