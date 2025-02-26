part of 'preferences_bloc.dart';

abstract class PreferencesEvent extends Equatable {
  const PreferencesEvent();

  @override
  List<Object> get props => [];
}

class InitialEventPref extends PreferencesEvent{}


class UpdatePreferences extends PreferencesEvent{
  final String lang;
  final bool isOn;
  UpdatePreferences({required this.lang,required this.isOn});

  @override
  List<Object> get props => [lang,isOn];
}

class ChangeLanguageOption extends PreferencesEvent{
  final String lang;
  ChangeLanguageOption({required this.lang});

  @override
  List<Object> get props => [lang];
}

class ChangeNotificationOption extends PreferencesEvent{
  final bool isOn;
  ChangeNotificationOption({required this.isOn});

  @override
  List<Object> get props => [isOn];
}
