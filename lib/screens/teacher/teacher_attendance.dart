import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendance/teacherattendance_bloc.dart';
import 'package:mytutortime/blocs/teacherHome/teacherhome_bloc.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/attendance_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacher_attendance_class.dart';
import 'package:mytutortime/screens/teacher/teacher_drawer_menu.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import '../../custom_text_styles.dart';

class TeacherAttendance extends StatefulWidget {
  const TeacherAttendance({Key? key}) : super(key: key);

  @override
  _TeacherAttendanceState createState() => _TeacherAttendanceState();
}

class _TeacherAttendanceState extends State<TeacherAttendance> {
  // AttendanceRepository _attendanceRepository = AttendanceRepository();

  TeacherRepository _teacherRepository = TeacherRepository();
  List<dynamic> classList = [];
  Future<void> _pullToRefresh() async {
    // print('pull to refresh is triggered');
  }

  @override
  Widget build(BuildContext context) {
    String nameClass;
    return BlocBuilder<PreferencesBloc, PreferencesState>(
      builder: (context, state) {
        return Scaffold(
            // key: widget.scaffoldKey,
            // endDrawer: DrawerMenu(),
            backgroundColor: Color(0XFFFFFFFF),
            appBar: AppBar(
              iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
              backgroundColor: Color(0XFFFFFFFF),
              elevation: 0.5,
              centerTitle: true,
              title: Text(
                'teacher_attendance_page.title'.tr(),
                // 'Teacher attendance page',
                style: TextStyle(
                    color: Color(0XFF303030),
                    fontSize: 2.0 * SizeConfig.textMultiplier,
                    fontWeight: FontWeight.bold),
              ),
            ),
            body: MultiBlocProvider(
              providers: [
                BlocProvider(
                  // create: (context) => TeacherAttendance()
                  create: (context) => TeacherattendanceBloc(
                      teacherRepository: _teacherRepository),
                ),
                BlocProvider.value(
                  value: BlocProvider.of<TeacherattendanceBloc>(context),
                ),
              ],
              child: BlocBuilder<TeacherattendanceBloc, TeacherattendanceState>(
                builder: (context, state) {
                  if (state is TeacherattendanceInitial) {
                    // BlocProvider.of<TeacherhomeBloc>(context)..add(RefreshClassList());
                    BlocProvider.of<TeacherattendanceBloc>(context)
                      ..add(RefreshClassList());
                  }

                  if (state is ClassesLoading) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.only(),
                        child: CircularProgressIndicator(
                          color: Color(0XFFEC1C24),
                        ),
                      ),
                    );
                  }

                  if (state is ClassesLoadingError) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            padding: EdgeInsets.only(
                                top: 1.0 * SizeConfig.heightMultiplier),
                            child: Icon(
                              TutorTimeIcons.noun_exclamation_mark_793050,
                              color: Color(0XFFFFCA34),
                            )),
                        Container(
                          padding: EdgeInsets.only(
                              left: 2.0 * SizeConfig.widthMultiplier),
                          child: Text(
                            state.error,
                            style: CustomTextStyle.instructionText(context),
                            textAlign: TextAlign.center,
                          ),
                        )
                      ],
                    );
                  }

                  if (state is ClassesLoaded) {
                    this.classList = state.classList;
                    double classListSectionHeight =
                        40.0 * SizeConfig.heightMultiplier;
                    if (state.classList.length < 5) {
                      classListSectionHeight =
                          20.0 * SizeConfig.heightMultiplier;
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        BlocProvider.of<TeacherattendanceBloc>(context)
                          ..add(RefreshClassList());
                      },
                      child: Container(
                        // height: 40.0 * SizeConfig.heightMultiplier,
                        // height: 40.0 * SizeConfig.heightMultiplier,
                        margin: EdgeInsets.only(
                            top: 0 * SizeConfig.heightMultiplier),
                        child: ListView.separated(
                            shrinkWrap: false,
                            padding: EdgeInsets.only(top: 0.0),
                            physics: const BouncingScrollPhysics(
                                parent: AlwaysScrollableScrollPhysics()),
                            // itemCount: 15,
                            itemCount: classList.length,
                            separatorBuilder:
                                (BuildContext context, int index) {
                              return Container(
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                    border: Border(
                                        top: BorderSide(
                                            width: 1.0,
                                            color: Color(0XFFE8E8E8)))),
                              );
                            },
                            itemBuilder: (context, i) {
                              if (classList[i].className != null) {
                                nameClass = classList[i].className.className;
                                // print(nameClass);
                              } else {
                                nameClass = "need to be translated";
                              }
                              Color color = Color(
                                  0XFFEC1C24); //red (when no one is checked in)
                              if (classList[i].totalCheckedinStudents > 0 &&
                                  classList[i].totalCheckedinStudents ==
                                      classList[i].totalStudents) {
                                color = Color(
                                    0xFF94DB79); //greem (all students are checked in)
                              }
                              if (classList[i].totalCheckedinStudents > 0 &&
                                  classList[i].totalCheckedinStudents <
                                      classList[i].totalStudents) {
                                color = Color(
                                    0xFFFFCA34); //yellow (only some students are checked-in)
                              }
                              return ListTile(
                                title: Text(
                                  // (state.classList[i].className.className != null
                                  //     ? state.classList[i].className.className
                                  //     : 'need add class for this lang'),
                                  nameClass,
                                  style: CustomTextStyle.bodyTextLight(context),
                                ),
                                trailing: Icon(
                                  Icons.circle,
                                  size: 1.8 * SizeConfig.textMultiplier,
                                  color: color,
                                ),
                                onTap: () {
                                  // print(classList[i].className.className);
                                  Navigator.pushNamed(
                                      context, 'teacherAttendanceClassList', 
                                      arguments: {
                                        'grade':
                                            classList[i].className
                                      });
                                },
                              );
                            }),
                        // ),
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
            ));
      },
    );
  }
}
