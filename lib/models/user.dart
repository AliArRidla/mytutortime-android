import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:mytutortime/models/child.dart';

export 'user.dart';



// class User extends Equatable{
//   final String id;
//   final String email;

//   const User(this.id,this.email);

//   @override
//   // TODO: implement props
//   // List<Object> get props => throw UnimplementedError();
//   List<Object> get props => [id,email];
// }


class User{
  int? id;
  String? accessToken;
  String? fcmToken;
  String? email;
  int? roleId;
  String? firstName;
  String? lastName;
  String? contactNo;
  String? address;
  List<dynamic>? accNos;

  List<dynamic>? schoolIds;
  List<dynamic>? children;



  User({
    required this.id, 
    required this.accessToken, 
    required this.fcmToken, 
    required this.email,
    required this.roleId,
    required this.firstName,
    required this.lastName,
    required this.contactNo,
    required this.address,
    required this.accNos,

    required this.schoolIds,
    required this.children,
  });

  Map<String, dynamic> toJson() => {
    "id": this.id,
    "accessToken": this.accessToken,
    "fcmToken": this.fcmToken,
    "email": this.email,
    "firstName": this.firstName,
    "lastName": this.lastName,
    "roleId": this.roleId,
    "contactNo": this.contactNo,
    "address": this.address,
    "accNos": this.accNos,
    "schoolIds": this.schoolIds,
    "children": this.children

    // "school_ids": this.schoolIds
  };

  // var tagObjsJson = jsonDecode(arrayObjsText)['tags'] as List;
  // List<Tag> tagObjs = tagObjsJson.map((tagJson) => Tag.fromJson(tagJson)).toList();
  
  factory User.fromJson(dynamic json){
    
    return User(id: json['id'], 
    accessToken: json['accessToken'], 
    fcmToken: json['fcmToken'], 
    email: json['email'], 
    roleId: json['roleId'], 
    firstName: json['firstName'], 
    lastName: json['lastName'], 
    contactNo: json['contactNo'], 
    address: json['address'],
    accNos: json['accNos'], 
    schoolIds: json['schoolIds'], 
    children: json['children'] != null? new List<dynamic>.from( json['children'].map((itemJson) => Child.fromJson(itemJson))).toList() : null
    );
  }
  

  factory User.fromJsonOld(dynamic json){


    // var userChildren = json['children'] as List<dynamic>;  
    // List<Child> childrenList = <Child>[];
    //   userChildren.forEach((element) {
    //     Child child = Child.fromJson(element);
    //     childrenList.add(child);
    //   });
    // if(json['user']['role_id'] == 3){ //teacher
        // List<dynamic> childrenList = null;

        return User(
          id: json['user']['id'] != null ? json['user']['id'] : null ,
          accessToken: json['access_token'] != null ? json['access_token']: null,
          fcmToken: json['fcm_token'] != null ? json['access_token']: null,
          email: json['user']['email'] != null ? json['user']['email'] : null,
          roleId: json['user']['role_id'] != null ? json['user']['role_id'] : null,
          firstName: json['user']['first_name'] != null ? json['user']['first_name'] : null,
          lastName: json['user']['last_name'] != null ? json['user']['last_name'] : null,
          contactNo: json['user']['contact_no'] != null ? json['user']['contact_no'] : null,
          address: json['address'] != null ? json['address'] : null,
          accNos: json['user']['acc_no'] != null ? json['user']['acc_no'] : null,
          schoolIds: json['user']['school_ids'] != null ? json['user']['school_ids'] : null,
          // children: json['user']['children'] != null? json['user']['children'] : null
          // children: userChildren.isEmpty ? null : userChildren
          // children: json['user']['children'] != null? new List<dynamic>json['children'].map((itemJson) => Child.fromJson(itemJson)).toList();

          children: json['children'] != null? new List<dynamic>.from( json['children'].map((itemJson) => Child.fromJson(itemJson))).toList() : null
          // seriesNo: json["series_no"] != null ? new List<SeriesNo>.from( json["series_no"].map((x) => SeriesNo.fromJson(x))) : List<SeriesNo>().
        );
        
    // }else{ //parent
    //    List<dynamic> childrenList =  json['children'].map((itemJson) => Child.fromJson(itemJson)).toList();

    //     return User(
    //       id: json['user']['id'] != null ? json['user']['id'] : null ,
    //       accessToken: json['access_token'] != null ? json['access_token']: null,
    //       email: json['user']['email'] != null ? json['user']['email'] : null,
    //       roleId: json['user']['role_id'] != null ? json['user']['role_id'] : null,
    //       firstName: json['user']['first_name'] != null ? json['user']['first_name'] : null,
    //       lastName: json['user']['last_name'] != null ? json['user']['last_name'] : null,
    //       contactNo: json['user']['contact_no'] != null ? json['user']['contact_no'] : null,
    //       accNos: json['user']['acc_no'] != null ? json['user']['acc_no'] : null,
    //       schoolIds: json['user']['school_ids'] != null ? json['user']['school_ids'] : null,
    //       // children: json['user']['children'] != null? json['user']['children'] : null
    //       // children: userChildren.isEmpty ? null : userChildren
    //       children: childrenList
        
    //     );
    // }
   


    // throw new FormatException(); 
  //   return User(
  //     id: json['user']['id'] != null ? json['user']['id'] : null ,
  //     accessToken: json['access_token'] != null ? json['access_token']: null,
  //     email: json['user']['email'] != null ? json['user']['email'] : null,
  //     roleId: json['user']['role_id'] != null ? json['user']['role_id'] : null,
  //     firstName: json['user']['first_name'] != null ? json['user']['first_name'] : null,
  //     lastName: json['user']['last_name'] != null ? json['user']['last_name'] : null,
  //     contactNo: json['user']['contact_no'] != null ? json['user']['contact_no'] : null,
  //     accNos: json['user']['acc_no'] != null ? json['user']['acc_no'] : null,
  //     schoolIds: json['user']['school_ids'] != null ? json['user']['school_ids'] : null,
  //     // children: json['user']['children'] != null? json['user']['children'] : null
  //     // children: userChildren.isEmpty ? null : userChildren
  //     children: childrenList
    
  //   );
    
  }


  }

  // static User? fromJson(dynamic json){

  //   try(){

  //   }

  // }

