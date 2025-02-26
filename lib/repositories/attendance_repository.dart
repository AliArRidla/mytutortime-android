import 'dart:async';
import 'package:meta/meta.dart';

import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';


class AttendanceRepository{


Client httpClient = Client();


 Future<dynamic> getAllClasses() async{
   // print('reacher getallClasses function in Attendance repository');
 }

}