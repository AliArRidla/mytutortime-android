import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/activityFeedBlocs/createFeedAddGuest/createfeedaddguest_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/activityFeedBlocs/createFeedClassStudentList/createfeedclassstudentlist_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/common-layouts/profile_image_custom_shape.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_students.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:image_picker/image_picker.dart';

class CreateFeedAddGuest extends StatefulWidget {
  final List<dynamic>? studentDataList;
  final List<int>? selectedStudents;
  final int? classId;
  const CreateFeedAddGuest(
      {this.classId, this.studentDataList, this.selectedStudents, Key? key})
      : super(key: key);

  @override
  _CreateFeedAddGuestState createState() => _CreateFeedAddGuestState();
}

class _CreateFeedAddGuestState extends State<CreateFeedAddGuest> {
  List<dynamic> studentList = [];

  List<int>? selectedStudentList = [];
  List<dynamic>? studentDataList = [];

  @override
  Widget build(BuildContext context) {
    // print('teacher repository id is : @@@@@@ ');
    // print(identityHashCode(RepositoryProvider.of<TeacherRepository>(context)));

    studentDataList = widget.studentDataList;
    selectedStudentList = widget.selectedStudents;

    return MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: BlocProvider.of<CreatefeedclassstudentlistBloc>(context),
          ),
          BlocProvider(
            create: (context) => CreatefeedaddguestBloc(
                teacherRepository:
                    RepositoryProvider.of<TeacherRepository>(context)),
          ),
        ],
        child: BlocBuilder<CreatefeedaddguestBloc, CreatefeedaddguestState>(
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
                    if (value.length > 2)
                      {
                        BlocProvider.of<CreatefeedaddguestBloc>(context)
                          ..add(CreatefeedaddguestSearchStudents(
                              widget.classId!, value))
                      }
                  },
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      // print('select clicked');
                      // Navigator.pop(context);
                    },
                    child: Text('actions.cancel'.tr(),
                        style: CustomTextStyle.silentText(context)),
                  )
                ],
              ),
              body:
                  BlocListener<CreatefeedaddguestBloc, CreatefeedaddguestState>(
                listener: (context, state) {
                  // TODO: implement listener
                  if (state is CreatefeedaddguestListLoaded) {
                    studentList = state.studentList;
                  }
                },
                child: BlocBuilder<CreatefeedaddguestBloc,
                    CreatefeedaddguestState>(
                  builder: (context, state) {
                    if (state is CreatefeedaddguestListLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Color(0XFFEC1C24),
                        ),
                      );
                    }

                    if (state is CreatefeedaddguestListLoaded) {
                      if (state.studentList.length > 0) {
                        return ListView.separated(
                          itemCount: state.studentList.length,
                          itemBuilder: (context, i) {
                            return InkWell(
                              onTap: () {
                                // print('student is selected in the search list');
                                // print(state.studentList[i].toJson());

                                Child newGuest = Child(
                                    id: state.studentList[i].id,
                                    accNo: state.studentList[i].accNo,
                                    childNo: state.studentList[i].childNo,
                                    firstName: state.studentList[i].firstName,
                                    lastName: state.studentList[i].lastName,
                                    roleId: state.studentList[i].roleId,
                                    gender: state.studentList[i].gender,
                                    status: state.studentList[i].status,
                                    schoolId: state.studentList[i].schoolId,
                                    guest: 3);

                                final List<dynamic>? newStudentDataList =
                                    this.studentDataList;
                                final List<int>? newSelectedStudents =
                                    this.selectedStudentList;

                                // newStudentDataList!.add(state.studentList[i]);
                                newStudentDataList!.add(newGuest);
                                newSelectedStudents!
                                    .add(state.studentList[i].id);

                                BlocProvider.of<CreatefeedclassstudentlistBloc>(
                                        context)
                                    .add(CreatefeedclassstudentlistSelect(
                                        newStudentDataList,
                                        newSelectedStudents));

                                Navigator.of(context).pop();
                                // print('clicked on the item');

                                // print('teacher class guest -----> to Teacher Temperature');
                                // print(identityHashCode( BlocProvider.of<TeacherattendanceclassBloc>(context)));
                                // print(BlocProvider.of<TeacherattendanceclassBloc>(context))
                                //  Navigator.of(context).push(
                                // MaterialPageRoute<TeacherClassGuest>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context), child: TeacherClassGuest(classId: routeData['grade']!.id, grade: routeData['grade'])))
                                // );
                                // var tacb = BlocProvider.of<TeacherattendanceclassBloc>(context);

                                // Navigator.of(context).push(MaterialPageRoute<TeacherTemperature>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context), child: TeacherTemperature(childList: [state.studentList[i]],guestClass: widget.classId,grade: widget.grade, isGuest: true,attendanceType: "in",))));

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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                        style: CustomTextStyle.bodyTextLight(
                                            context),
                                      ),
                                    ),
                                  ),
                                  // Expanded(
                                  //     flex: 2,
                                  //     child: Align(
                                  //       alignment: Alignment.centerRight,
                                  //       child: Container(
                                  //         margin: EdgeInsets.all(
                                  //             5 * SizeConfig.widthMultiplier),
                                  //         child: Icon(
                                  //           Icons.circle,
                                  //           size: 1.8 * SizeConfig.textMultiplier,
                                  //           // color: color,
                                  //         ),
                                  //       ),
                                  //     )
                                  //   ),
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
                                          width: 1.0,
                                          color: Color(0XFFE8E8E8)))),
                            );
                          },
                        );
                      } else {
                        return Center(child: Text('no students found'));
                      }
                    }
                    return Container(
                      // child: Text('search for guest')
                      child: InkWell(
                        onTap: () =>
                            FocusManager.instance.primaryFocus?.unfocus(),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ));
  }
}
