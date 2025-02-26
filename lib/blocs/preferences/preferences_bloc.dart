import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/accountsettings/accountsettings_bloc.dart';
import 'package:mytutortime/blocs/login/login_event.dart';
import 'package:mytutortime/repositories/preferences_repository.dart';

part 'preferences_event.dart';
part 'preferences_state.dart';

class PreferencesBloc extends Bloc<PreferencesEvent, PreferencesState> {
  final PreferencesRepository _preferencesRepository;

  PreferencesBloc({required PreferencesRepository preferencesRepository})
      : _preferencesRepository = preferencesRepository,
        super(PreferencesInitial());

  @override
  Stream<PreferencesState> mapEventToState(
    PreferencesEvent event,
  ) async* {
    if (event is InitialEventPref) {
      //get the saved
      dynamic settingsString = await _preferencesRepository.getAppSettings();
      if (settingsString != null) {
        var setting = jsonDecode(settingsString);
        // print('decoded preferences');
        // print(setting);
        yield PreferencesLoaded(setting['lang'], setting['notification']);
      } else {
        yield PreferenceLoadedNull();
      }
    }

    if (event is UpdatePreferences) {
      var dataToSave = {"lang": event.lang, "notification": event.isOn};

      try {
        dynamic savedSettingsRaw =
            await _preferencesRepository.setAppSettings(dataToSave);
        var savedSetting = jsonDecode(savedSettingsRaw);
        yield PreferencesUpdated(
            savedSetting['lang'], savedSetting['notification']);
      } catch (e) {
        // print('error saving preference!');
      }
    }
  }
}
