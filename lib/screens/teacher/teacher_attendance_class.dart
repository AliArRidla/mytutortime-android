import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendanceClass/teacherattendanceclass_bloc.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/screens/teacher/teacher_temperature.dart';

import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/class.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacher_attendance.dart';
import 'package:mytutortime/screens/teacher/teacher_class_guest.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/screens/widgets/snackbar_success.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../custom_var.dart';

class TeacherAttendanceClassList extends StatefulWidget {
  // final Class? grade;

  // const TeacherAttendanceClassList({this.grade, Key? key}) : super(key: key);
  const TeacherAttendanceClassList({Key? key}) : super(key: key);

  @override
  _TeacherAttendanceClassListState createState() =>
      _TeacherAttendanceClassListState();
}

class _TeacherAttendanceClassListState
    extends State<TeacherAttendanceClassList> {
  TeacherRepository _teacherRepository = TeacherRepository();
  List<bool>? childrenSelectedList = [];

  @override
  Widget build(BuildContext context) {
    final routeData =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    bool reachedFirstguest = false;
    int guestCount = 0;
    List<int> selectedStudents = [];
    List<dynamic> studentDataList = [];
    String firstSelection = '';
    bool selectionMode = false;

    void onLongpressSelection(theBloc, studentListData, studentId, stat) async {
      // print('calling long press function');

      theBloc
        ..add(SelectStudentsFromList(
            studentListData, selectedStudents, studentId, stat));
    }

    void removeFromSelection(theBloc, studentListData, studentId, stat) async {
      theBloc
        ..add(SelectStudentsFromList(
            studentListData, selectedStudents, studentId, stat));
    }

    void openGuestPage() async {}

    print(selectedStudents);
    return BlocProvider(
      create: (context) =>
          TeacherattendanceclassBloc(teacherRepository: _teacherRepository),
      child:
          BlocBuilder<TeacherattendanceclassBloc, TeacherattendanceclassState>(
              builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0XFFFFFFFF),
          appBar: AppBar(
            iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
            backgroundColor: Color(0XFFFFFFFF),
            elevation: 0.5,
            centerTitle: true,
            title: Text(
              // widget.grade!.className!,
              (routeData['grade'] != null ? routeData['grade'].className : ''),
              // 'testing',
              // 'Teacher attendance page',
              style: TextStyle(
                  color: Color(0XFF303030),
                  fontSize: 2.0 * SizeConfig.textMultiplier,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: Icon(TutorTimeIcons.icons_scan),
                onPressed: () async {
                  final url_ori =
                      "https://mtt.wecreatelabs.com.hk/attendance/qr/$classSchool";
                  // // print(url_ori);
                  Uri url = Uri.parse(url_ori);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(
                      url,
                      mode: LaunchMode.inAppWebView,
                    );
                  }
                },
              )
            ],
          ),
          floatingActionButton: selectionMode
              ? SizedBox(
                  height: 6 * SizeConfig.heightMultiplier,
                  width: 70 * SizeConfig.widthMultiplier,
                  child: ButtonCheck(
                      studentDataList: studentDataList,
                      selectedStudents: selectedStudents,
                      firstSelection: firstSelection,
                      routeData: routeData),
                )
              : null,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButtonAnimator: null,
          body: BlocListener<TeacherattendanceclassBloc,
              TeacherattendanceclassState>(
            listener: (context, state) {
              if (state is StudentsCheckedInSuccessfull) {
                String msg = '';
                // print(
                // 'StudentsCheckedInSuccessfully is triggered on the teacher attendance page');
                if (state.totalStudentCheckedIn == 1) {
                  msg = '${state.totalStudentCheckedIn} ' +
                      'teacher_attendance_page.student_checked_in'.tr();
                } else {
                  msg = '${state.totalStudentCheckedIn} ' +
                      'teacher_attendance_page.students_checked_in'.tr();
                }
                BlocProvider.of<TeacherattendanceclassBloc>(context)
                  ..add(Initial(routeData['grade'].gradeId!));
                // print("// print from class 2" + routeData.toString());
                CustomSnackbarError.showErrorSnackbar(context, msg);
              }

              if (state is StudentsCheckedOutSuccessfull) {
                // print('StudentsCheckedOutSuccessfull triggered on page');
                // String msg = state.message;
                BlocProvider.of<TeacherattendanceclassBloc>(context)
                  ..add(Initial(routeData['grade'].gradeId!));
                // print("// print from class 3" + routeData.toString());
                CustomSnackbarError.showErrorSnackbar(context, state.message);
              }

              if (state is DataLoaded) {
                selectedStudents = state.studentsSelectedList;
                studentDataList = state.studentList;

                // print('selection list is updated %%%%% %%%%% %%%%%');
                // print(selectedStudents.length);
                // print("state" + state.firstSelection);
                if (selectedStudents.length == 1) {
                  // int stdId = selectedStudents.first;
                  firstSelection = state.firstSelection;
                  //     state.studentList[].status;
                  // print(' the first selection status is :');
                  // print(firstSelection);
                }
                if (selectedStudents.length > 0) {
                  // print('more than 0');
                  selectionMode = true;
                } else {
                  selectionMode = false;
                  firstSelection = '';
                }
              }
            },
            child: BlocBuilder<TeacherattendanceclassBloc,
                TeacherattendanceclassState>(
              builder: (context, state) {
                if (state is TeacherattendanceclassInitial) {
                  // BlocProvider.of<TeacherattendanceclassBloc>(context)
                  //   ..add(Initial(widget.grade!.id!));
                  // print("// print from class 4" + routeData.toString());
                  // print("// print from class 4" +
                  // routeData['grade'].gradeId.toString());
                  BlocProvider.of<TeacherattendanceclassBloc>(context)
                    ..add(Initial((routeData['grade'] != null
                        ? routeData['grade'].gradeId!
                        : 1)));
                }

                // if (state is StudentsCheckedInSuccessfull) {
                //   String msg = '';
                //   // print(
                //       'StudentsCheckedInSuccessfully is triggered on the teacher attendance page');
                //   if (state.totalStudentCheckedIn == 1) {
                //     msg = '${state.totalStudentCheckedIn} ' +
                //         'teacher_attendance_page.student_checked_in'.tr();
                //   } else {
                //     msg = '${state.totalStudentCheckedIn} ' +
                //         'teacher_attendance_page.students_checked_in'.tr();
                //   }
                //   BlocProvider.of<TeacherattendanceclassBloc>(context)
                //     ..add(Initial(routeData['grade'].gradeId!));
                //   CustomSnackbarError.showErrorSnackbar(context, msg);
                // }

                // if(state is StudentsCheckedOutSuccessfull){
                //   // print('StudentsCheckedOutSuccessfull triggered on page');
                //   // String msg = state.message;
                //    BlocProvider.of<TeacherattendanceclassBloc>(context)
                //     ..add(Initial(routeData['grade'].gradeId!));
                //     CustomSnackbarError.showErrorSnackbar(context,'testingggg');
                // }

                if (state is TeacherattendanceclassLoading) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.only(),
                      child: CircularProgressIndicator(
                        color: Color(0XFFEC1C24),
                      ),
                    ),
                  );
                }

                if (state is DataLoaded) {
                  // print('list of the selected studeents');
                  // childrenSelectedList = state.studentsSelectedList;
                  int totalItemCount = state.studentList.length + 1;
                  guestCount = 0;
                  return RefreshIndicator(
                    onRefresh: () async {
                      return null;
                    },
                    child: Container(
                      child: ListView.separated(
                        itemCount: totalItemCount,
                        itemBuilder: (context, i) {
                          // Color color =
                          //     Color(0XFFEC1C24); //red (when no one is checked in)
                          // if (state.studentList[i - 1].status == "in") {
                          //   color = Color(
                          //       0xFF94DB79); //greem (all students are checked in)
                          // }

                          if (i == 0) {
                            return ListTile(
                              // leading: Icon(TutorTimeIcons.icons_plus),
                              leading: Icon(
                                Icons.add,
                                color: Color(0xFF0071BB),
                              ),
                              title: Text(
                                'teacher_attendance_page.add_guest'.tr(),
                                style: CustomTextStyle.listActionTest(context),
                              ),
                              onTap: () async {
                                //  Navigator.of(context).push(
                                //     MaterialPageRoute<TeacherPincode>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeachercheckinBloc>(context), child: TeacherPincode(temperatureList: temperatureList,studentList: studentList,guestClassId: widget.guestClass,grade: widget.grade)))
                                //   );
                                // openGuestPage();
                                // print(
                                // 'before pushing the teacher class guest %%%%%%%');
                                // print(identityHashCode(
                                // BlocProvider.of<TeacherattendanceclassBloc>(
                                //     context)));

                                // print(routeData['grade']!.id);
                                Navigator.of(context).push(
                                    MaterialPageRoute<TeacherClassGuest>(
                                        builder: (_) => BlocProvider.value(
                                            value: BlocProvider.of<
                                                    TeacherattendanceclassBloc>(
                                                context),
                                            child: TeacherClassGuest(
                                                classId: routeData['grade']!.id,
                                                grade: routeData['grade']))));
                              },
                            );
                          }
                          i -= 1;

                          if (state.studentList[i].guest == 1) {
                            guestCount++;
                          }

                          return InkWell(
                            onTap: selectedStudents
                                    .contains(state.studentList[i].id)
                                ? () {
                                    removeFromSelection(
                                        BlocProvider.of<
                                                TeacherattendanceclassBloc>(
                                            context),
                                        state.studentList,
                                        state.studentList[i].id,
                                        state.studentList[i].status);
                                  }
                                : () {
                                    if (firstSelection == "none" ||
                                        firstSelection == "" ||
                                        firstSelection ==
                                            state.studentList[i].status) {
                                      onLongpressSelection(
                                        BlocProvider.of<
                                                TeacherattendanceclassBloc>(
                                            context),
                                        state.studentList,
                                        state.studentList[i].id,
                                        state.studentList[i].status,
                                      );
                                    } else {
                                      return null;
                                    }
                                  },
                            child: Container(
                              // color: Colors.amber,
                              color: selectedStudents
                                      .contains(state.studentList[i].id)
                                  ? Color(0xFFF6F6F6)
                                  : Colors.white,
                              child: Column(children: [
                                state.studentList[i].guest == 1 &&
                                        guestCount == 1
                                    ? Container(
                                        padding: EdgeInsets.only(
                                          top:
                                              0.2 * SizeConfig.heightMultiplier,
                                          bottom:
                                              0.2 * SizeConfig.heightMultiplier,
                                        ),
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height: 2 * SizeConfig.heightMultiplier,
                                        color: Color(0XFF0071BB),
                                        child: Text(
                                          'teacher_attendance_page.guests'.tr(),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'MuliRegular',
                                            color: Color(0xFFFFFFFF),
                                            fontSize:
                                                1.4 * SizeConfig.textMultiplier,
                                            letterSpacing: 0.0 *
                                                SizeConfig.widthMultiplier,
                                          ),
                                        ),
                                      )
                                    : SizedBox(
                                        height: 0.01,
                                      ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      //  flex: 1,
                                      children: [
                                        Stack(children: [
                                          selectedStudents.contains(
                                                  state.studentList[i].id)
                                              ? Positioned(
                                                  top: 0,
                                                  left: 2 *
                                                      SizeConfig
                                                          .widthMultiplier,
                                                  width: 18 *
                                                      SizeConfig
                                                          .widthMultiplier,
                                                  height: 9 *
                                                      SizeConfig
                                                          .heightMultiplier,
                                                  child: ClipPath(
                                                    clipper:
                                                        CustomImageClipper(),
                                                    // child: Image.network(
                                                    //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                    // ),
                                                    child: Container(
                                                        width: MediaQuery.of(
                                                                context)
                                                            .size
                                                            .width,
                                                        height: MediaQuery.of(
                                                                context)
                                                            .size
                                                            .height,
                                                        // decoration: BoxDecoration(
                                                        //   border: Border.all(
                                                        //       color: Colors.blue),
                                                        // ),
                                                        color: state
                                                                    .studentList[
                                                                        i]
                                                                    .status ==
                                                                "in"
                                                            ? Color(0XFF94DB79)
                                                            : Color(
                                                                0XFFEC1C24)),
                                                  ),
                                                )
                                              : SizedBox(height: 0.01),
                                          Container(
                                            // color: Colors.red,
                                            // color: childrenSelectedList![i-1] == true
                                            //     ? Colors.blue
                                            //     : Colors.white,
                                            // decoration: BoxDecoration(
                                            //   border: Border.all(color: Colors.red),
                                            // ),
                                            margin: EdgeInsets.all(
                                                1 * SizeConfig.widthMultiplier),
                                            width:
                                                18 * SizeConfig.widthMultiplier,
                                            height:
                                                8 * SizeConfig.heightMultiplier,
                                            child: ClipPath(
                                              clipper: CustomImageClipper(),
                                              // child: Image.network(
                                              //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                              // ),
                                              child: Image.asset(
                                                "assets/images/boy-avatar.png",
                                                fit: BoxFit.contain,
                                                alignment: Alignment.center,
                                              ),
                                            ),
                                          ),
                                          selectedStudents.contains(
                                                  state.studentList[i].id)
                                              ? Positioned(
                                                  top: 0,
                                                  left: 2 *
                                                      SizeConfig
                                                          .widthMultiplier,
                                                  width: 18 *
                                                      SizeConfig
                                                          .widthMultiplier,
                                                  height: 9 *
                                                      SizeConfig
                                                          .heightMultiplier,
                                                  child: ClipPath(
                                                    clipper:
                                                        CustomImageClipper(),
                                                    // child: Image.network(
                                                    //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                    // ),
                                                    child: Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        child: Center(
                                                            child: Icon(
                                                                Icons.check,
                                                                color: Colors
                                                                    .white)),
                                                        color: Color.fromRGBO(
                                                            0, 0, 0, 0.5)),
                                                  ),
                                                )
                                              : SizedBox(height: 0.01),
                                        ])
                                      ],
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            left:
                                                5 * SizeConfig.widthMultiplier),
                                        child: Text(
                                          '${state.studentList[i].firstName} ${state.studentList[i].lastName}',
                                          style: CustomTextStyle.bodyTextLight(
                                              context),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                        flex: 2,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Container(
                                            margin: EdgeInsets.all(
                                                5 * SizeConfig.widthMultiplier),
                                            child: Icon(
                                              Icons.circle,
                                              size: 1.8 *
                                                  SizeConfig.textMultiplier,
                                              color:
                                                  state.studentList[i].status ==
                                                          "in"
                                                      ? Color(0xFF94DB79)
                                                      : Color(0XFFEC1C24),
                                            ),
                                          ),
                                        )),
                                  ],
                                ),
                              ]),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                border: Border(
                                    top: BorderSide(
                                        width: 1.0, color: Color(0XFFE8E8E8)))),
                          );
                        },
                      ),
                    ),
                  );
                }

                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(),
                    child: CircularProgressIndicator(
                      color: Color(0XFFEC1C24),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}

class ButtonCheck extends StatefulWidget {
  const ButtonCheck({
    Key? key,
    required this.studentDataList,
    required this.selectedStudents,
    required this.firstSelection,
    required this.routeData,
  }) : super(key: key);

  final List studentDataList;
  final List<int> selectedStudents;
  final String firstSelection;
  final Map<String, dynamic> routeData;

  @override
  _ButtonCheckState createState() => _ButtonCheckState();
}

class _ButtonCheckState extends State<ButtonCheck> {
  bool _isProcessing = false;

  // Function to handle button click
  bool clicked = false;
  void _handleButtonClick() async {
    // If the button is already processing, prevent multiple clicks
    if (_isProcessing) return;

    // Disable the button
    setState(() {
      _isProcessing = true;
    });

    List<Child> finalSelectedStudentList = [];
    widget.studentDataList.forEach((student) {
      if (widget.selectedStudents.contains(student.id)) {
        finalSelectedStudentList.add(student);
      }
    });

    // var clicked = false;
    try {
      if (widget.firstSelection == "out") {
        // Await navigation to complete before re-enabling the button
        await Navigator.of(context).push(
          MaterialPageRoute<TeacherTemperature>(
            builder: (_) => BlocProvider.value(
              value: BlocProvider.of<TeacherattendanceclassBloc>(context),
              child: TeacherTemperature(
                childList: finalSelectedStudentList,
                guestClass: widget.routeData['grade'].gradeId,
                grade: widget.routeData['grade'],
                isGuest: false,
                attendanceType: "in",
              ),
            ),
          ),
        );
      } else {
        // Handle 'checkout' selection
        if (!clicked) {
          // Only allow the event if it hasn't been clicked
          print("diklik checkout");
          clicked = true; // Mark as clicked

          // Trigger Bloc event and await its processing (or ensure it's done)
          BlocProvider.of<TeacherattendanceclassBloc>(context).add(
            CheckoutStudents(
                widget.selectedStudents, widget.routeData['grade'].gradeId),
          );
        } else {
          print("diklik checkout bukan satu");
        }
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      // Re-enable the button when processing is done
      setState(() {
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(
          _isProcessing
              ? Colors.grey
              : Color(0XFF0071BB), // Disable the button with a different color
        ),
      ),
      onPressed: _isProcessing
          ? null
          : _handleButtonClick, // Disable the button when processing
      child: widget.firstSelection == "in"
          ? Text('actions.check_out'.tr())
          : Text('actions.check_in'.tr()),
    );
  }
}

class CustomShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width / 2, height, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

class MyRectangle extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    // paint.color = Colors.red;
    paint.color = Colors.transparent;
    path.lineTo(size.width * 0.4, size.height);
    path.cubicTo(size.width * 0.29, size.height, size.width * 0.16,
        size.height * 0.98, size.width * 0.09, size.height * 0.97);
    path.cubicTo(size.width * 0.06, size.height * 0.97, size.width * 0.06,
        size.height * 0.96, size.width * 0.05, size.height * 0.96);
    path.cubicTo(size.width * 0.04, size.height * 0.95, size.width * 0.04,
        size.height * 0.94, size.width * 0.03, size.height * 0.91);
    path.cubicTo(size.width * 0.01, size.height * 0.77, 0, size.height * 0.61,
        0, size.height * 0.44);
    path.cubicTo(size.width * 0.01, size.height * 0.32, size.width * 0.02,
        size.height / 5, size.width * 0.03, size.height * 0.11);
    path.cubicTo(size.width * 0.04, size.height * 0.07, size.width * 0.04,
        size.height * 0.06, size.width * 0.05, size.height * 0.05);
    path.cubicTo(size.width * 0.06, size.height * 0.04, size.width * 0.07,
        size.height * 0.04, size.width * 0.11, size.height * 0.03);
    path.cubicTo(size.width * 0.34, -0.01, size.width * 0.66, -0.01,
        size.width * 0.89, size.height * 0.03);
    path.cubicTo(size.width * 0.94, size.height * 0.04, size.width * 0.95,
        size.height * 0.04, size.width * 0.96, size.height * 0.05);
    path.cubicTo(size.width * 0.96, size.height * 0.06, size.width * 0.97,
        size.height * 0.07, size.width * 0.97, size.height * 0.1);
    path.cubicTo(size.width, size.height * 0.32, size.width, size.height * 0.63,
        size.width * 0.98, size.height * 0.86);
    path.cubicTo(size.width * 0.97, size.height * 0.94, size.width * 0.96,
        size.height * 0.95, size.width * 0.95, size.height * 0.96);
    path.cubicTo(size.width * 0.92, size.height * 0.97, size.width * 0.77,
        size.height, size.width * 0.65, size.height);
    path.cubicTo(size.width * 0.59, size.height, size.width * 0.46, size.height,
        size.width * 0.4, size.height);
    path.cubicTo(size.width * 0.4, size.height, size.width * 0.4, size.height,
        size.width * 0.4, size.height);

    // path.moveTo(size.width * 0.01,size.height * 0.20);

    //  path.cubicTo(size.width * 0.01,size.height * 0.20,size.width * 0.5, size.height * 0.10 , size.width, size.height * 0.20);

    //  path.cubicTo(size.width,size.height * 0.20,size.width * 1.1, size.height * 0.5 , size.width, size.height);

    //  path.cubicTo(size.width,size.height,size.width * 0.5, size.height * 1.1 , size.width * 0.01, size.height);

    //  path.cubicTo(size.width * 0.01, size.height, 0.0, size.height * 0.5, size.width * 0.01, size.height * 0.20);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class CustomProfileShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    paint.color = Colors.transparent;

    path.moveTo(size.width * 0.10, size.height * 0.20);

    path.cubicTo(size.width * 0.10, size.height * 0.20, size.width * 0.5,
        size.height * 0.10, size.width, size.height * 0.20);

    path.cubicTo(size.width, size.height * 0.20, size.width * 1.1,
        size.height * 0.5, size.width, size.height);

    path.cubicTo(size.width, size.height, size.width * 0.5, size.height * 1.1,
        size.width * 0.10, size.height);

    path.cubicTo(size.width * 0.10, size.height, 0.0, size.height * 0.5,
        size.width * 0.10, size.height * 0.20);

    canvas.drawPath(path, paint);
    // canvas.clipPath(path);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5,
        size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9,
        size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5,
        size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01,
        size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}
