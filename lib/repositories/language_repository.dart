import 'dart:async';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


class LanguageRepository {

  Future<dynamic> checkSavedLanguage() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if(prefs.containsKey('lang')){
      return prefs.getString('lang');
    }else{
      return "none";
    }
  }

  Future<dynamic> saveSelectedLanguage(lang) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if(prefs.containsKey('lang')){
      prefs.remove('lang');
      prefs.setString('lang', lang);
    }else{
      prefs.setString('lang', lang);
    }
  }
}