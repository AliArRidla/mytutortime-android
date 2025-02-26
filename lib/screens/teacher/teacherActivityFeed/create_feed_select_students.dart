import 'dart:io';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/activityFeedBlocs/createFeedClassStudentList/createfeedclassstudentlist_bloc.dart';
import 'package:mytutortime/custom_button_styles.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/common-layouts/profile_image_custom_shape.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_add_guest.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_description.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:image_picker/image_picker.dart';

class CreateFeedSelectStudents extends StatefulWidget {
  final Class? grade;
  final List<String>? selectedImages;
  final List<String>? selectedImagePaths;
  const CreateFeedSelectStudents(
      {this.grade, this.selectedImages, this.selectedImagePaths, Key? key})
      : super(key: key);

  @override
  _CreateFeedSelectStudentsState createState() =>
      _CreateFeedSelectStudentsState();
}

class _CreateFeedSelectStudentsState extends State<CreateFeedSelectStudents> {
  // List<bool>? childrenSelectedList = [];

  List<int> selectedStudents = [];
  List<dynamic>? studentDataList = [];
  // List<Child>? guestList = [];
  // List<dynamic>? student
  TeacherRepository _teacherRepository = TeacherRepository();
    
  @override
  Widget build(BuildContext context) {

    // print('the teacher repositorys object instance : @@@@@@');
    // print(identityHashCode(_teacherRepository));
    studentDataList = widget.grade!.students;

    //  Map args = ModalRoute.of(context).settings.arguments;

    //  Map args = ModalRoute.of(context).settings.arguments;

    // final routeData =
    //     ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    // print('reached class list page and the class object is: ');
    // print(routeData);

    // bool reachedFirstguest = false;
    int guestCount = 0;
    // List<dynamic> studentDataList = [];
    String firstSelection = '';
    bool selectionMode = false;

    // List<String> selectedImages = [];
    // List<String> selectedImagePaths = [];
    int totalItemCount = studentDataList!.length + 1;
    guestCount = 0;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<TeacheractivityfeedBloc>(context),
          // create: (context) => SubjectBloc(),
        ),
        BlocProvider<CreatefeedclassstudentlistBloc>(
          create: (context) => CreatefeedclassstudentlistBloc(
              teacherRepository: _teacherRepository)
            ..add(CreatefeedclassstudentlistEventInitial()),
          // child: Container(),
        )
      ],
      child: BlocBuilder<CreatefeedclassstudentlistBloc,
          CreatefeedclassstudentlistState>(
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
                  'teacher_activity_feed_select_student_page.page_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                leading: IconButton(
                    onPressed: () {
                      // BlocProvider.of<TeacheractivityfeedBloc>(context)
                      //   ..add(TeacheractivityfeedEventInit());
                      // Navigator.pop(context);
                      // BlocProvider.of<TeacheractivityfeedBloc>(context)
                      //   ..add(CreateFeedImageReadyevent(
                      //       selectedImages, selectedImagePaths));
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.chevron_left_sharp)),
                actions: [
                  TextButton(
                    onPressed: () {
                      // BlocProvider.of<TeacherattendanceclassBloc>(context)
                      //     .add(CancelSelectionMode(studentDataList));
                      // print('cancel button is pressed!');
                      // print('select clicked');
                      // Navigator.of(context).remo
                      // Navigator.of(context).popUntil((route) => route.isFirst);
                      // Navigator.of(context).pushAndRemoveUntil(
                      //     MaterialPageRoute(builder: (c) => TeacherAttendance()),
                      //     (route) => false);
                      List<int> selection = [];
                      List<dynamic> newStudentDataList = [];

                      // if(selectedStudents.length == studentDataList!.length){
                      //   //all students are selected and unselect all of them
                      //     selection = [];
                      // }else{
                      //   studentDataList!.forEach((std) {
                      //     selection.add(std.id);
                      //   });
                      // }

                      if (selectedStudents.length == 0) {
                        studentDataList!.forEach((std) {
                          selection.add(std.id);
                        });

                        newStudentDataList = this.studentDataList!;
                      } else {
                        this.studentDataList!.forEach((studentItem) {
                          // print('single student item');
                          // print(studentItem.toJson());
                          // print('single student name is: ');
                          // print(studentItem.firstName);
                          if (studentItem.guest != 3) {
                            newStudentDataList.add(studentItem);
                          }
                        });

                        selection = [];
                      }
                      // if(selectedStudents.length != studentDataList!.length){

                      //   studentDataList!.forEach((std) {
                      //     selection.add(std.id);
                      //   });
                      // }
                      BlocProvider.of<CreatefeedclassstudentlistBloc>(context)
                        // ..add(CreatefeedclassstudentlistSelect(this.studentDataList!,selection));
                        ..add(CreatefeedclassstudentlistSelect(
                            newStudentDataList, selection));
                    },
                    child: selectedStudents.length > 0
                        ? Text('teacher_activity_feed_select_student_page.btn_unselect_all',
                                style: CustomTextStyle.silentText(context))
                            .tr()
                        : Text(
                            'teacher_activity_feed_select_student_page.btn_select_all'
                                .tr(),
                            style: CustomTextStyle.silentText(context),
                          ),
                  )
                ],
              ),
              floatingActionButton: selectedStudents.length > 0
                  ? SizedBox(
                      height: 6 * SizeConfig.heightMultiplier,
                      width: 70 * SizeConfig.widthMultiplier,
                      child: ElevatedButton(
                          style: ButtonStyle(
                              backgroundColor:
                                  MaterialStateProperty.all(Color(0XFF0071BB))),
                          onPressed: () {
                            // print('the class id is from feed: ');
                            // print(widget.grade!.id);

                            // Navigator.of(context).push(
                            //   MaterialPageRoute<CreateFeedAddGuest>(
                            //     builder: (_) => BlocProvider.value(
                            //       value: BlocProvider.of<CreatefeedclassstudentlistBloc>(context)))
                            // );
                            // const CreateFeedWriteDescription({this.selectedImages, this.selectedImagePaths,this.selectedStudentDataList, this.selectedStudentList, Key? key }) : super(key: key);
                            List<dynamic> newSelectedStudentList = [];

                            this.studentDataList!.forEach((stdItem) {
                              if (selectedStudents.contains(stdItem.id)) {
                                newSelectedStudentList.add(stdItem);
                              }
                            });

                            // print('check repository provider on select student screen ');
                            // print(identityHashCode(_teacherRepository));

                            // print('check TeacheractivityfeedBloc from previous screen');
                            // print(identityHashCode(BlocProvider.of<TeacheractivityfeedBloc>(context)));

                            Navigator.of(context).push(
                                MaterialPageRoute<CreateFeedWriteDescription>(
                              builder: (_) => BlocProvider.value(
                                value: BlocProvider.of<TeacheractivityfeedBloc>(
                                    context),
                                child: RepositoryProvider.value(
                                  value: _teacherRepository,
                                  child: CreateFeedWriteDescription(
                                    selectedClass: widget.grade!.className!.className,
                                    selectedImages: widget.selectedImages,
                                    selectedImagePaths:
                                        widget.selectedImagePaths,
                                    selectedStudentDataList:
                                        newSelectedStudentList,
                                  ),
                                ),
                              ),
                            ));
                          },
                          child: Text(
                              'teacher_activity_feed_select_student_page.btn_next'
                                  .tr())),
                    )
                  : null,
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButtonAnimator: null,
              body: BlocListener<CreatefeedclassstudentlistBloc,
                  CreatefeedclassstudentlistState>(
                listener: (context, state) {
                  // TODO: implement listener
                  if (state is CreatefeedclassstudentSelectionUpdated) {
                    // print('here is the list of all the selected students');
                    // print(state.selectedStudents);

                    // setState(() {

                    // });
                    studentDataList = state.allStudentList;
                    selectedStudents = state.selectedStudents;
                    totalItemCount = studentDataList!.length + 1;
                  }
                },
                child: BlocBuilder<CreatefeedclassstudentlistBloc,
                    CreatefeedclassstudentlistState>(
                  builder: (context, state) {
                    return Container(
                      child: ListView.separated(
                        itemCount: totalItemCount,
                        itemBuilder: (context, i) {
                          if (i == 0) {
                            return Column(children: [
                              ListTile(
                                // leading: Icon(TutorTimeIcons.icons_plus),
                                leading: Icon(
                                  Icons.add,
                                  color: Color(0xFF0071BB),
                                ),
                                title: Text(
                                  'teacher_activity_feed_select_student_page.add_student'
                                      .tr(),
                                  style:
                                      CustomTextStyle.listActionTest(context),
                                ),
                                onTap: () async {
                                  Navigator.of(context).push(MaterialPageRoute<
                                          CreateFeedAddGuest>(
                                      builder: (_) => BlocProvider.value(
                                          value: BlocProvider.of<
                                                  CreatefeedclassstudentlistBloc>(
                                              context),
                                          child: RepositoryProvider.value(
                                              value: _teacherRepository,
                                              child: CreateFeedAddGuest(
                                                  classId: widget.grade!.id,
                                                  studentDataList:
                                                      this.studentDataList,
                                                  selectedStudents: this
                                                      .selectedStudents)))));
                                  // openGuestPage();
                                  // print(
                                  //     'before pushing the teacher class guest %%%%%%%');
                                  // print(identityHashCode(
                                  //     BlocProvider.of<TeacherattendanceclassBloc>(
                                  //         context)));
                                  // Navigator.of(context).push(
                                  //     MaterialPageRoute<TeacherClassGuest>(
                                  //         builder: (_) => BlocProvider.value(
                                  //             value: BlocProvider.of<
                                  //                     TeacherattendanceclassBloc>(
                                  //                 context),
                                  //             child: TeacherClassGuest(
                                  //                 classId: routeData['grade']!.id,
                                  //                 grade: routeData['grade']))));
                                },
                              ),
                              Container(
                                  color: Color(0xFF0071BB),
                                  width: MediaQuery.of(context).size.width,
                                  height: 3 * SizeConfig.heightMultiplier,
                                  child: Padding(
                                      padding:
                                          EdgeInsets.only(top: 1, bottom: 1),
                                      child: Text(
                                        widget.grade!.className!.className!
                                            .toUpperCase(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                          fontFamily: 'Muli',
                                        ),
                                      )))
                            ]);
                          }
                          i -= 1;

                          if (studentDataList![i].guest == 3) {
                            // if (studentDataList![i]. == 1) {
                            guestCount++;
                          }

                          return InkWell(
                            // onLongPress:  () {
                            onTap: () {
                              //add a new guest to the list
                              // if (firstSelection == "none" ||
                              //     firstSelection == "" ||
                              //     firstSelection ==
                              //         studentDataList![i].status) {
                              //   onLongpressSelection(
                              //     BlocProvider.of<
                              //             TeacherattendanceclassBloc>(
                              //         context),
                              //     studentDataList,
                              //     studentDataList![i].id,
                              //     studentDataList![i].status,
                              //   );
                              // } else {
                              //   return null;
                              // }
                              List<int> newList = [];
                              newList = selectedStudents;

                              if (!selectedStudents
                                  .contains(studentDataList![i].id)) {
                                //add to the list
                                newList.add(studentDataList![i].id);
                              } else {
                                //remove from the list
                                // newList = selectedStudents;
                                newList.remove(studentDataList![i].id);
                                // selectedStudents.forEach((stdId) {
                                //   if(stdId != studentDataList![i].id){
                                //     newList.add(studentDataList![i].id);
                                //   }
                                // });
                              }
                              // print('here is the newList');

                              // print(newList);
                              // BlocProvider.of<CreatefeedclassstudentlistBloc>(context)..add(Sele)
                              // BlocProvider.of<CreatefeedclassstudentlistBloc>(context)..add(CreatefeedclassstudentlistSelect(newList,this.guestList!));

                              BlocProvider.of<CreatefeedclassstudentlistBloc>(
                                  context)
                                ..add(CreatefeedclassstudentlistSelect(
                                    this.studentDataList!, newList));
                            },
                            child: Container(
                              // color: Colors.amber,
                              color: selectedStudents
                                      .contains(studentDataList![i].id)
                                  ? Color(0xFFF6F6F6)
                                  : Colors.white,
                              child: Column(children: [
                                studentDataList![i].guest == 1 &&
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
                                                  studentDataList![i].id)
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
                                                      width:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .width,
                                                      height:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .height,
                                                      // decoration: BoxDecoration(
                                                      //   border: Border.all(
                                                      //       color: Colors.blue),
                                                      // ),
                                                      // color: studentDataList![i].status == "in"
                                                      //     ? Color(0XFF94DB79)
                                                      //     : Color(0XFFEC1C24)
                                                    ),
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
                                          // selectedStudents.contains(
                                          //         studentDataList![i].id)
                                          //     ? Positioned(
                                          //         top: 0,
                                          //         left: 2 *
                                          //             SizeConfig
                                          //                 .widthMultiplier,
                                          //         width: 18 *
                                          //             SizeConfig
                                          //                 .widthMultiplier,
                                          //         height: 9 *
                                          //             SizeConfig
                                          //                 .heightMultiplier,
                                          //         child: ClipPath(
                                          //           clipper:
                                          //               CustomImageClipper(),
                                          //           // child: Image.network(
                                          //           //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                          //           // ),
                                          //           child: Container(
                                          //               width: 50.0,
                                          //               height: 50.0,
                                          //               child: Center(
                                          //                   child: Icon(
                                          //                       Icons.check,
                                          //                       color: Colors
                                          //                           .white)),
                                          //               color: Color.fromRGBO(
                                          //                   0, 0, 0, 0.5)),
                                          //         ),
                                          //       )
                                          //     : SizedBox(height: 0.01),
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
                                          '${studentDataList![i].firstName} ${studentDataList![i].lastName}',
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
                                              margin: EdgeInsets.all(5 *
                                                  SizeConfig.widthMultiplier),
                                              child: selectedStudents.contains(
                                                      studentDataList![i].id)
                                                  ? Icon(
                                                      Icons.check,
                                                      size: 3.0 *
                                                          SizeConfig
                                                              .textMultiplier,
                                                      color: Color(0XFFEC1C24),
                                                    )
                                                  : SizedBox()),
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
                    );
                  },
                ),
              ));
        },
      ),
      // ),
    );
  }
}
