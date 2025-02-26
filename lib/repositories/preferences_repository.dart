import 'dart:async';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


//2 settings
//language
//notification

class PreferencesRepository{

  Future<dynamic> getAppSettings() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if(prefs.containsKey('appSettings')){
      var savedSetings = prefs.getString('appSettings');
      return savedSetings;
    }else{
      return null;
    }
  }

  Future<dynamic> setAppSettings(settings) async{

    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // print('reached repository');
    // print(settings);
    if(prefs.containsKey('appSettings')){
      prefs.remove('appSettings');
    }
    prefs.setString("appSettings", jsonEncode(settings));

    var savedSettings = prefs.getString("appSettings");
    // return "done";
    return savedSettings; 
  }

  // Future<dynamic> getAppSettings() async{
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   if(prefs.containsKey('lang')){
  //     return prefs.getString('lang');
  //   }else{
  //     return null;
  //   }
  // }

  //  Future<dynamic> setLanguageSetting() async{
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  // }

  // Future<dynamic> getNotificationSetting() async{
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  // }

  //   Future<dynamic> setNotificationSetting() async{
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  // }


}