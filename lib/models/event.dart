import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

//this class is for the calendar module
//the main parameter is the _type, the type could be any one of the following [class,event,notice]

class Event {
  dynamic titleTranslate;
  dynamic title;
  final dynamic _type;
  final dynamic studentNames;
  final dynamic startTime;
  final dynamic endTime;
  final DateTime?
      date; //the date will come from backend db for event & notice (except class type)
  final DateTime? bookByDate;
  final bool? lastDayToBook;
  final dynamic teacherName;
  final dynamic description;
  final dynamic location;

  // data from holidays
  dynamic titleHoliday;
  dynamic schoolId;
  dynamic holidayDate;

  Event({
    this.titleTranslate,
    this.title,
    required type,
    this.studentNames = '',
    this.startTime,
    this.endTime,
    this.date,
    this.bookByDate,
    this.lastDayToBook,
    this.teacherName,
    this.description,
    this.location,
    this.titleHoliday,
    this.schoolId,
    this.holidayDate,
  }) : _type = type;

  dynamic get type => _type;

  // String get title => title;

  Map<String, dynamic> toMap() => {
        'titleTranslate': this.titleTranslate,
        'title': this.title,
        'type': this._type,
        'studentNames': this.studentNames,
        'startTime': this.startTime,
        'endTime': this.endTime,
        'date': this.date,
        'bookByDate': this.bookByDate,
        'lastDayToBook': this.lastDayToBook,
        'teacherName': this.teacherName,
        'description': this.description,
        'location': this.location,
        'titleHoliday': this.titleHoliday,
        'schoolId': this.schoolId,
        'holidayDate': this.holidayDate,
      };
}
