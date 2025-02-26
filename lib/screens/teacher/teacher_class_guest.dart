import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendanceClass/teacherattendanceclass_bloc.dart';
import 'package:mytutortime/blocs/teacherGuest/teacherguest_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/class.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/className.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/custom_image_clipper.dart';
import 'package:mytutortime/screens/teacher/teacher_temperature.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class TeacherClassGuest extends StatefulWidget {
  // final Class? grade;
  // const TeacherAttendanceClassList({this.grade, Key? key}) : super(key: key);

  final int? classId;
  final ClassName? grade;

  const TeacherClassGuest({this.classId, this.grade, Key? key})
      : super(key: key);

  @override
  _TeacherClassGuestState createState() => _TeacherClassGuestState();
}

class _TeacherClassGuestState extends State<TeacherClassGuest> {
  TeacherRepository teacherRepository = TeacherRepository();

  searchStudents(bloc) async {}

  @override
  Widget build(BuildContext context) {
    // print('the class id for guest page is ');
    // print(widget.classId);

    // print('######## guest class, TeacherattendanceclassBloc id is: ');
    // print(identityHashCode( BlocProvider.of<TeacherattendanceclassBloc>(context)));

    final tacb = BlocProvider.of<TeacherattendanceclassBloc>(context);

    return MultiBlocProvider(
        providers: [
          // BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context)),
          BlocProvider.value(
              value: BlocProvider.of<TeacherattendanceclassBloc>(context)),
          BlocProvider(
            create: (context) =>
                TeacherguestBloc(teacherRepository: teacherRepository),
          ),
        ],
        child: BlocBuilder<TeacherguestBloc, TeacherguestState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Color(0XFFFFFFFF),
              appBar: AppBar(
                iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                backgroundColor: Color(0XFFFFFFFF),
                elevation: 0.5,
                centerTitle: true,
                leading: Icon(Icons.search),
                title: TextFormField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      contentPadding: EdgeInsets.only(bottom: 1.0),
                      isDense: true,
                      hintText: 'teacher_add_guest_page.search'.tr(),
                      hintStyle: CustomTextStyle.silentText(context)),
                  onChanged: (value) => {
                    // if(value.length > )
                    // print('typing..'),
                    BlocProvider.of<TeacherguestBloc>(context)
                      ..add(SearchStudent(widget.classId!, value))
                  },
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      // print('select clicked');
                      Navigator.pop(context);
                    },
                    child: Text('actions.cancel'.tr(),
                        style: CustomTextStyle.silentText(context)),
                  )
                ],
              ),
              body: BlocBuilder<TeacherguestBloc, TeacherguestState>(
                  builder: (context, state) {
                if (state is TeacherguestInitial) {
                  // return Text('this is initial state');
                }

                if (state is TeacherguestLoading) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.only(),
                      child: CircularProgressIndicator(
                        color: Color(0XFFEC1C24),
                      ),
                    ),
                  );
                }

                if (state is TeacherguestError) {
                  return Center(
                      child: Text(
                    state.error,
                    textAlign: TextAlign.center,
                  ));
                }

                if (state is TeacherguestLoaded) {
                  if (state.studentList.length > 0) {
                    return ListView.separated(
                      itemCount: state.studentList.length,
                      itemBuilder: (context, i) {
                        return InkWell(
                          onTap: () {
                            // print('clicked on the item');

                            // Navigator.push(context,
                            //       MaterialPageRoute(
                            //           builder: (context) => TeacherTemperature(childList: [state.studentList[i]],guestClass: widget.classId,grade: widget.grade,)));
                            // print(
                            //     'teacher class guest -----> to Teacher Temperature');
                            // print(identityHashCode(
                            //     BlocProvider.of<TeacherattendanceclassBloc>(
                            //         context)));
                            // print(BlocProvider.of<TeacherattendanceclassBloc>(context))
                            //  Navigator.of(context).push(
                            // MaterialPageRoute<TeacherClassGuest>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context), child: TeacherClassGuest(classId: routeData['grade']!.id, grade: routeData['grade'])))
                            // );
                            // var tacb = BlocProvider.of<TeacherattendanceclassBloc>(context);

                            Navigator.of(context).push(
                              MaterialPageRoute<TeacherTemperature>(
                                builder: (_) => BlocProvider.value(
                                  value: BlocProvider.of<
                                      TeacherattendanceclassBloc>(context),
                                  child: TeacherTemperature(
                                    childList: [state.studentList[i]],
                                    guestClass: widget.classId,
                                    grade: widget.grade,
                                    isGuest: true,
                                    attendanceType: "in",
                                  ),
                                ),
                              ),
                            );

                            //example:
                            // final myBloc = Provider.of<MyBloc>(context);
                            // Navigator.push(context, MaterialPageRoute(builder: (_) =>
                            //     Provider.value(
                            //       value: myBloc,
                            //       child: MyDynamicScreen(),
                            //     ),
                            // ));

                            // );
                            // Navigator.of(context).push(
                            //   MaterialPageRoute<TeacherClassGuest>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context), child: TeacherClassGuest(classId: routeData['grade']!.id, grade: widget.grade)))
                            //   );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                //  flex: 1,
                                children: [
                                  Container(
                                    // color: childrenSelectedList![i-1] == true
                                    //     ? Colors.blue
                                    //     : Colors.white,
                                    margin: EdgeInsets.all(
                                        1 * SizeConfig.widthMultiplier),
                                    width: 18 * SizeConfig.widthMultiplier,
                                    height: 8 * SizeConfig.heightMultiplier,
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
                                  )
                                ],
                              ),
                              Expanded(
                                flex: 2,
                                child: Container(
                                  margin: EdgeInsets.only(
                                      left: 5 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    '${state.studentList[i].firstName} ${state.studentList[i].lastName} ',
                                    style:
                                        CustomTextStyle.bodyTextLight(context),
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
                                        size: 1.8 * SizeConfig.textMultiplier,
                                        // color: color,
                                      ),
                                    ),
                                  )),
                            ],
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
                    );
                  } else {
                    return Center(child: Text('no students found'));
                  }
                }

                return Text('');
              }),
            );
          },
        ));
  }
}
