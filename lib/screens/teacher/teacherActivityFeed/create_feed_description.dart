import 'dart:io';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/activityFeedBlocs/createFeedClassStudentList/createfeedclassstudentlist_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/activityFeedBlocs/createFeedDescription/createfeeddescription_bloc.dart';
import 'package:mytutortime/custom_button_styles.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/common-layouts/profile_image_custom_shape.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_add_guest.dart';
import 'package:mytutortime/screens/widgets/alert_dialogue.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:image_picker/image_picker.dart';

class CreateFeedWriteDescription extends StatefulWidget {
  final List<String>? selectedImages;
  final List<String>? selectedImagePaths;
  final List<dynamic>? selectedStudentDataList;
  final String? selectedClass;
  // final List<int>? selectedStudentList;

  const CreateFeedWriteDescription(
      {this.selectedImages,
      this.selectedImagePaths,
      this.selectedStudentDataList,
      this.selectedClass,
      Key? key})
      : super(key: key);

  @override
  _CreateFeedWriteDescriptionState createState() =>
      _CreateFeedWriteDescriptionState();
}

class _CreateFeedWriteDescriptionState
    extends State<CreateFeedWriteDescription> {
  bool canPost = true;
  List<dynamic> tagList = [];
  List<String> selectedTagList = [];
  List<String>? selectedImages = [];
  List<String>? selectedImagePaths = [];
  List<dynamic>? selectedStudentDataList = [];
  String? selectedClass;
  String? description = '';

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void validateAndSave(theBloc) {
    // final FormState form = _formKey!.currentState;
    if (_formKey.currentState!.validate()) {
      // print('Form is valid');
      List<dynamic> finalStudentIdList = [];
      if (this.selectedStudentDataList != null) {
        for (final studentItem in this.selectedStudentDataList!) {
          // studentItem['id'];
          finalStudentIdList.add(studentItem.id);
        }
      }

      theBloc.add(
        CreatefeeddescriptionEventPostFeed(
          // this.selectedImages!,
          this.selectedImagePaths!,
          this.description!,
          this.selectedTagList,
          // this.selectedStudentDataList!
          finalStudentIdList,
          this.selectedClass!,
        ),
      );
    } else {
      // print('Form is invalid');
    }
  }

  @override
  Widget build(BuildContext context) {
    selectedImages = widget.selectedImages!;
    selectedImagePaths = widget.selectedImagePaths!;
    selectedStudentDataList = widget.selectedStudentDataList!;
    selectedClass = widget.selectedClass!;

    // print('student list');
    // print(this.selectedStudentDataList);
    // final List<int>? selectedStudentList = widget.selectedStudentList;

    // print('check repository provider from previous screen ');
    // print(identityHashCode(RepositoryProvider.of<TeacherRepository>(context)));

    // print('check TeacheractivityfeedBloc from previous screen');
    // print(identityHashCode(BlocProvider.of<TeacheractivityfeedBloc>(context)));

    var teacherrepo = RepositoryProvider.of<TeacherRepository>(context);

    return MultiBlocProvider(
        providers: [
          BlocProvider.value(
            // create: (context) => SubjectBloc(),
            value: BlocProvider.of<TeacheractivityfeedBloc>(context),
          ),
          BlocProvider(
            create: (context) =>
                CreatefeeddescriptionBloc(teacherRepository: teacherrepo)
                  ..add(CreatefeeddescriptionEventInitial()),
          ),
        ],
        child:
            BlocListener<CreatefeeddescriptionBloc, CreatefeeddescriptionState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state is CreatefeeddescriptionTagsLoaded) {
              tagList = state.tagList;
            }

            if (state is CreatefeeddescriptionTagsUpdated) {
              // print('tag list is updated and here is the list');
              selectedTagList = state.selectedTagList;
              // print("======--======");
              // print(selectedTagList);
              // print(state.selectedTagList);
              // print("======--======");
            }

            if (state is CreatefeeddescriptionPostFeedfailed) {
              CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            }

            if (state is CreatefeeddescriptionPostFeedSuccessful) {
              CustomSnackbarError.showErrorSnackbar(
                  context, 'posted successfully!');
              int count = 0;
              Navigator.popUntil(context, (route) {
                return count++ == 3;
              });
              BlocProvider.of<TeacheractivityfeedBloc>(context)
                ..add(TeacheractivityfeedEventInit());
            }
          },
          child: BlocBuilder<CreatefeeddescriptionBloc,
              CreatefeeddescriptionState>(
            builder: (context, state) {
              return WillPopScope(
                onWillPop: () async {
                  customAlertDialogue(
                      context,
                      'teacher_activity_feed_write_description_page.alet_dialogue_saved_message'
                          .tr());
                  //  return true;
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
                            // BlocProvider.of<TeacheractivityfeedBloc>(context)
                            //   ..add(TeacheractivityfeedEventInit());
                            // Navigator.pop(context);
                            customAlertDialogue(
                                context,
                                'teacher_activity_feed_write_description_page.alet_dialogue_saved_message'
                                    .tr());
                          },
                          icon: Icon(Icons.chevron_left_sharp)),
                      elevation: 0.0,
                      centerTitle: true,
                      title: Text(
                        'teacher_activity_feed_write_description_page.page_title'
                            .tr(),
                        // style: TextStyle(
                        //     color: Color(0XFF303030),
                        //     fontSize: 2.0 * SizeConfig.textMultiplier,
                        //     fontWeight: FontWeight.bold),
                        style: CustomTextStyle.appBarTitleBlack(context),
                      ),
                      actions: [
                        TextButton(
                            onPressed: null,
                            child: IconButton(
                                icon: Icon(
                                  Icons.send,
                                  color: canPost == true
                                      ? Color(0XFFEC1C24)
                                      : Color(0XFFC1C1C1),
                                ),
                                onPressed: () {
                                  validateAndSave(BlocProvider.of<
                                      CreatefeeddescriptionBloc>(context));
                                }))
                      ],
                    ),
                    body: SingleChildScrollView(
                      child: GestureDetector(
                        onTap: () {
                          // print('testing gesssture');
                          FocusScope.of(context).unfocus();
                        },
                        child: Column(
                          children: [
                            Container(
                                width: MediaQuery.of(context).size.width,
                                height: 40 * SizeConfig.heightMultiplier,
                                child: Image.file(
                                  File(selectedImagePaths![0]),
                                  width: MediaQuery.of(context).size.width,
                                  fit: BoxFit.cover,
                                )),
                            Container(
                              padding: EdgeInsets.only(
                                  left: 5 * SizeConfig.widthMultiplier,
                                  right: 5 * SizeConfig.widthMultiplier),
                              child: Form(
                                key: _formKey,
                                child: TextFormField(
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      disabledBorder: InputBorder.none,
                                      hintText:
                                          'teacher_activity_feed_write_description_page.write_desc_hint'
                                              .tr()),
                                  maxLines: 5,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'teacher_activity_feed_write_description_page.description_connot_be_empty'
                                          .tr();
                                    } else {
                                      //not empty check for maximum characters
                                      // print('the total value of the text is ');
                                      // print(value.length);
                                      if (value.length > 150) {
                                        return 'teacher_activity_feed_write_description_page.description_characters_long'
                                            .tr();
                                      } else {
                                        this.description = value;
                                        return null;
                                      }
                                    }
                                  },
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 2.0 * SizeConfig.heightMultiplier,
                            ),
                            state is CreatefeeddescriptionTagsLoading
                                ? CircularProgressIndicator(
                                    color: Color(0XFFEC1C24),
                                  )
                                : Container(
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.only(
                                      left: 5 * SizeConfig.widthMultiplier,
                                    ),
                                    width: double.infinity,
                                    height: 3.6 * SizeConfig.heightMultiplier,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: this.tagList.length,
                                        itemBuilder: (BuildContext context,
                                                int index) =>
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 7,
                                              ),
                                              child: TextButton(
                                                style: TextButton.styleFrom(
                                                  backgroundColor: this
                                                          .selectedTagList
                                                          .contains(this
                                                                  .tagList[
                                                              index]['name'])
                                                      ? Color(0XFFD69FD1)
                                                      : Color(0XFFC1C1C1),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(10.0),
                                                    ),
                                                  ),
                                                ),
                                                child: Align(
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                      this
                                                          .tagList[index]
                                                              ['name']
                                                          .toUpperCase(),
                                                      style: TextStyle(
                                                          fontFamily: 'Muli',
                                                          // height: 10 * SizeConfig.textMultiplier,
                                                          fontSize: 1.2 *
                                                              SizeConfig
                                                                  .textMultiplier,
                                                          color: Color(
                                                              0xFFFFFFFF))),
                                                ),
                                                onPressed: () {
                                                  print('button is clicked');

                                                  List<String>
                                                      newSelectedTagList =
                                                      selectedTagList;
                                                  if (newSelectedTagList
                                                      .contains(
                                                          this.tagList[index]
                                                              ['name'])) {
                                                    newSelectedTagList.remove(
                                                        this.tagList[index]
                                                            ['name']);
                                                  } else {
                                                    // newSelectedTagList = [];
                                                    newSelectedTagList.add(
                                                        this.tagList[index]
                                                            ['name']);
                                                  }

                                                  // if (selectedTagList.contains(this.tagList[index]['name'])) {
                                                  //   newSelectedTagList.remove(this.tagList[index]['name']);
                                                  // } else {
                                                  //   newSelectedTagList.add(this.tagList[index]['name']);
                                                  // }

                                                  BlocProvider.of<
                                                              CreatefeeddescriptionBloc>(
                                                          context)
                                                      .add(CreatefeeddescriptionEventUpdateTags(
                                                          newSelectedTagList));
                                                },
                                              ),
                                            )),
                                  ),
                            //    height: 200.0,)
                          ],
                        ),
                      ),
                    )),
              );
            },
          ),
        ));
  }
}
