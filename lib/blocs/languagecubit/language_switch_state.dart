part of 'language_switch_cubit.dart';



abstract class LanguageSwitchState extends Equatable {
  const LanguageSwitchState();

  
  @override
  List<Object> get props => [];
}

class LanguageSwitchInitial extends LanguageSwitchState {}

class SelectedLocale extends LanguageSwitchState{
  final String lang;
  const SelectedLocale(this.lang);
}
