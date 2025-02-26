import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/language_repository.dart';

part 'language_switch_state.dart';


class LanguageSwitchCubit extends Cubit<LanguageSwitchState> {

  final LanguageRepository _languageRepository;


  LanguageSwitchCubit({required LanguageRepository languageRepository}) : _languageRepository = languageRepository,  super(LanguageSwitchInitial());


  Future<dynamic> toJapan() async{
    emit(SelectedLocale('ja'));
    await _languageRepository.saveSelectedLanguage('ja');
  }

  Future<dynamic> toChinese() async{
    emit(SelectedLocale('zh'));
    await _languageRepository.saveSelectedLanguage('zh');
  }

  Future<dynamic> toEnglish() async{
    // emit(SelectedLocale('en'));
    emit(SelectedLocale('en'));
    await _languageRepository.saveSelectedLanguage('en');
  }

  Future<dynamic> checkSavedLanguage() async{
    // return null;
    String lang = await _languageRepository.checkSavedLanguage();
    if(lang == "none"){
      emit(SelectedLocale('en'));
    }else{
      emit(SelectedLocale(lang));
    }
  }
}
