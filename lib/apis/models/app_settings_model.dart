class AppSettingsModel {
  double? amStopWaitingTimeMins;
  double? pmStopWaitingTimeMins;

  AppSettingsModel({
    this.amStopWaitingTimeMins,
    this.pmStopWaitingTimeMins,
  });

  AppSettingsModel.fromJson(Map<String, dynamic> json) {
    amStopWaitingTimeMins = double.tryParse(json['am_stop_waiting_time_mins'].toString()) ?? 0;
    pmStopWaitingTimeMins = double.tryParse(json['pm_stop_waiting_time_mins'].toString()) ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['am_stop_waiting_time_mins'] = amStopWaitingTimeMins;
    data['pm_stop_waiting_time_mins'] = pmStopWaitingTimeMins;
    return data;
  }
}