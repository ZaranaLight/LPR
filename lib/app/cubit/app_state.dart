part of 'app_cubit.dart';

class AppState extends Equatable {
  AppState({
    this.locale,
    this.showTopAd = true,
    this.settingList = const [],
    this.stateList = const [],
  });

  final Locale? locale;
  final bool showTopAd;
  final List<SettingsModel> settingList;
  final List<String> stateList;
  final List<Locale> languageList = [Locale("en", "US"), Locale("es", "ES")];

  AppState copyWith({
    Locale? locale,
    bool? showTopAd,
    List<SettingsModel>? settingList,
    List<String>? stateList,
  }) {
    return AppState(
      locale: locale ?? this.locale,
      showTopAd: showTopAd ?? this.showTopAd,
      settingList: settingList ?? this.settingList,
      stateList: stateList ?? this.stateList,
    );
  }

  @override
  List<Object?> get props => [locale, showTopAd, settingList, stateList];
}
