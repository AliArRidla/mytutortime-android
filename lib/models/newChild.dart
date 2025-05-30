// import 'package:equatable/equatable.dart';
// import 'package:meta/meta.dart';

// export 'child.dart';

// class NewChild {
//   int? id;
//   // String? accessToken;
//   // String? email;
//   String? firstName;
//   String? lastName;
//   int? roleId;
//   String? status;
//   String? gender;
//   // List<dynamic>? accNo = stringValue != null ? [stringValue] : null;
//   List<dynamic>? accNo;
//   List<dynamic>? accNoTeacher;
//   // teacher login
//   // String? accNo;
//   String? childNo;
//   List<dynamic>? schoolId;
//   int? guest;

//   NewChild(
//       {required this.id,
//       required this.firstName,
//       required this.lastName,
//       required this.roleId,
//       required this.status,
//       required this.gender,
//       required this.accNo,
//       required this.childNo,
//       required this.schoolId,
//       required this.guest});

//   Map<String, dynamic> toJson() => {
//         "id": this.id,
//         "firstName": this.firstName,
//         "lastName": this.lastName,
//         "roleId": this.roleId,
//         "status": this.status,
//         "gender": this.gender,
//         "accNo": this.accNo,
//         "childNo": this.childNo,
//         "schoolId": this.schoolId,
//         "guest": this.guest
//         // "school_ids": this.schoolIds
//       };

//   factory NewChild.fromJson(dynamic json) {
//     if (json['accNo'] is String) {
//       // print("=================================");
//       // print("is teacher");
//       // print(json['accNo']);
//       // print("=================================");

//       return NewChild(
//           id: json['id'],
//           // firstName : json['first_name'],
//           // lastName : json['last_name'],
//           // roleId: json['role_id'],
//           firstName : json['firstName'],
//           lastName: json['lastName'],
//           roleId: json['roleId'],
//           status: json['status'],
//           gender: json['gender'] != null ? json['gender'] : null,
//           accNo: json['accNo'] == null ? null : null,
//           childNo: json['childNo'] != null ? json['childNo'] : null,
//           schoolId: json['schoolId'] != null ? json['schoolId'] : null,
//           guest: json['guest']);
//     } else {
//       // // print("is not teacher");
//       // // print(json['accNo']);
//       List<dynamic>? accNoVar = [];
//       return NewChild(
//           id: json['id'],
//           // firstName : json['first_name'],
//           // lastName : json['last_name'],
//           // roleId: json['role_id'],
//           firstName: json['firstName'],
//           lastName: json['lastName'],
//           roleId: json['roleId'],
//           status: json['status'],
//           gender: json['gender'] != null ? json['gender'] : null,
//           accNo: json['accNo'] == null ? accNoVar : json['accNo'],
//           childNo: json['childNo'] != null ? json['childNo'] : null,
//           schoolId: json['schoolId'] != null ? json['schoolId'] : null,
//           guest: json['guest']);
//     }
//   }
// }


class NewChild {
  int? id;
  String? firstName;
  String? lastName;
  int? roleId;
  String? status;
  String? gender;
  List<dynamic>? accNo;
  List<dynamic>? accNoTeacher;
  String? childNo;
  List<dynamic>? schoolId;
  int? guest;
  int? classId; // Add this field

  NewChild(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.roleId,
      required this.status,
      required this.gender,
      required this.accNo,
      required this.childNo,
      required this.schoolId,
      required this.guest,
      this.classId // Add to constructor
      });

  Map<String, dynamic> toJson() => {
        "id": this.id,
        "firstName": this.firstName,
        "lastName": this.lastName,
        "roleId": this.roleId,
        "status": this.status,
        "gender": this.gender,
        "accNo": this.accNo,
        "childNo": this.childNo,
        "schoolId": this.schoolId,
        "guest": this.guest,
        "classId": this.classId // Add to JSON serialization
      };

  factory NewChild.fromJson(dynamic json) {
    if (json['accNo'] is String) {
      return NewChild(
          id: json['id'],
          firstName: json['firstName'],
          lastName: json['lastName'],
          roleId: json['roleId'],
          status: json['status'],
          gender: json['gender'] != null ? json['gender'] : null,
          accNo: json['accNo'] == null ? null : null,
          childNo: json['childNo'] != null ? json['childNo'] : null,
          schoolId: json['schoolId'] != null ? json['schoolId'] : null,
          guest: json['guest'],
          classId: json['classId'] // Add to fromJson
          );
    } else {
      List<dynamic>? accNoVar = [];
      return NewChild(
          id: json['id'],
          firstName: json['firstName'],
          lastName: json['lastName'],
          roleId: json['roleId'],
          status: json['status'],
          gender: json['gender'] != null ? json['gender'] : null,
          accNo: json['accNo'] == null ? accNoVar : json['accNo'],
          childNo: json['childNo'] != null ? json['childNo'] : null,
          schoolId: json['schoolId'] != null ? json['schoolId'] : null,
          guest: json['guest'],
          classId: json['classId'] // Add to fromJson
          );
    }
  }
}
