import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendance/teacherattendance_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendanceClass/teacherattendanceclass_bloc.dart';
import 'package:mytutortime/blocs/teacherCheckin/teachercheckin_bloc.dart';
import 'package:mytutortime/custom_button_styles.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/models/child.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/className.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/custom_image_clipper.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class TeacherPincode extends StatefulWidget {
  // final TeachercheckinBloc? teachercheckinBloc;
  final List<dynamic>? studentList;
  final List<dynamic>? temperatureList;
  final int? guestClassId;
  final ClassName? grade;
  final bool? isGuest;
  final String? type;
  // const TeacherPincode({Key? key, this.teachercheckinBloc}) : super(key: key);
  const TeacherPincode(
      {Key? key,
      this.studentList,
      this.temperatureList,
      this.guestClassId,
      this.grade,
      this.isGuest,
      this.type})
      : super(key: key);

  @override
  _TeacherPincodeState createState() => _TeacherPincodeState();
}

class _TeacherPincodeState extends State<TeacherPincode> {
  List<int> pincode = [];

  int totalDigits = 0;

  @override
  Widget build(BuildContext context) {
    // print('final student list');
    // // print(widget.studentList.toString());

    widget.studentList!.forEach((element) {
      // print(element.toJson());
    });

    // print('----------grade details');
    // // print(widget.grade!.toJson());
    // // print(widget.grade!.id);


    // print('--------- final temperature list');
    // // print(widget.temperatureList);

    // print('-------guestclassID');
    // // print(widget.guestClassId);

    // print('the total digits are');
    // // print(totalDigits);
    // // print(pincode);
    return Scaffold(
      backgroundColor: Color(0XFFFFFFFF),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
        backgroundColor: Color(0XFFFFFFFF),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'enter_pin_page.enter_pin'.tr(),
          // 'Teacher attendance page',
          style: TextStyle(
              color: Color(0XFF303030),
              fontSize: 2.0 * SizeConfig.textMultiplier,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<TeachercheckinBloc, TeachercheckinState>(
            listener: (context, state) {
              // TODO: implement listener
              // print('// printing from the bloc listener');
              // // print(state);

              if (state is PincodeEntered) {
                // print('pincode is updated');
                // // print(state.pincode);
                totalDigits = state.pincode.length;
                // print('the total digits entered is :');
                // // print(totalDigits);
              }

              if (state is PincodeValidationError) {
                totalDigits = 0;
                pincode = [];
                CustomSnackbarError.showErrorSnackbar(context, state.error);
              }

              if (state is PincodeValidationSuccessful) {
                BlocProvider.of<TeachercheckinBloc>(context).add(
                    PostAttendanceRecord(widget.studentList!,
                        widget.temperatureList!, widget.guestClassId!, widget.isGuest!));
              }

              if (state is PincodePageError) {
                CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
              }

              if (state is PostAttendanceRecordSuccessful) {
                // int count = 0;
                // Navigator.of(context).popUntil((_) => count++ >= 2);
                // Navigator.of(context).pop();
                // Navigator.of(context).pop();
                // Navigator.of(context).pop();
                // Navigator.of(context).pop('testing');
                // Navigator.of(context).popUntil((route) => route.isFirst);

                
                // Navigator.of(context).popUntil((route) => route.isFirst); //<---

                // Navigator.pushNamed(context, 'teacherAttendanceClassList', arguments: {'grade': state.classList[i]});
                // Navigator.pushNamed(context, 'teacherAttendanceClassList',arguments: {'grade': widget.grade}); //<--

                Navigator.popUntil(context, ModalRoute.withName("teacherAttendanceClassList"));
                BlocProvider.of<TeacherattendanceclassBloc>(context).add(StudentsCheckedInCompleted(widget.studentList!.length));
                 // print(identityHashCode(BlocProvider.of<TeacherattendanceclassBloc>(context)));
                // Navigator.pushNamed(context, 'teacherAttendanceClassList',
                //     arguments: {'grade': widget.grade!});
                // Navigator.of(context).pushNamedAndRemoveUntil('teacherAttendanceClassList', (Route<dynamic> route) => false,arguments: {'grade': widget.grade!});

                
              }
            },
          ),
          BlocListener<TeacherattendanceclassBloc, TeacherattendanceclassState>(
            listener: (context, state) {
              // TODO: implement listener

              // print('teacher attendance class bloc state is: (()()()()()((_()(');
              // // print(state);
            },
          ),
        ],
        child: BlocBuilder<TeachercheckinBloc, TeachercheckinState>(
          builder: (context, state) {
            if (state is PincodeValidating) {
              return customLoadingScreen();
            }

            return Column(
              children: 
                [Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                            top: 5 * SizeConfig.heightMultiplier,
                            bottom: 3 * SizeConfig.heightMultiplier),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 0
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 0 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 1
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 1 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 2
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 2 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 3
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 3 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 4
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 4 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                            Container(
                              padding:
                                  EdgeInsets.all(1.2 * SizeConfig.heightMultiplier),
                              child: Icon(
                                totalDigits > 5
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: totalDigits > 5 ? Color(0XFFFEC1C24) : null,
                                size: 4 * SizeConfig.widthMultiplier,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // IconButton(onPressed: onPressed, icon: icon)
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 1;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '1',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 2;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '2',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 3;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '3',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // IconButton(onPressed: onPressed, icon: icon)
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 4;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '4',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 5;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '5',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 6;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '6',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // IconButton(onPressed: onPressed, icon: icon)
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 7;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '7',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 8;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '8',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 9;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '9',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFFFFFFF))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: null,
                                    child: Text(
                                      '',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Color(0XFFC1C1C1))
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      var val = 0;
                                      if (pincode.length < 6) {
                                        pincode.add(val);
                                      }
                                      // print('the array of passcode is :');
                                      // // print(pincode);
                                      BlocProvider.of<TeachercheckinBloc>(context)
                                          .add(EnterPinCode(pincode));
                                    },
                                    child: Text(
                                      '0',
                                      style: CustomTextStyle.pincodeNumbers(context),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.all(
                                      4.5 * SizeConfig.widthMultiplier),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        elevation: 0,
                                        shape: CircleBorder(),
                                        // side: Border.all(),
                                        padding: EdgeInsets.all(20),
                                        foregroundColor: Colors.red,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                            width: 0.5, color: Colors.transparent)
                                        // <-- Button color
                                        // onPrimary: Color.fromARGB(236, 28, 36, 1), // <-- Splash color
                                        // onPrimary: Colors.red, // <-- Splash color
                                        ),
                                    onPressed: () {
                                      if (pincode.length >= 0) {
                                        pincode.removeLast();
                                        BlocProvider.of<TeachercheckinBloc>(context)
                                            .add(EnterPinCode(pincode));
                                      }
                                    },
                                    child: Icon(
                                      Icons.backspace_outlined,
                                      color: Color(0XFFC1C1C1),
                                    ),
                                    // child: Text('<',style: CustomTextStyle.pincodeNumbers(context),),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
