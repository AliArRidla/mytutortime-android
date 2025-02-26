// locale_bloc.dart
import 'dart:ui';

import 'package:bloc/bloc.dart';

class LocaleState {
  final Locale locale;

  LocaleState(this.locale);
}

class LocaleBloc extends Bloc<Locale, LocaleState> {
  LocaleBloc(LocaleState initialState) : super(initialState);

  @override
  Stream<LocaleState> mapEventToState(Locale event) async* {
    yield LocaleState(event);
  }
}
