part of 'preferences_bloc.dart';

abstract class PreferencesState extends Equatable {
  const PreferencesState();
  
  @override
  List<Object> get props => [];
}

class PreferencesInitial extends PreferencesState {}

//when no data is stored in the preferences
class PreferenceLoadedNull extends PreferencesState{}

//when data is loaded from preference
class PreferencesLoaded extends PreferencesState{
  final String lang;
  final bool notification;

  PreferencesLoaded(this.lang,this.notification);
  @override 
  List<Object> get props => [lang,notification];
}


//when data is updated
class PreferencesUpdated extends PreferencesState{
  final String lang;
  final bool notification;

  PreferencesUpdated(this.lang,this.notification);
  @override 
  List<Object> get props => [lang,notification];
}


// class LanguagePreferenceUpdated extends PreferencesState{}

class NotificationPreferenceUpdated extends PreferencesState{
  final bool notification;

  NotificationPreferenceUpdated(this.notification);

  @override
  List<Object> get props => [notification];
}
