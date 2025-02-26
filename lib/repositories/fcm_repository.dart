import 'dart:async';
import 'dart:io';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';

class FcmRepository{
  Client httpClient = Client();


  Future<dynamic> saveTokenForUser(token) async{

    //save token locally and in remote database as well

    // print('reached FcmRepository saveTokenForUser function is called');
    // print(token);

    //  SharedPreferences prefs = await SharedPreferences.getInstance();
    //  if(prefs.containsKey('fcm')){
    //    String storedFcmToken = prefs.getString('fcmToken')!;
    //    if(storedFcmToken != token){
    //      //store the new token locally and also in the remote database
    //       prefs.setString('fcmToken', token);
    //    }
    //  }else{

    //  }
    //1. check if sharedpreference has token, if yes, check f


  }
}