import 'dart:convert';
import 'dart:developer';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:uuid/uuid.dart';

class FirebaseService {
  // Firestore.instance.collection("messages");

  sendMessage(Map<String, dynamic> message) async {
    // await Firebase.initializeApp();
    await FirebaseFirestore.instance
        .collection("messages")
        .add(message)
        .catchError((e) {
      print('there was an error sending message');
      // print(e.toString());
    });
  }

  sendMessageToExistingChat(message, chatboxId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      if (userId != null) {
        Map<String, dynamic> messageData = {
          "userName": userData['firstName'],
          "fromUser": userId,
          "message": message,
          "type": "text",
          "status": "unread",
          "sentAt": DateTime.now()
        };
        print(messageData.toString());
        await FirebaseFirestore.instance
            .collection('chats/$chatboxId/messages')
            .add(messageData);
        await FirebaseFirestore.instance
            .collection('chats')
            .doc(chatboxId)
            .update({'lastMessageTimestamp': DateTime.now()});
      }
    } else {
      print(
          'sendMessageToExistingChat - failed to get user data from shared preference');
    }
  }

  sendMessageToExistingImage(imageFile, chatboxId) async {
    String fileName = Uuid().v1();
    int status = 1;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      var ref =
          FirebaseStorage.instance.ref().child('images').child("$fileName");
      var uploadTask = await ref.putFile(imageFile!).catchError((error) async {
        await FirebaseFirestore.instance
            .collection('chats/$chatboxId/messages')
            .doc(chatboxId)
            .delete();
        status = 0;
        // print("===================");
        // print(error);
        // print(chatboxId);
        // print("===================");
      });
      String imgUrl = await uploadTask.ref.getDownloadURL();

      if (userId != null) {
        Map<String, dynamic> messageData = {
          "userName": userData['firstName'],
          "fromUser": userId,
          "message": imgUrl,
          "type": "img",
          "status": "unread",
          "sentAt": DateTime.now()
        };

        await FirebaseFirestore.instance
            .collection('chats/$chatboxId/messages')
            .add(messageData);
        await FirebaseFirestore.instance
            .collection('chats')
            .doc(chatboxId)
            .update({'lastMessageTimestamp': DateTime.now()});

        // if (status == 1) {
        //   String imgUrl = await uploadTask.ref.getDownloadURL();
        //   print("===================");
        //   print(imgUrl);
        //   print(chatboxId);
        //   print("===================");
        //   await FirebaseFirestore.instance
        //       .collection('chats/$chatboxId/messages')
        //       .doc(chatboxId)
        //       .update({"message": imgUrl});
        // }
      }
    } else {
      print(
          'sendMessageToExistingChat - failed to get user data from shared preference');
    }
  }

  sendMessageToExistingFile(nameFile, selectedFile, chatboxId) async {
    String fileName = Uuid().v1();
    int status = 1;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      var ref = FirebaseStorage.instance.ref().child('docs').child("$fileName");
      var uploadTask =
          await ref.putFile(selectedFile!).catchError((error) async {
        await FirebaseFirestore.instance
            .collection('chats/$chatboxId/messages')
            .doc(chatboxId)
            .delete();
        status = 0;
        // print("===================");
        // print(error);
        // print(chatboxId);
        // print("===================");
      });
      String docUrl = await uploadTask.ref.getDownloadURL();

      if (userId != null) {
        Map<String, dynamic> messageData = {
          "userName": userData['firstName'],
          "fromUser": userId,
          "message": docUrl,
          "type": "file",
          "status": "unread",
          "title": nameFile,
          "sentAt": DateTime.now()
        };

        await FirebaseFirestore.instance
            .collection('chats/$chatboxId/messages')
            .add(messageData);
        await FirebaseFirestore.instance
            .collection('chats')
            .doc(chatboxId)
            .update({'lastMessageTimestamp': DateTime.now()});

        // if (status == 1) {
        //   String imgUrl = await uploadTask.ref.getDownloadURL();
        //   print("===================");
        //   print(imgUrl);
        //   print(chatboxId);
        //   print("===================");
        //   await FirebaseFirestore.instance
        //       .collection('chats/$chatboxId/messages')
        //       .doc(chatboxId)
        //       .update({"message": imgUrl});
        // }
      }
    } else {
      print(
          'sendMessageToExistingChat - failed to get user data from shared preference');
    }
  }

  Future<String> createChatAndSendFirstMessageFile(
      nameFile, selectedFile, toUserId) async {
    String fileName = Uuid().v1();
    int status = 1;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      Map<String, dynamic> chatdata = {
        "user1": userId,
        "user2": toUserId,
        "createdAt": DateTime.now(),
        "lastMessageTimestamp": DateTime.now()
      };
      DocumentReference docRef =
          await FirebaseFirestore.instance.collection('chats').add(chatdata);
      var docRefId = docRef.id;
      var ref = FirebaseStorage.instance.ref().child('docs').child("$fileName");

      var uploadTask =
          await ref.putFile(selectedFile!).catchError((error) async {
        await FirebaseFirestore.instance
            .collection('chats/$docRefId/messages')
            .doc(fileName)
            .delete();
        status = 0;
        // print("===================");
        // print(error);
        // print(docRefId);
        // print("===================");
      });

      if (status == 1) {
        String docUrl = await uploadTask.ref.getDownloadURL();
        Map<String, dynamic> messageData = {
          "userName": userData['firstName'],
          "fromUser": userId,
          "message": docUrl,
          "type": "file",
          "status": "unread",
          "title": nameFile,
          "sentAt": DateTime.now()
        };
        FirebaseFirestore.instance
            .collection('chats/$docRefId/messages')
            .add(messageData);
        // print(docUrl);
        // BlocProvider.of<TeachermessagedetailBloc>(context)
        //   ..add(TeachermessagedetailFirstMessageSent(docRefId));

        return docRefId;
      }
      return '';
    } else {
      return '';
    }
  }

  Future<String> createChatAndSendFirstMessageImage(imageFile, toUserId) async {
    String fileName = Uuid().v1();
    int status = 1;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      Map<String, dynamic> chatdata = {
        "user1": userId,
        "user2": toUserId,
        "createdAt": DateTime.now(),
        "lastMessageTimestamp": DateTime.now()
      };
      DocumentReference docRef =
          await FirebaseFirestore.instance.collection('chats').add(chatdata);
      var docRefId = docRef.id;
      var ref =
          FirebaseStorage.instance.ref().child('images').child("$fileName");

      var uploadTask = await ref.putFile(imageFile!).catchError((error) async {
        await FirebaseFirestore.instance
            .collection('chats/$docRefId/messages')
            .doc(fileName)
            .delete();
        status = 0;
        // print("===================");
        // print(error);
        // print(docRefId);
        // print("===================");
      });

      if (status == 1) {
        String imgUrl = await uploadTask.ref.getDownloadURL();
        Map<String, dynamic> messageData = {
          "userName": userData['firstName'],
          "fromUser": userId,
          "message": imgUrl,
          "type": "img",
          "status": "unread",
          "sentAt": DateTime.now()
        };
        FirebaseFirestore.instance
            .collection('chats/$docRefId/messages')
            .add(messageData);
        // print(imgUrl);
        // BlocProvider.of<TeachermessagedetailBloc>(context)
        //   ..add(TeachermessagedetailFirstMessageSent(docRefId));

        return docRefId;
      }
      return '';
    } else {
      return '';
    }
  }

  Future<String> createChatAndSendFirstMessage(message, toUserId) async {
    // final collRef = FirebaseFirestore.instance.collection('chats');
    // DocumentReference docReference = collRef.doc();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      Map<String, dynamic> chatdata = {
        "user1": userId,
        "user2": toUserId,
        "createdAt": DateTime.now(),
        "lastMessageTimestamp": DateTime.now()
      };
      // print("==========!!send!!==========");
      // print(chatdata);
      // print("==========!!send!!==========");

      DocumentReference docRef =
          await FirebaseFirestore.instance.collection('chats').add(chatdata);
      // print(docRef.id);
      var docRefId = docRef.id;

      Map<String, dynamic> messageData = {
        "userName": userData['firstName'],
        "fromUser": userId,
        "message": message,
        "type": "text",
        "status": "unread",
        "sentAt": DateTime.now()
      };

      // print("==========!!receive!!==========");
      // print(messageData);
      // print("==========!!receive!!==========");

      FirebaseFirestore.instance
          .collection('chats/$docRefId/messages')
          .add(messageData);
      return docRefId;
    } else {
      return '';
    }
  }

  Future<dynamic> firebaseSignInwithEmailAndPassword(email, password) async {
    // print('calling customSignInwithCustomtoken function');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      // await FirebaseAuth.instance.signInWithCustomToken();

      try {
        //  await FirebaseAuth.instance.signInWithCustomToken(userAccessToken);
        //  await FirebaseAuth.instance.signInAnonymously();
        await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email, password: password);
        // print('success to login firebase');
        return "success";
      } on FirebaseAuthException catch (e) {
        print('Failed with error code: ${e.code}');
        print(e.message);

        if (e.code == "wrong-password") {
          print("email : " + email);
          print("password : " + password);
          // await FirebaseAuth.instance
          //     .signInWithEmailAndPassword(email: email, password: '');
          return "success";

          // await resetPassword(email);
          //  await signUpNewUser(email, password);
        }

        if (e.code == "user-not-found") {
          print("firebase " + e.code);
          //create a new user
          await FirebaseAuth.instance
              .createUserWithEmailAndPassword(email: email, password: password);
          try {
            UserCredential userCredential = await FirebaseAuth.instance
                .createUserWithEmailAndPassword(
                    email: email, password: password);
          } on FirebaseAuthException catch (e) {
            if (e.code == 'weak-password') {
              print('The password provided is too weak.');
            } else if (e.code == 'email-already-in-use') {
              print('The account already exists for that email.');
            }
          } catch (e) {
            print(e);
          }
        }
      }
    } else {
      // print("failed");
      returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }
  }

  // Fungsi untuk mengirim email reset kata sandi
  Future<void> resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      print('Password reset email sent to $email');
    } on FirebaseAuthException catch (e) {
      print('Failed to send reset email: ${e.code}');
      print(e.message);
    }
  }

  Future<void> signUpNewUser(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      print('Akun baru telah berhasil dibuat');
    } on FirebaseAuthException catch (e) {
      print('Gagal membuat akun: ${e.code}');
      print(e.message);
    }
  }

  firebaseLogout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? oldToken = prefs.getString('fcmToken');
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      int userId = userData['id'];

      // Find and delete the FCM token associated with this user ID
      var tokenDocs = await FirebaseFirestore.instance
          .collection('fcmTokens')
          .where('token', isEqualTo: oldToken)
          .get();

      for (var doc in tokenDocs.docs) {
        await doc.reference.delete();
        print('Deleted FCM token document with ID: ${doc.id}');
      }

      print('FCM token deleted for user ID: $userId');
      print('User logged out' + oldToken.toString());
    } else {
      print('User data not found in SharedPreferences');
    }
    await FirebaseAuth.instance.signOut();
  }

  dynamic firebaseGetCurrentUSer() {
    Map<String, dynamic> newUser = {};
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      newUser = {
        "uid": user.uid,
        "email": user.email,
      };
    }
    return newUser;
  }

  getCurrentUserChats() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var returnData = {};

    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      List<dynamic> chats = [];
      List<dynamic> finalChats = [];

      // print('my current user id is: ');
      // print(userId);

      final querySnapshot = await FirebaseFirestore.instance
          .collection("chats")
          .where("user1", isEqualTo: userId)
          .orderBy('lastMessageTimestamp')
          .get()
          .then((value) {
        // print('printing get chats collection executed!');
        // print('total items found!');
        // print(value.docs.length);
        if (value.docs.length > 0) {
          // value.docs.forEach((result) {
          for (final result in value.docs) {
            // print('printing each chatwithuser as user1');
            // print(result.data());
            Map<String, dynamic> chatdata = result.data();
            chatdata["chat_id"] = result.id;
            chatdata["newChat"] = false;
            chats.add(chatdata);
            // });
          }
        }
      });

      await FirebaseFirestore.instance
          .collection("chats")
          .where("user2", isEqualTo: userId)
          .orderBy('lastMessageTimestamp')
          .get()
          .then((value) {
        // print('printing get chats collection executed!');
        // print('total items found!');
        // print(value.docs.length);
        if (value.docs.length > 0) {
          for (final result in value.docs) {
            // }
            // value.docs.forEach((result) {
            // print('printing each chatwithuser');
            // print(result.data());
            Map<String, dynamic> chatdata = result.data();
            chatdata["chat_id"] = result.id;
            chatdata["newChat"] = false;
            chats.add(chatdata);
            // });
          }
        }
      });

      // print('-----------all the chats from firebase-------------');

      // debugPrint(jsonEncode(chats));

      // print('-----all the chats from firebase ends here--------');
      int totalUnreadMessages = 0;
      for (final chatItem in chats) {
        Map<String, dynamic> finalChatItem = chatItem;
        await FirebaseFirestore.instance
            .collection("chats/${chatItem['chat_id']}/messages")
            .where("fromUser", isNotEqualTo: userId)
            .where('status', isEqualTo: "unread")
            .get()
            .then((messagesValue) {
          finalChatItem["unreadCount"] = messagesValue.docs.length;
          totalUnreadMessages = totalUnreadMessages + messagesValue.docs.length;
        });
        finalChats.add(finalChatItem);
      }

      // chats.sort((a, b) {
      //   Timestamp lastMessageDateTimeRawA = a['lastMessageTimestamp'];
      //   DateTime lastMessageDateTimeA = lastMessageDateTimeRawA.toDate();
      //   // DateTime lastMessageDateTimeA = t.toDate();
      //   // DateTime lastMessageDateTimeA = DateTime.parse(a.lastMessageTimestamp);
      //   Timestamp lastMessageDateTimeRawB = b['lastMessageTimestamp'];

      //   DateTime lastMessageDateTimeB = lastMessageDateTimeRawB.toDate();
      //   // Timestamp lastMessageDateTimeB = a['lastMessageTimestamp'];

      //   return -lastMessageDateTimeA.compareTo(lastMessageDateTimeB);
      // });

      // print('here are all the chats ');
      // print(finalChats);
      returnData = {
        "status": "success",
        "current_user_local_id": userId,
        "data": finalChats,
        "totalUnreadMessages": totalUnreadMessages
      };
      // Stream collectionStream = FirebaseFirestore.instance.collection('users').snapshots();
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

  Future<bool> checkIfTokenExists(String fcmToken) async {
    bool status = false;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      await FirebaseFirestore.instance
          .collection("fcmTokens")
          .where("token", isEqualTo: fcmToken)
          .where('userId', isEqualTo: userId)
          .get()
          .then((value) {
        if (value.docs.length > 0) {
          status = true;
          print('token exists in database!');
          print(userId);
        }
      });
    }

    return status;
  }

  storeFCMToken(String fcmToken) async {
    print('calling storeFCMToken() function');
    var returnData = {};
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];

      Map<String, dynamic> fcmTokenRecord = {
        "userId": userId,
        "token": fcmToken,
        "createdAt": DateTime.now(),
        "lastUsedAt": DateTime.now()
      };

      DocumentReference docRef = await FirebaseFirestore.instance
          .collection('fcmTokens')
          .add(fcmTokenRecord);
      // print('token has been saved to firestore database');
      // print(docRef.id);

      if (docRef.id != null) {
        return returnData = {"status": "success"};
      } else {
        return returnData = {
          "status": "failed",
          "message":
              "failed to store fcm token through storeFCMToken() function"
        };
      }
    } else {
      print('user data not found in shared preference');
      return returnData = {
        "status": "failed",
        "message":
            'authentication_repository_return_messages.shared_preference_user_data_missing'
                .tr()
      };
    }
  }

  Future<void> markMessagesAsReadByUser(chatId) async {
    // print('calling markMessagesAsReadByUser() ');
    // print(chatId);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      String userAccessToken = userData['accessToken'];
      int userId = userData['id'];
      await FirebaseFirestore.instance
          .collection("chats/$chatId/messages")
          .where("fromUser", isNotEqualTo: userId)
          .where('status', isEqualTo: "unread")
          .get()
          .then((messagesValues) {
        messagesValues.docs.forEach((messageItem) async {
          await FirebaseFirestore.instance
              .collection("chats/$chatId/messages")
              .doc(messageItem.id)
              .update({"status": "read"});
        });
      });
    }
  }
}
