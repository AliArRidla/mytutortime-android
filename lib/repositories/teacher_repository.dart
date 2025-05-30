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

import '../custom_var.dart';

class TeacherRepository {
  Client httpClient = Client();

  Future<dynamic> getTeacherClasses() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    // // print('reached getTeacherClasses function reached');
    //get teacher id first
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final loginUrl = dotenv.env['API_BASE']! +
          '/get-teacher-classes/' +
          userData['id'].toString() +
          '/$defaultLang';

      print(loginUrl);

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // // print("----------------------------------------");

      // Map<String, String> params = Map();
      // params['email'] = email;
      // params['password'] = password;
      // params['lang'] = defaultLang;

      // final response = await Uri.https(loginUrl,'/api/login',{params});

      final response =
          await this.httpClient.get(Uri.parse(loginUrl), headers: headers);

      // // print('API call successful');

      // // print(jsonDecode(response.body));
      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getTeacherAlbums() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    // // print('reached getTeacherClasses function reached');
    //get teacher id first
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! +
          '/teacher/' +
          userData['id'].toString() +
          '/photo-albums/' +
          defaultLang;

      // print(url);

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // Map<String, String> params = Map();
      // params['email'] = email;
      // params['password'] = password;
      // params['lang'] = defaultLang;

      // final response = await Uri.https(loginUrl,'/api/login',{params});

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getNotices() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      // final url = dotenv.env['API_BASE']! + '/teacher/'+ userData['id'].toString() + '/photo-albums/' + defaultLang;
      final url = dotenv.env['API_BASE']! +
          '/teacher/' +
          userData['id'].toString() +
          '/notices/' +
          defaultLang;
      // print(url);

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // Map<String, String> params = Map();
      // params['email'] = email;
      // params['password'] = password;
      // params['lang'] = defaultLang;

      // final response = await Uri.https(loginUrl,'/api/login',{params});

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');
      // // print(url);
      Map<String, dynamic> responseData = jsonDecode(response.body);
      // print("=============");
      // // print(responseData);
      // print("=============");

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getChatableUsers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      // final url = dotenv.env['API_BASE']! + '/teacher/'+ userData['id'].toString() + '/photo-albums/' + defaultLang;
      final url = dotenv.env['API_BASE']! +
          '/teacher/' +
          userData['id'].toString() +
          '/chat-users/' +
          defaultLang;

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful for getChatableUsers()');
      // // print(url);
      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> deleteAlbum(albumId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/teacher/albums/delete';

      // print(url);

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['teacherId'] = userData['id'];
      params['albumId'] = albumId;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      // // print('API call successful');

      // print(response);
      // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        // String successMessage = studentList.length.toString() + ' ' + 'teacher_attendance_page.students_checked_out'.tr();
        returnData = {"status": "success", "message": "success"};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getClassStudentList(int classId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    // // print('reached getTeacherClasses function reached');
    //get teacher id first
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url =
          dotenv.env['API_BASE']! + '/get-class-students/' + classId.toString();

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');
      // // print(url);
      // // print("====================");
      // // print(jsonDecode(response.body));
      // // print("====================");
      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        classSchool = responseData['data'][0]['schoolId'][0];
        // print(classId);
        // print(classSchool);
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getAllStudentList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    // // print('reached getTeacherClasses function reached');
    //get teacher id first
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! +
          '/teachers/' +
          userData['id'].toString() +
          '/all-students';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');
      // // print(url);
      // // print("====================");
      // // print(jsonDecode(response.body));
      // // print("====================");
      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        classSchool = responseData['data'];
        // print(classId);
        // print(classSchool);
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

    Future<dynamic> getAllStudentListByClass(selectedStudentList) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      final url = dotenv.env['API_BASE']! +
          '/teachers/' +
          userData['id'].toString() +
          '/filter-students';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // Create params with classIds
      Map<String, dynamic> params = {'classIds': selectedStudentList};

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        classSchool = responseData['data'];
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> searchGuestStudents(int classId, String searchKey) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/search-guest-students';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['classId'] = classId;
      params['teacherId'] = userData['id'];
      params['searchKey'] = searchKey;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      // // print('API call successful');
      // // print(url);
      // // print(params);

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> searchFeeds(String searchKey) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      Map<String, dynamic> params = Map();
//       var parameters = {
// params['search'] = searchKey,
//       };
      // params['lang'] = defaultLang;
      // params['classId'] = classId;
      // params['teacherId'] = userData['id'];
      // params['searchKey'] = searchKey;
      params['search'] = searchKey;
      final url = Uri.parse(
        dotenv.env['API_BASE']! +
            '/teacher/' +
            userData['id'].toString() +
            '/search-feed',
      ).replace(queryParameters: {'search': searchKey});

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response = await this.httpClient.get(url, headers: headers);

      List<dynamic> responseData = jsonDecode(response.body);
      //   if (responseData['status'] == "failed") {
      //     // // print('status failed');
      //     returnData = {"status": "failed", "message": responseData['message']};
      //   } else {
      //     // print('status success');
      //     returnData = {"status": "success", "message": responseData['data']};
      //   }
      // } else {
      //   // print('no local user data found!');
      //   returnData = {
      //     "status": "failed",
      //     "message":
      //         'authentication_repository_return_messages.shared_preference_user_data_missing'
      //             .tr()
      //   };
      if (responseData.length == 0) {
        // print("gagal menemukan data");
        returnData = {"status": "failed", "message": "Data not found"};
      } else {
        // print("dari repository to // print feed result");
        // print(responseData);
        returnData = {"status": "success", "message": responseData};
      }

      // if (responseData != null ||  responseData.isNotEmpty) {
      //   // print("dari repository to // print feed result");
      //   // print(responseData);
      //   returnData = {"status": "success", "message": responseData};
      // } else {
      //   // print("gagal menemukan data");
      //   returnData = {"status": "failed", "message": responseData};
      // }
    }

    return returnData;
  }

  Future<dynamic> validateTeacherPin(pincode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/validate-teacher-pin';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      String final_pincode = pincode.join();

      // print('the final pincode is :');
      // print(final_pincode);

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['teacherId'] = userData['id'];
      params['pincode'] = final_pincode;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  // for checkin
  Future<dynamic> postAttendanceRecord(
      studentList, temperatureList, guestClassID, isGuest) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/post-attendance-record';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // studentList.forEach()

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['teacherId'] = userData['id'];
      params['studentList'] = studentList.toString();
      params['temperatureList'] = temperatureList.toString();
      params['guestClassId'] = guestClassID;
      params['isGuest'] = isGuest;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  //for checkout
  Future<dynamic> postCheckoutAttendanceRecord(studentList, classId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/post-checkout-attendance-record';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['teacherId'] = userData['id'];
      params['studentList'] = studentList.toString();
      params['classId'] = classId;

      // print('the param ^^^^^^^^^');
      // print(params['studentList']);
      // params['temperatureList'] = temperatureList.toString();
      // params['guestClassId'] = guestClassID;
      // params['isGuest'] = isGuest;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      String successMessage = '';

      if (studentList.length == 1) {
        successMessage = studentList.length.toString() +
            ' ' +
            'teacher_attendance_page.student_checked_out'.tr();
      } else {
        successMessage = studentList.length.toString() +
            ' ' +
            'teacher_attendance_page.students_checked_out'.tr();
      }

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": successMessage};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  //get feed tags
  Future<dynamic> getFeedTags() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/teacher/get-tags';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> postNewsFeed(
      imageList, description, tagList, studentList, selectedClass) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/teacher/post-feed';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // Map<String, dynamic> params = Map();
      // params['lang'] = defaultLang;
      // params['teacherId'] = userData['id'];
      // // params['imageList'] = imageList.toString();
      // params['imageList'] = imageList[0];
      // params['description'] = description;
      // params['tagList'] = tagList;
      // params['studentList'] = studentList;

      var postUri = Uri.parse(url);

      var request = new http.MultipartRequest("POST", postUri);

      request.headers.addAll(headers);

      request.fields['lang'] = defaultLang;
      request.fields['teacherId'] = userData['id'].toString();
      // request.fields['imageList'] = imageList[0];
      request.fields['description'] = description;
      request.fields['tagList'] = json.encode(tagList);
      request.fields['studentList'] = studentList.toString();
      request.fields['class'] = selectedClass;

      // print("======!!!!======");
      // // print(json.encode(tagList));
      // print(tagList);
      // print("======!!!!======");
      String imagePath = imageList[0];
      File imgFile = File(imagePath);
      // // print('image path is : ${imgFile.path}');
      print("kelas " + selectedClass.toString());

      request.files.add(
        await http.MultipartFile.fromPath(
          'imageList', imgFile.path,
          contentType: MediaType('image', 'jpg'),
          // filename: basename(profilePic.path),
        ),
      );

      await request.send().then((response) async {
        response.stream.transform(utf8.decoder).listen((value) {
          // print(value);
          Map<String, dynamic> responseData = jsonDecode(value);

          // print(responseData['status']);

          if (responseData['status'] == "failed") {
            returnData = {
              "status": "failed",
              "message": responseData['message']
            };
          } else {
            returnData = {"status": "success", "message": "success"};
          }
        });
      }).catchError((e) {
        // print(e);

        returnData = {"status": "failed", "message": e.toString()};
      });

      // final response = await this.httpClient.post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      // // // print('API call successful');

      // // // print(response);
      // // print(jsonDecode(response.body));

      // Map<String, dynamic> responseData = jsonDecode(response.body);

      // if (responseData['status'] == "failed") {
      //   // // print('status failed');
      //   returnData = {"status": "failed", "message": responseData['message']};
      // } else {
      //   // print('status success');
      //   // String successMessage = studentList.length.toString() + ' ' + 'teacher_attendance_page.students_checked_out'.tr();
      //   returnData = {"status": "success", "message": "success"};
      // }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> createAlbum(
      albumName, imagePathList, coverImageIndex, classList, studentList) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/teacher/create-album';

      Map<String, String> headers = {
        // 'Content-Type': 'application/json',
        'Content-Type': 'multipart/form-data',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      var postUri = Uri.parse(url);
      var request = new http.MultipartRequest("POST", postUri);

      request.headers.addAll(headers);
      request.fields['lang'] = defaultLang;
      request.fields['teacherId'] = userData['id'].toString();
      request.fields['albumName'] = albumName;
      // request.fields['imageList'] = imageList;
      request.fields['coverImageIndex'] = coverImageIndex.toString();
      request.fields['classList'] = classList.toString();
      request.fields['studentList'] = studentList.toString();

      // print(url);
      // print(request.fields);
      imagePathList.asMap().forEach((index, imagePath) async {
        // imageFilePaths.add(File(imagePath));
        File imgFile = File(imagePath);
        request.files.add(
          await http.MultipartFile.fromPath(
            'imageList${index.toString()}', imgFile.path,
            contentType: MediaType('image', 'jpg'),
            // filename: basename(profilePic.path),
          ),
        );
        // count++;
      });

      await request.send().then((response) async {
        response.stream.transform(utf8.decoder).listen((value) {
          // print(value);
          Map<String, dynamic> responseData = jsonDecode(value);
          print(responseData);
          print(responseData['status']);

          if (responseData['status'] == "failed") {
            returnData = {
              "status": "failed",
              "message": responseData['message']
            };
          } else {
            returnData = {"status": "success", "message": "success"};
          }
        });
      }).catchError((e) {
        returnData = {"status": "failed", "message": e.toString()};
      }).whenComplete(() {
        imagePathList.forEach((imagePath) {
          File imgFile = File(imagePath);
          if (imgFile.existsSync()) {
            print(
                'Ukuran gambar ${imgFile.path}: ${imgFile.lengthSync()} bytes');
          } else {
            print('File tidak ditemukan: ${imgFile.path}');
          }
        });
      });
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> postNotice(
      String title,
      String description,
      List<String> imageList,
      Map<dynamic, dynamic> file,
      List<int> classList) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! + '/teacher/post-notice';

      Map<String, String> headers = {
        // 'Content-Type': 'application/json',
        'Content-Type': 'multipart/form-data',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      var postUri = Uri.parse(url);
      var request = new http.MultipartRequest("POST", postUri);

      request.headers.addAll(headers);
      request.fields['lang'] = defaultLang;
      request.fields['teacherId'] = userData['id'].toString();
      request.fields['title'] = title;
      // request.fields['imageList'] = imageList;
      request.fields['description'] = description;
      request.fields['classList'] = classList.toString();

      if (imageList.length > 0) {
        imageList.asMap().forEach((index, imagePath) async {
          // imageFilePaths.add(File(imagePath));
          File imgFile = File(imagePath);
          // print('image path is : ${imgFile.path}');

          // print('imageList${index.toString()}');

          request.files.add(
            await http.MultipartFile.fromPath(
              'imageList${index.toString()}', imgFile.path,
              contentType: MediaType('image', 'jpg'),
              // filename: basename(profilePic.path),
            ),
          );
          // count++;
        });
      }
      // print('post notice' + request.fields.toString());
      if (file['path'] != null) {
        File attachmentFile = File(file['path']);
        // var parts = filePath.split('.');
        // // print('the extension is');
        // print(file['extension']);
        request.files.add(await http.MultipartFile.fromPath(
            'attachmentFile', attachmentFile.path,
            contentType: MediaType('application', file['extension'])));
      }

      await request.send().then((response) async {
        response.stream.transform(utf8.decoder).listen((value) {
          // print(value);
          Map<String, dynamic> responseData = jsonDecode(value);

          // print(responseData['status']);

          if (responseData['status'] == "failed") {
            returnData = {
              "status": "failed",
              "message": responseData['message']
            };
          } else {
            returnData = {"status": "success", "message": "success"};
          }
        });
      }).catchError((e) {
        returnData = {"status": "failed", "message": e.toString()};
      });
    } else {
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }
    return returnData;
  }

  Future<dynamic> getTeacherActivityFeed() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }

      final url = dotenv.env['API_BASE']! +
          '/teacher/feeds/' +
          defaultLang +
          '/' +
          userData['id'].toString();

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('getTeacheractivityfeed API call successful');

      // // print(jsonDecode(response.body));
      // // print("==========");
      // // print(userData);
      // // print("==========");

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> deleteFeed(feedId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }
      final url = dotenv.env['API_BASE']! +
          '/teacher/' +
          userData['id'].toString() +
          '/delete-feed/' +
          feedId.toString() +
          '/' +
          defaultLang;

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('deleteFeed API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "message": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> markNoticeRead(int itemId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // print(defaultLang);
      }
      // final url = dotenv.env['API_BASE']! + '/teacher/'+ userData['id'].toString() + '/photo-albums/' + defaultLang;
      // final url = dotenv.env['API_BASE']! +
      //     '/parent/' +
      //     userData['id'].toString() +
      //     '/notices/' +
      //     defaultLang +
      //     '/' +
      //     lastItemId.toString();

      final url = dotenv.env['API_BASE']! +
          '/teacher/' +
          userData['id'].toString() +
          '/notices/mark-as-read/' +
          itemId.toString();

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };
      // Map<String, String> params = Map();
      // params['email'] = email;
      // params['password'] = password;
      // params['lang'] = defaultLang;

      // final response = await Uri.https(loginUrl,'/api/login',{params});

      // final response =
      //     await this.httpClient.get(Uri.parse(url), headers: headers);
      final response =
          await this.httpClient.put(Uri.parse(url), headers: headers);

      // // // print('API call successful');
      // print("=====read mark=====");
      // print(url);
      // // print(jsonDecode(response.body));
      // print("==========");

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }
}
