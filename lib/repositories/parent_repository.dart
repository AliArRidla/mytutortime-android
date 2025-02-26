import 'dart:async';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:mytutortime/models/child.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';

import '../custom_var.dart';
import 'preferences_repository.dart';

class ParentRepository {
  Client httpClient = Client();
  PaymentIntent? stripeFinalPaymentIntent;
  PreferencesRepository? _preferencesRepository;

  // Future<dynamic> getTokenStripe() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   var returnData = {};
  //   var returnDataNew;
  //   if (prefs.containsKey('user')) {
  //     var userDataString = prefs.getString('user')!;
  //     var userData = json.decode(userDataString);
  //     String userAccessToken = userData['accessToken'];

  //     var defaultLang = 'en';
  //     if (prefs.containsKey('appSettings')) {
  //       // print("""""" "object" """""");
  //       var langString = prefs.getString('appSettings')!;
  //       var langDecode = json.decode(langString);
  //       defaultLang = langDecode['lang'];
  //       // print(defaultLang);
  //     }

  //     // // print('the parent id is :');
  //     // // print(userData['id']);
  //     final url = dotenv.env['API_BASE']! + '/stripe-key';

  //     final response = await this.httpClient.get(Uri.parse(url));

  //     // print(response);
  //     var responseData = jsonDecode(response.body);
  //     // print(responseData);

  //     if (responseData['status'] == "failed") {
  //       // // // print('status failed');
  //       returnData = {"status": "failed", "message": responseData['message']};
  //     } else {
  //       // print(returnData);
  //       returnDataNew = responseData['data'][0]['token'];
  //       print('print status success' + returnDataNew.toString());
  //       stripeTokenBaru = returnDataNew;
  //       await prefs.setString('stripeToken', stripeTokenBaru!);
  //       // print(returnDataNew);
  //     }
  //   } else {
  //     // // print('no local user data found!');
  //     returnData = {
  //       "status": "failed",
  //       "message":
  //           'authentication_repository_return_messages.shared_preference_user_data_missing'
  //               .tr()
  //     };
  //   }

  //   return returnDataNew;
  // }

  Future<dynamic> getChildren() async {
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

      // // print('the parent id is :');
      // // print(userData['id']);
      final url = dotenv.env['API_BASE']! +
          '/parent-students/' +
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

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> postAttendance(
      List<int> children, List<dynamic> temperatureList) async {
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

      final url = dotenv.env['API_BASE']! + '/parent/post-attendance-record';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // studentList.forEach()

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['parentId'] = userData['id'];
      params['studentList'] = children.toString();
      params['temperatureList'] = temperatureList.toString();
      // params['temperatureList'] = temperatureList.toString();
      // params['guestClassId'] = guestClassID;
      // params['isGuest'] = isGuest;
      // // print("========");
      // // print(children.toString());
      // // print("========");

      // // print('userData from shared pref');
      // // print(userDataString);

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      // // print('API call successful check in');
      // // print(url);
      // // print(headers);
      // // print(params);

      // // print(json.decode(response.body));

      Map<String, dynamic> responseData = json.decode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');

        List<Child> responseChildrenList = List<Child>.from(responseData['data']
            .map((itemJson) => Child.fromJson(itemJson))).toList();

        List<Child> finalUpdatedChildrenList = [];

        responseChildrenList.forEach((kid) {
          if (children.contains(kid.id)) {
            // // print(
            //     'yes this kids attendance was just now updated, ${kid.firstName}');
            finalUpdatedChildrenList.add(kid);
          }
        });

        returnData = {"status": "success", "message": finalUpdatedChildrenList};
        // // print('final response child list');
        // // print(responseChildrenList);

        userData['children'] = responseChildrenList;
        // userData['children'] = json.encode(responseChildrenList);
        String userDataUpdatedForSharedPreferance = json.encode(userData);

        // // print('final sharedPreference string is:');
        // // print(userDataUpdatedForSharedPreferance);

        if (prefs.containsKey('user')) {
          prefs.remove('user');
        }
        prefs.setString('user', userDataUpdatedForSharedPreferance);
      }
    } else {
      // // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> postAttendanceCheckout(List<int> children) async {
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

      final url =
          dotenv.env['API_BASE']! + '/parent/post-attendance-record-checkout';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // studentList.forEach()

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['parentId'] = userData['id'];
      params['studentList'] = children.toString();
      // params['temperatureList'] = temperatureList.toString();
      // params['temperatureList'] = temperatureList.toString();
      // params['guestClassId'] = guestClassID;
      // params['isGuest'] = isGuest;

      // // print('userData from shared pref');
      // // print(userDataString);

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      print(url);
      print(jsonEncode(params));
      print(headers);

      // // print('API call successful');
      // // print(response);

      // // print(json.decode(response.body));

      Map<String, dynamic> responseData = json.decode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');

        List<Child> responseChildrenList = List<Child>.from(responseData['data']
            .map((itemJson) => Child.fromJson(itemJson))).toList();

        List<Child> finalUpdatedChildrenList = [];

        responseChildrenList.forEach((kid) {
          if (children.contains(kid.id)) {
            // // print(
            //     'yes this kids attendance was just now updated, ${kid.firstName}');
            finalUpdatedChildrenList.add(kid);
          }
        });

        returnData = {"status": "success", "message": finalUpdatedChildrenList};
        // // print('final response child list');
        // // print(responseChildrenList);

        userData['children'] = responseChildrenList;
        // userData['children'] = json.encode(responseChildrenList);
        String userDataUpdatedForSharedPreferance = json.encode(userData);

        // // print('final sharedPreference string is:');
        // // print(userDataUpdatedForSharedPreferance);

        if (prefs.containsKey('user')) {
          prefs.remove('user');
        }
        prefs.setString('user', userDataUpdatedForSharedPreferance);
      }
    } else {
      // // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getAttendanceHistory(studentId) async {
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

      // // print('the parent id is :');
      // // print(userData['id']);
      // /parent/{parent_id}/student-attendance-record/{lang}/{student_id}
      final url = dotenv.env['API_BASE']! +
          '/parent/' +
          userData['id'].toString() +
          '/student-attendance-record/' +
          defaultLang +
          '/' +
          studentId.toString();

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
        // // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getActivityFeed() async {
    // // print('executing getActivityFeed API call...');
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

      final url = await dotenv.env['API_BASE']! +
          '/parent/' +
          userData['id'].toString() +
          '/get-activity-feed/' +
          defaultLang;

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };
      // // print("===========");
      // // print(url);

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      Map<String, dynamic> responseData = jsonDecode(response.body);

      // print('API call successful');
      // print("++++++++++++++++++++++++++++");
      // print(responseData.toString());

      // // print(jsonDecode(response.body));
      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  // Future<dynamic> getPhotoAlbums(int page, int perPage) async {
  //   // // print('executing getPhotoAlbums API call...');
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   var returnData = {};

  //   if (prefs.containsKey('user')) {
  //     var userDataString = prefs.getString('user')!;
  //     var userData = json.decode(userDataString);
  //     String userAccessToken = userData['accessToken'];

  //     var defaultLang = 'en';
  //     if (prefs.containsKey('appSettings')) {
  //       // print("""""" "object" """""");
  //       var langString = prefs.getString('appSettings')!;
  //       var langDecode = json.decode(langString);
  //       defaultLang = langDecode['lang'];
  //       // print(defaultLang);
  //     }

  //     // final url = await dotenv.env['API_BASE']! +
  //     //     '/parent/' +
  //     //     userData['id'].toString() +
  //     //     '/get-photo-albums/' +
  //     //     defaultLang;

  //       final url = await dotenv.env['API_BASE']! +
  //       '/parent/' +
  //       userData['id'].toString() +
  //       '/get-photo-albums/' +
  //       defaultLang +
  //       '?page=$page&per_page=$perPage';

  //     print(url);

  //     Map<String, String> headers = {
  //       'Content-Type': 'application/json',
  //       'Accept': 'application/json',
  //       'Authorization': 'Bearer $userAccessToken'
  //     };

  //     final response =
  //         await this.httpClient.get(Uri.parse(url), headers: headers);

  //     Map<String, dynamic> responseData = jsonDecode(response.body);

  //     // // print('API call successful');

  //     // // print(jsonDecode(response.body));
  //     if (responseData['status'] == "failed") {
  //       // // print('status failed');
  //       returnData = {"status": "failed", "message": responseData['message']};
  //     } else {
  //       // // print('status success');
  //       returnData = {"status": "success", "data": responseData['data']};
  //     }
  //   } else {
  //     // // print('no local user data found!');
  //     returnData = {
  //       "status": "failed",
  //       "message":
  //           'authentication_repository_return_messages.shared_preference_user_data_missing'
  //               .tr()
  //     };
  //   }

  //   return returnData;
  // }

Future<dynamic> getPhotoAlbums(int page, int perPage) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var returnData = {};

  if (prefs.containsKey('user')) {
    var userDataString = prefs.getString('user')!;
    var userData = json.decode(userDataString);
    String userAccessToken = userData['accessToken'];

    var defaultLang = 'en';
    if (prefs.containsKey('appSettings')) {
      var langString = prefs.getString('appSettings')!;
      var langDecode = json.decode(langString);
      defaultLang = langDecode['lang'];
    }

    final url = await dotenv.env['API_BASE']! +
        '/parent/' +
        userData['id'].toString() +
        '/get-photo-albums/' +
        defaultLang +
        '?page=$page&per_page=$perPage';

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $userAccessToken'
    };

    final response = await httpClient.get(Uri.parse(url), headers: headers);

    Map<String, dynamic> responseData = jsonDecode(response.body);
    var albumsData = responseData['data'];
    

    if (responseData['status'] == "failed") {
      returnData = {"status": "failed", "message": responseData['message']};
    } else {
      returnData = {"status": "success", "data": albumsData};
    }
  } else {
    returnData = {
      "status": "failed",
      "message": 'authentication_repository_return_messages.shared_preference_user_data_missing'.tr()
    };
  }

  return returnData;
}


  Future<dynamic> getNotices(int lastItemId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // // print(settingsString.toString());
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

      // final url = dotenv.env['API_BASE']! +
      //     '/parent/' +
      //     userData['id'].toString() +
      //     '/notices' +
      //     '/$defaultLang';

      final url = dotenv.env['API_BASE']! +
          '/parent/' +
          userData['id'].toString() +
          '/notices' +
          '/en';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };
      // // print("==========");

      // print(url);
      // // print(headers);
      // // print("==========");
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
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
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
          '/parent/' +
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

      // // print('API call successful');
      // // print("=====read mark=====");
      // // print(url);
      // // print(jsonDecode(response.body));
      // // print("==========");

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getEvents() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      var defaultLang = 'en';
      if (prefs.containsKey('appSettings')) {
        // // print("""""" "object" """""");
        var langString = prefs.getString('appSettings')!;
        var langDecode = json.decode(langString);
        defaultLang = langDecode['lang'];
        // // print(defaultLang);
      }

      // final url = dotenv.env['API_BASE']! + '/teacher/'+ userData['id'].toString() + '/photo-albums/' + defaultLang;
      final url = dotenv.env['API_BASE']! +
          '/parent/' +
          userData['id'].toString() +
          '/get-events/' +
          defaultLang;

      print(url);

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // print('getEvents API call successful');
      // print(url);
      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('no local user data found!');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getCalendarData(
      DateTime start_date, DateTime end_date) async {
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
      //format to be sent to the backend 2021-01-01
      String newStartDate = start_date.year.toString() +
          '-' +
          start_date.month.toString() +
          '-' +
          start_date.day.toString();
      String newEndDate = end_date.year.toString() +
          '-' +
          end_date.month.toString() +
          '-' +
          end_date.day.toString();

      // final url = dotenv.env['API_BASE']! + '/teacher/'+ userData['id'].toString() + '/photo-albums/' + defaultLang;
      final url = dotenv.env['API_BASE']! +
          '/parent/' +
          userData['id'].toString() +
          '/get-calendar-data/' +
          newStartDate +
          '/' +
          newEndDate +
          '/' +
          defaultLang;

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

      // // print(url);
      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('API call successful');

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('no local user data found!');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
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
          '/parent/' +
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
        // // print('no local user data found!');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> bookFreeEvent(int eventId, int quantity) async {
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

      final url = dotenv.env['API_BASE']! + '/parent/book-free-event';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['parentId'] = userData['id'];
      params['eventId'] = eventId;
      params['quantity'] = quantity;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      // // print(url);

      // // print('API call successful for bookFreeEvent()');

      // // print(jsonDecode(response.body));
      // // print(url);
      // // print(params);

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('status failed to book the event');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> postFormNotice(int formId, Map data) async {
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

      final url =
          dotenv.env['API_BASE']! + '/forms/send-form/' + formId.toString();

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      // Map<String, dynamic> params = Map();
      // params['lang'] = defaultLang;
      // params['parentId'] = userData['id'];
      // params['eventId'] = eventId;
      // params['quantity'] = quantity;
      // // print("=================#=================");
      // // print(jsonEncode(data));
      // // print("=================#=================");
      // // print(url);

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(data));

      Map<String, dynamic> responseData = jsonDecode(response.body);
      // // print(responseData);

      if (responseData['status'] != "success") {
        // // print('status failed to post the data');
        returnData = {"status": false, "message": responseData['message']};
        // return true;
        // // print(returnData);
        return returnData;
      } else {
        returnData = {"status": true, "message": responseData['data']};
        // return true;
        // // print(returnData);
        return returnData;
        // // print("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
        // // print(responseData['data']);
        // // print("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
        // if (responseData != null) {
        //   responseData = {
        //     "status": false,
        //     "message": 'Fail to send the data'.tr()
        //   };
        //   return returnData = {
        //     "status": false,
        //     "message": responseData['data']
        //   };
        // } else {
        //   return returnData = {
        //     "status": false,
        //     "message": responseData['data']
        //   };
        // }

        // // print('status success send the form');
        // returnData = {"status": "success", "data": responseData['data']};
        // return false;
        // return returnData;
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
      return returnData;
    }

    // return returnData;
  }

  Future<dynamic> getPaymentIntent(double amount, String productType,
      int productId, int quantity, String noRef) async {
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

      //cek apakah "total_tickets_remaining": 10, > 0

      final url = dotenv.env['API_BASE']! + '/parent/create-payment-intent';

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['parentId'] = userData['id'];
      params['amount'] = amount;
      params['productType'] = productType;
      params['productId'] = productId;
      params['quantity'] = quantity;
      params['receipt_email'] = userData['email'];
      params['customer'] = userData['email'];
      params['description'] = noRef;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      Map<String, dynamic> responseData = json.decode(response.body);
      // print("invoice repo : " + params.toString());
      // print("invoice repo : " + responseData.toString());

      if (responseData['status'] == "failed") {
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        returnData = {"status": "success", "data": responseData['data']};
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

  Future<dynamic> getInvoices() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];

      // String defaultLang = 'en';
      // if (prefs.containsKey('lang')) {
      //   defaultLang = prefs.getString('lang')!;
      //   //  var userData = prefs.getString('user')!;
      // } else {
      //   defaultLang = defaultLang;
      // }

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
          '/parent/' +
          userData['id'].toString() +
          '/get-invoices/' +
          defaultLang;

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      final response =
          await this.httpClient.get(Uri.parse(url), headers: headers);

      // // print('getEvents API call successful Invoices');
      // // print("============");
      // // print(url);
      // // print("============");

      // // print(jsonDecode(response.body));

      Map<String, dynamic> responseData = jsonDecode(response.body);

      if (responseData['status'] == "failed") {
        // // print('no local user data found!');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
        // // print('status success');
        returnData = {"status": "success", "data": responseData['data']};
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }

    return returnData;
  }

  Future<dynamic> getForm(int formId) async {
    var returnData = {};
    final url = dotenv.env['API_BASE']! + '/forms/' + formId.toString();

    final response = await this.httpClient.get(Uri.parse(url));
    // // print(response);
    // Map<String, dynamic> responseData = jsonDecode(response.body);
    List<dynamic> responseData = jsonDecode(response.body);
    return responseData;
  }

  Future<dynamic> confirmPayment(
      String paymentIntentId, String paymentMethod) async {
    var returnData = {};
    final url = dotenv.env['API_BASE']! + '/parent/confirm-payment-intent';

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    };

    final data = {
      'paymentIntentId': paymentIntentId,
      'payment_method': paymentMethod,
      // Tambahkan informasi pembayaran tambahan jika diperlukan
    };

    final response = await this
        .httpClient
        .post(Uri.parse(url), headers: headers, body: jsonEncode(data));
    Map<String, dynamic> responseData = json.decode(response.body);

    // print("invoice url" + url);
    // print("invoice data" + data.toString());
    // print("invoice confirm" + responseData.toString());

    if (response.statusCode == 200) {
      // print("confirm repo : " + responseData.toString());
      returnData = responseData;
      // Handle sukses konfirmasi pembayaran
    } else {
      print("confirm repo : " + responseData.toString());
      // Handle gagal konfirmasi pembayaran
      returnData = responseData;
    }
    return returnData;
  }
}
