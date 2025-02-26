import 'package:flutter/material.dart';
import 'package:mytutortime/screens/parent/attendance.dart';
import 'package:mytutortime/screens/parent/checkin_checkout_history.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_students.dart';
import 'package:mytutortime/screens/teacher/teacher_attendance_class.dart';
import 'package:mytutortime/screens/teacher/testing_new_page.dart';
import 'package:mytutortime/screens/teacher/testing_new_default_page.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  // Here we'll handle all the routing

  switch (settings.name) {
    case 'attendanceClassList':
      // return MaterialPageRoute(builder: (context) => TestingNewPage());
      return MaterialPageRoute(builder: (context) => TeacherAttendanceClassList());
    case 'createFeedSelectClassStudents':
      return MaterialPageRoute(builder: (context) => CreateFeedSelectStudents());
    case 'parentAttendanceMainPage':
      return MaterialPageRoute(builder: (context) => AttendancePage());
    case '/parentCheckinCheckoutHistoryPage':
      return MaterialPageRoute(builder: (context) => CheckinCheckoutHistoryPage());
    default:
      return MaterialPageRoute(builder: (context) => TestingNewDefaultPage());
  }
}
