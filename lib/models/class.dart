import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import 'child.dart';
import 'className.dart';

export 'class.dart';


class Class{
  int? id;
  String? classCode;
  ClassName? className;
  String? schoolCode;
  DateTime? startDate;
  DateTime? endDate;
  int? primaryTeacherId;
  dynamic secondaryLanguageTeachers;
  int? totalCheckedinStudents;
  int? totalStudents;
  List<dynamic>? students;

  Class({
    required this.id,
    required this.classCode,
    required this.className,
    required this.schoolCode,
    required this.startDate,
    required this.endDate,
    required this.primaryTeacherId,
    required this.secondaryLanguageTeachers,
    required this.totalCheckedinStudents,
    required this.totalStudents,
    required this.students,
  });


  factory Class.fromJson(dynamic json){
      return Class(
        id: json['id'],
        classCode: json['classCode'],
        className: json['class_name'] != null ? ClassName.fromJson(json['class_name']) : null,
        schoolCode: json['schoolCode'],
        startDate: DateTime.parse(json['startDate']),
        endDate: DateTime.parse(json['endDate']),
        primaryTeacherId: json['primaryTeacherId'],
        secondaryLanguageTeachers: json['secondaryLanguageTeachers'],
        totalCheckedinStudents: json['totalCheckedinStudents'],
        totalStudents: json['totalStudents'],
        students: json['students'] != null? new List<dynamic>.from( json['students'].map((itemJson) => Child.fromJson(itemJson))).toList() : null
      );
  }

  Map<String, dynamic> toJson() => {
    'id': this.id,
    'classCode': this.classCode,
    'className': this.className,
    'schoolCode': this.schoolCode,
    'startDate': this.startDate,
    'endDate' : this.endDate,
    'primaryTeacherId': this.primaryTeacherId,
    'secondaryLanguageTeachers' : this.secondaryLanguageTeachers,
    'totalCheckedinStudents' : this.totalCheckedinStudents,
    'totalStudents': this.totalStudents,
    'students': this.students
  };

  // Map<String, dynamic> toJson1() {
  //   return {
  //     'a': 'A'
  //   };
  // }

}