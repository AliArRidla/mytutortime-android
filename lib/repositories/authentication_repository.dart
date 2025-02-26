import 'dart:async';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:meta/meta.dart';

import 'dart:convert';
import 'package:http/http.dart' show Client;
import 'package:mytutortime/custom_var.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mytutortime/models/user.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';

// enum AuthenticationStatus { unknown, authenticated, unauthenticated }

class AuthenticationRepository {
// final _controller = StreamController<AuthenticationStatus>();
  Client httpClient = Client();

  Future<void> addTokenFcm(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      int idUser = userData['id'];
      final saveTokenUrl = dotenv.env['API_BASE']! + '/add-token';
      Map<String, dynamic> params = {'id': idUser, 'token': token};
      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      final response = await this.httpClient.post(
            Uri.parse(saveTokenUrl),
            headers: headers,
            body: jsonEncode(params),
          );
      print("🚀 ~ Future<void>addTokenFcm ~ response:" + response.body);
      if (response.statusCode == 200) {
        // Token ditambahkan berhasil
        print('Token added successfully');
      } else {
        // Tangani kesalahan
        print('Failed to add token: ${response.body}');
      }
    }
  }

  Future<void> updateTokenFcm(String? newToken, String? oldToken) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      int idUser = userData['id'];

      final updateTokenUrl = dotenv.env['API_BASE']! + '/update-token';
      Map<String, dynamic> params = {
        'id': idUser,
        'old_token': oldToken,
        'new_token': newToken,
      };

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      final response = await this.httpClient.post(
            Uri.parse(updateTokenUrl),
            headers: headers,
            body: jsonEncode(params),
          );
      print("🚀 ~ Future<void>updateTokenFcm ~ response:" + response.body);

      // Handle response
    }
  }

Future<void> deleteTokenFcm(dynamic userId, dynamic token) async {
  print('Accessed repo deleteTokenFcm');    
  print("🚀 ~ deleteTokenFcm ~ token: $token");

  final deleteTokenUrl = dotenv.env['API_BASE']! + '/delete-token';
  Map<String, dynamic> params = {
    'id': userId,
    'token': token, // Sertakan token yang ingin dihapus
  };

  Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    // 'Authorization': 'Bearer $userAccessToken' // Jika diperlukan
  };

  try {
    // Post URL
    final response = await this.httpClient.post(
      Uri.parse(deleteTokenUrl),
      headers: headers,
      body: jsonEncode(params),
    );

    // Check the response status
    if (response.statusCode == 200) {
      Map<String, dynamic> responseData = jsonDecode(response.body);
      print("🚀 ~ deleteTokenFcm ~ responseData: $responseData");
      // Handle successful deletion if needed
    } else {
      print("🚨 ~ deleteTokenFcm ~ Error: ${response.statusCode} - ${response.reasonPhrase}");
      // Optionally handle specific response codes here
    }
  } catch (error) {
    print("🚨 ~ deleteTokenFcm ~ Exception: $error");
    // Handle any exceptions that may occur
  }
}


  // Future<Object> logIn({@required String email,@required String password}) async {
  Future<dynamic> logIn(
      {required String email, required String password}) async {
    assert(email != null);
    assert(password != null);

    SharedPreferences prefs = await SharedPreferences.getInstance();

    // prefs.getString('lang');
    String defaultLang = 'en';
    if (prefs.containsKey('lang')) {
      defaultLang = prefs.getString('lang')!;
      //  var userData = prefs.getString('user')!;
    } else {
      defaultLang = defaultLang;
    }

    // final loginUrl = 'https://mtt.wecreatelabs.com.hk/api/login';
    final loginUrl = dotenv.env['API_BASE']! + '/login';

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    };
    Map<String, String> params = Map();
    params['email'] = email;
    params['password'] = password;
    params['lang'] = defaultLang;

    // final response = await Uri.https(loginUrl,'/api/login',{params});

    final response = await this
        .httpClient
        .post(Uri.parse(loginUrl), headers: headers, body: jsonEncode(params));

    Map<String, dynamic> data = jsonDecode(response.body);

    if (data['status'] == 'failed') {
      var returnData = {
        "status": "failed",
        "user": null,
        "message": data['message'],
      };

      return returnData;
    } else {
      //when login information is correct

      try {
        User? user = User.fromJson(data['data']['user']);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        // prefs.clear();
        if (prefs.containsKey('user')) {
          prefs.remove('user');
        }
        prefs.setString('user', jsonEncode(user));

        var returnData = {"status": "success", "user": user};

        return returnData;
      } catch (e) {
        // // print('there was an error when trying to create an user object');
        // // print(e.toString());

        var returnData = {
          "status": "failed",
          "user": null,
          "message": e.toString(),
        };

        return returnData;
      }
    }
  }

  Future<dynamic> checkIfUserLoggedIn() async {
    // // print('checking if the user is logged in ......');
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userData = prefs.getString('user')!;
      // // print('user data string from shared preferences');
      // // print(userData);
      return userData;
    }

    return null;
  }

  Future<String> logOut() async {
    //clear cache
    // return 'logged_out';
    print('access repo logout');
    var cache = DefaultCacheManager();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await cache.emptyCache();
    if (prefs.containsKey('user')) {
      return 'failed';
    } else {
      return 'cleared';
    }
  }

  Future<dynamic> resetPassword({required String email}) async {
    assert(email != null);

    // final url = 'https://mtt.wecreatelabs.com.hk/api/reset-password';
    final url = dotenv.env['API_BASE']! + '/reset-password';

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    };
    Map<String, String> params = Map();
    params['email'] = email;

    final response = await this
        .httpClient
        .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

    Map<String, dynamic> data = jsonDecode(response.body);

    var returnData = {};

    if (data['code'] == 200) {
      returnData = {"status": "successful"};
    } else {
      returnData = {"status": "failed", "message": data['message']};
    }

    return returnData;
  }

  Future<dynamic> updatePassword(
      {required String oldPassword, required String newPassword}) async {
    final url = dotenv.env['API_BASE']! + '/update-password';

    SharedPreferences prefs = await SharedPreferences.getInstance();

    // // print('// printing from authentication respository');
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);

      String userAccessToken = userData['accessToken'];

      String defaultLang = 'en';
      if (prefs.containsKey('lang')) {
        defaultLang = prefs.getString('lang')!;
      } else {
        defaultLang = defaultLang;
      }

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, String> params = Map();
      params['lang'] = defaultLang;
      params['email'] = userData['email'];
      params['current_password'] = oldPassword;
      params['new_password'] = newPassword;

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      Map<String, dynamic> responseData = jsonDecode(response.body);
      if (responseData['status'] == "failed") {
        // // print('status failed');
        returnData = {"status": "failed", "message": responseData['message']};
      } else {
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

  Future<dynamic> updateProfile(
      {dynamic email = '',
      dynamic phoneNumber = '',
      dynamic address = ''}) async {
    final url = dotenv.env['API_BASE']! + '/update-profile';

    SharedPreferences prefs = await SharedPreferences.getInstance();

    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);

      // // print(userData);
      // // print(userData['email']);
      String userAccessToken = userData['accessToken'];
      String userId = userData['id'].toString();
      String userOldEmail = userData['email'];

      String defaultLang = 'en';
      if (prefs.containsKey('lang')) {
        defaultLang = prefs.getString('lang')!;
        //  var userData = prefs.getString('user')!;
      } else {
        defaultLang = defaultLang;
      }

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $userAccessToken'
      };

      Map<String, dynamic> params = Map();
      params['lang'] = defaultLang;
      params['old_email'] = userOldEmail;
      params['user_id'] = userId;

      params['email'] = email;
      params['phone_number'] = phoneNumber;
      params['address'] = address;

      // // print('reached authentication repository: ');
      // // print('the final data is :');
      // // print('email : $email');
      // // print('number: $phoneNumber');
      // // print('address: $address');

      final response = await this
          .httpClient
          .post(Uri.parse(url), headers: headers, body: jsonEncode(params));

      // // print('the response is back!!');
      // // print(response.body);
      // final Response = await this.httpClient.post(Uri.parse(url), headers: headers, body: jsonEncode(params));
      // // print(jsonDecode(response.body));

      Map<String, dynamic> data = jsonDecode(response.body);

      // // print('json decoded data');
      // // print(data);

      if (data['status'] == 'failed') {
        // // print('response status failed');
        var returnData = {
          "status": "failed",
          "user": null,
          "message": data['message'],
        };

        return returnData;
      } else {
        try {
          User? user = User.fromJson(data['data']['user']);

          // // print('user object is created successfully');
          // // print(user);

          SharedPreferences prefs = await SharedPreferences.getInstance();
          // prefs.clear();
          if (prefs.containsKey('user')) {
            prefs.remove('user');
          }
          prefs.setString('user', jsonEncode(user));

          var returnData = {"status": "success", "user": user};

          // // print('saved user in shared preference successfully');
          return returnData;
        } catch (e) {
          // // print('there was an error when trying to create an user object');
          // // print(e.toString());

          var returnData = {
            "status": "failed",
            "user": null,
            "message": e.toString(),
          };

          return returnData;
        }
      }
    } else {
      // // print('no local user data found!');
      returnData = {
        "status": "failed",
        "user": null,
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };

      return returnData;
    }
  }

  // Future<dynamic> updateLanguange(
  //   dynamic lang,
  // ) async {
  //   final url = dotenv.env['API_BASE']! + '/update-languange';

  //   SharedPreferences prefs = await SharedPreferences.getInstance();

  //   var returnData = {};

  //   if (prefs.containsKey('user')) {
  //     var userDataString = prefs.getString('user')!;
  //     var userData = json.decode(userDataString);

  //     String userId = userData['id'].toString();
  //     String userOldEmail = userData['email'];

  //     String defaultLang = 'en';
  //     if (prefs.containsKey('lang')) {
  //       defaultLang = prefs.getString('lang')!;
  //       //  var userData = prefs.getString('user')!;
  //     } else {
  //       defaultLang = defaultLang;
  //     }

  //     Map<String, String> headers = {
  //       'Content-Type': 'application/json',
  //       'Accept': 'application/json',
  //     };

  //     Map<String, dynamic> params = Map();
  //     params['lang'] = lang;
  //     params['old_email'] = userOldEmail;
  //     params['user_id'] = userId;

  //     final response = await this
  //         .httpClient
  //         .post(Uri.parse(url), headers: headers, body: jsonEncode(params));
  //     Map<String, dynamic> data = jsonDecode(response.body);
  //     if (data['status'] == 'failed') {
  //       // // print('response status failed');
  //       var returnData = {
  //         "status": "failed",
  //         "user": null,
  //         "message": data['message'],
  //       };

  //       return returnData;
  //     } else {
  //       try {
  //         User? user = User.fromJson(data['data']['user']);

  //         SharedPreferences prefs = await SharedPreferences.getInstance();
  //         // prefs.clear();
  //         if (prefs.containsKey('user')) {
  //           prefs.remove('user');
  //         }
  //         prefs.setString('user', jsonEncode(user));

  //         var returnData = {"status": "success", "user": user};

  //         return returnData;
  //       } catch (e) {
  //         var returnData = {
  //           "status": "failed",
  //           "user": null,
  //           "message": e.toString(),
  //         };

  //         return returnData;
  //       }
  //     }
  //   } else {
  //     // // print('no local user data found!');
  //     returnData = {
  //       "status": "failed",
  //       "user": null,
  //       "message":
  //           'authentication_repository_return_messages.shared_preference_user_data_missing'
  //               .tr()
  //     };

  //     return returnData;
  //   }
  // }
}
