import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_students.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:image_picker/image_picker.dart';

class CreateFeedSelectClass extends StatefulWidget {
  final List<String>? imageStringList;
  final List<String>? imagePathList;
  final List<dynamic>? classList;

  const CreateFeedSelectClass(
      {this.imageStringList, this.imagePathList, this.classList, Key? key})
      : super(key: key);

  @override
  _CreateFeedSelectClassState createState() => _CreateFeedSelectClassState();
}

class _CreateFeedSelectClassState extends State<CreateFeedSelectClass> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      // create: (context) => SubjectBloc(),
      value: BlocProvider.of<TeacheractivityfeedBloc>(context),
      child: BlocListener<TeacheractivityfeedBloc, TeacheractivityfeedState>(
        listener: (context, state) {
          // TODO: implement listener

          // if (state is TeacheractivityfeedSelectClassLoaded) {
          //   print('reached the feed step 2 page and the classes are loaded');
          // }

          // if (state is TeacheractivityfeedSelectClassError) {
          //   print('reached the feed step 2 page and there are some errors');
          // }
        },
        child: WillPopScope(
          onWillPop: () async {
            // BlocProvider.of<TeacheractivityfeedBloc>(context)
            //   ..add(TeacheractivityfeedEventInit());
            Navigator.pop(context);
            return false;
          },
          child: Scaffold(
            backgroundColor: Color(0XFFFFFFFF),
            appBar: AppBar(
              iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
              backgroundColor: Color(0XFFFFFFFF),
              // leading: Icon(Icons.chevron_left_sharp),
              leading: IconButton(
                  onPressed: () {
                    BlocProvider.of<TeacheractivityfeedBloc>(context)
                      ..add(TeacheractivityfeedEventInit());
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.chevron_left_sharp)),
              elevation: 0.0,
              centerTitle: true,
              title: Text(
                'teacher_activity_feed_select_class_page.page_title'.tr(),
                // style: TextStyle(
                //     color: Color(0XFF303030),
                //     fontSize: 2.0 * SizeConfig.textMultiplier,
                //     fontWeight: FontWeight.bold),
                style: CustomTextStyle.appBarTitleBlack(context),
              ),
              // actions: [
              //   TextButton(
              //     onPressed: null,
              //     child: Text('actions.cancel',
              //                 style: CustomTextStyle.silentText(context))
              //             .tr()
              //   )
              // ],
            ),
            body:
                BlocBuilder<TeacheractivityfeedBloc, TeacheractivityfeedState>(
              builder: (context, state) {
                if (state is TeacheractivityfeedSelectClassLoaded) {
                  //  return Center(child: Image.file(File(state.selectedImagePaths[0]),width: 200.0,
                  //    height: 200.0,));
                  double classListSectionHeight =
                      40.0 * SizeConfig.heightMultiplier;
                  if (state.classList.length < 5) {
                    classListSectionHeight = 20.0 * SizeConfig.heightMultiplier;
                  }
                  // return RefreshIndicator(
                  // onRefresh: () async {
                  //   // BlocProvider.of<TeacherattendanceBloc>(context)..add(RefreshClassList());
                  // },
                  // child: Container(
                  return Container(
                    // height: 40.0 * SizeConfig.heightMultiplier,
                    // height: 40.0 * SizeConfig.heightMultiplier,
                    margin:
                        EdgeInsets.only(top: 0 * SizeConfig.heightMultiplier),
                    // color: Colors.red,
                    // child: RefreshIndicator(
                    //   // onRefresh: _pullToRefresh(BlocProvider.of<TeacherhomeBloc>(context)),
                    //   onRefresh: () async {
                    //     BlocProvider.of<TeacherattendanceBloc>(context)..add(RefreshClassList());
                    //   },
                    child: ListView.separated(
                        shrinkWrap: false,
                        padding: EdgeInsets.only(top: 0.0),
                        physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        // itemCount: 15,
                        itemCount: state.classList.length,
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                border: Border(
                                    top: BorderSide(
                                        width: 1.0, color: Color(0XFFE8E8E8)))),
                          );
                        },
                        itemBuilder: (context, i) {
                          // print("++++++++++++++" +
                          //     state.classList[0].className.className
                          //         .toString());
                          Color color = Color(
                              0XFFEC1C24); //red (when no one is checked in)
                          if (state.classList[i].totalCheckedinStudents > 0 &&
                              state.classList[i].totalCheckedinStudents ==
                                  state.classList[i].totalStudents) {
                            color = Color(
                                0xFF94DB79); //greem (all students are checked in)
                          }
                          if (state.classList[i].totalCheckedinStudents > 0 &&
                              state.classList[i].totalCheckedinStudents <
                                  state.classList[i].totalStudents) {
                            color = Color(
                                0xFFFFCA34); //yellow (only some students are checked-in)
                          }
                          return ListTile(
                            title: Text(
                              state.classList[i].className.className,
                              style: CustomTextStyle.bodyTextLight(context),
                            ),

                            // trailing: Icon(
                            //   Icons.circle,
                            //   size: 1.8 * SizeConfig.textMultiplier,
                            //   color: color,
                            // ),
                            onTap: () {
                              // print('class item is pressed');
                              //  Navigator.push(context,
                              //     MaterialPageRoute(
                              //         builder: (context) => TeacherAttendanceClassList(grade: state.classList[i] )));
                              // Navigator.pushNamed(context, 'teacherAttendanceClassList', arguments: {'grade': state.classList[i]});
                              // Navigator.pushNamed(context, 'createFeedSelectClassStudents', arguments: {'grade': state.classList[i]});
                              // CreateFeedClassReadyEvent(this.images, this.imagePaths, this.grade);
                              //  BlocProvider.of<TeacheractivityfeedBloc>(context)..add(CreateFeedClassReadyEvent(state.selectedImages,state.selectedImagePaths,state.classList[i]));
                              Navigator.of(context).push(
                                  MaterialPageRoute<CreateFeedSelectStudents>(
                                      builder: (_) => BlocProvider.value(
                                          value: BlocProvider.of<
                                              TeacheractivityfeedBloc>(context),
                                          child: CreateFeedSelectStudents(
                                            grade: state.classList[i],
                                            selectedImages:
                                                state.selectedImages,
                                            selectedImagePaths:
                                                state.selectedImagePaths,
                                          ))));
                            },
                          );
                        }),
                    // ),
                  );
                  // );
                }
                return Center();
              },
            ),
          ),
        ),
      ),
    );
  }
}
