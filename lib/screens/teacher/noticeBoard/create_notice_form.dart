import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:images_picker/images_picker.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/createNoticeForm/teachercreatenoticeform_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/noticeboardListing/teachernoticeboardlisting_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:file_picker/file_picker.dart';

class TeacherCreateNoticeForm extends StatefulWidget {
  final List<int> selectedClassList;
  final List<dynamic> selectedClassDataList;

  const TeacherCreateNoticeForm(
      {required this.selectedClassList,
      required this.selectedClassDataList,
      Key? key})
      : super(key: key);

  @override
  _TeacherCreateNoticeFormState createState() =>
      _TeacherCreateNoticeFormState();
}

class _TeacherCreateNoticeFormState extends State<TeacherCreateNoticeForm> {
  String appbartitle = 'teacher_noticeboard_flow.post_to_class'.tr();
  final formGlobalKey = GlobalKey<FormState>();

  String title = '';
  String description = '';
  bool enablePostbutton = false;
  bool enableAttachmentbutton = false;
  // List<String> finalImageBytesyncDataList = [];
  List<String> finalImagePathList = [];
  // String selectedFile = '';
  // late PlatformFile selectedFile;
  Map<dynamic, dynamic> selectedFile = {};

  void _updateformFields(
      TeachercreatenoticeformBloc theBloc, title, description) {
    // print('calling _updateformfields function');
    // print(title);
    // print(description);
    // if(title != '' && description != ''){
    //   theBloc..add(TeachercreatenoticeUpdateformFields(title,description));
    // }
    theBloc..add(TeachercreatenoticeUpdateformFields(title, description));
  }

  void _selectImages(TeachercreatenoticeformBloc theBloc) async {
    List<Media>? selectedImages = await ImagesPicker.pick(
      count: 10,
      pickType: PickType.image,
      quality: null,
      maxSize: null,
    );

    if (selectedImages != null) {
      // print('images selected!');
      // print(selectedImages.length);
      this.finalImagePathList = [];
      if (selectedImages.length > 0) {
        selectedImages.forEach((img) {
          // print('the image path is: ');
          // print(img.path);
          //  List<int> imageBytes = File(img.path).readAsBytesSync();

          // List<int> imageBytes = File(img.path).readAsBytesSync();
          // String baseimage = base64Encode(imageBytes);

          // //  List<String> finalImageList = [baseimage];
          // this.finalImageBytesyncDataList.add(baseimage);
          this.finalImagePathList.add(img.path);
          //  List<String> finalImagePathList = [newImage.path];
        });
        theBloc
            .add(TeachercreatenoticeUpdateImageList(this.finalImagePathList));
      }
    } else {
      // print('no image selected');
    }
  }

  void _selectFile(TeachercreatenoticeformBloc theBloc) async {
    // print('select a file to upload');

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc'],
    );
    if (result != null) {
      // File file = File(result.files.single.path!);
      PlatformFile file = result.files.first;
      // print('file is selected*');
      // print(file);
      // print(file.size); //in Bytes
      if (file.size > 5000000) {
        CustomSnackbarError.showErrorSnackbar(
            context, 'teacher_noticeboard_flow.file_size_exceeded'.tr());
      } else {
        // selectedFile = file.path!;
        // selectedFile = file;
        // theBloc
        selectedFile = {
          'name': file.name,
          'size': file.size,
          'path': file.path!,
          'extension': file.extension
        };
        // print("============");
        // print(selectedFile);
        theBloc..add(TeachercreatenoticeFileSelectionUpdated(selectedFile));
      }
    } else {
      // User canceled the picker
    }
  }

  void _actionSheet(TeachercreatenoticeformBloc theBloc) {
    showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        builder: (context) {
          return Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Color(0XFFE8E8E8)),
                        // color: Color(0XFFE8E8E8),
                        width: 16 * SizeConfig.widthMultiplier,
                        height: 0.5 * SizeConfig.heightMultiplier,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: new Icon(
                    Icons.image_outlined,
                    color: Color(0XFFFFCA34),
                  ),
                  title: new Text('teacher_noticeboard_flow.text_photo'.tr()),
                  onTap: () {
                    Navigator.of(context).pop();
                    _selectImages(theBloc);
                  },
                ),
                ListTile(
                  leading: new Icon(
                    TutorTimeIcons.noun_document_791786,
                    color: Color(0XFFF9BBBD),
                  ),
                  title:
                      new Text('teacher_noticeboard_flow.text_document'.tr()),
                  onTap: () {
                    Navigator.of(context).pop();
                    _selectFile(theBloc);
                  },
                ),
                SizedBox(
                  height: 4 * SizeConfig.heightMultiplier,
                )
                // ListTile(
                //   leading: new Icon(Icons.music_note),
                //   title: new Text('Music'),
                //   onTap: () {
                //     Navigator.pop(context);
                //   },
                // ),
                // ListTile(
                //   leading: new Icon(Icons.videocam),
                //   title: new Text('Video'),
                //   onTap: () {
                //     Navigator.pop(context);
                //   },
                // ),
                // ListTile(
                //   leading: new Icon(Icons.share),
                //   title: new Text('Share'),
                //   onTap: () {
                //     Navigator.pop(context);
                //   },
                // ),
              ],
            ),
          );
        });
  }

  void _showLoadingModel() async {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Container(
              height: 14 * SizeConfig.heightMultiplier,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(),
                  child: CircularProgressIndicator(
                    color: Color(0XFFEC1C24),
                  ),
                ),
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    // print('reached form page');

    // print('the selected class list ids');
    // print(widget.selectedClassList);

    // print('the selected class datalist');
    String appbartitleSring = '';
    String className = '';
    //  if (classData.className != null) {
    //                           nameClass = state.classList[i].className.className;
    //                           // // print(nameClass);
    //                         } else {
    //                           nameClass = "need to be translated";
    //                         }

    widget.selectedClassDataList.asMap().forEach((ind, classData) {
      // print(classData.toJson());
      if (ind > 0) {
        if (classData.className != null) {
          className = classData.className.className;
        } else {
          className = "blank";
        }

        // appbartitleSring += ', ' + classData.className;
        appbartitleSring += ', ' + className;
      } else {
        if (classData.className != null) {
          className = classData.className.className;
        } else {
          className = "blank";
        }
        
        
        // appbartitleSring += classData.className;
        appbartitleSring += className;
      }
    });
    appbartitle += appbartitleSring;

    // print('final app bar string is: ');
    // print(appbartitle);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: BlocProvider.of<TeachernoticeboardlistingBloc>(context)),
        BlocProvider(
          create: (context) => TeachercreatenoticeformBloc(
              teacherRepository:
                  RepositoryProvider.of<TeacherRepository>(context)),
        ),
      ],
      child: BlocListener<TeachercreatenoticeformBloc,
          TeachercreatenoticeformState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is TeachercreatenoticeformFieldsUpdated) {
            this.title = state.title;
            this.description = state.description;

            if (state.title != '' && state.description != '') {
              this.enablePostbutton = true;
              this.enableAttachmentbutton = true;
            } else {
              this.enablePostbutton = false;
              this.enableAttachmentbutton = false;
            }
          }

          if (state is TeachercreatenoticeformImageListUpdated) {
            this.finalImagePathList = state.imageList;
            // if(state.imageList.length > 0){
            //   enableAttachmentbutton = false;
            // }else{
            //   enableAttachmentbutton = true;
            // }
          }

          if (state is TeachercreatenoticeformFileUpdated) {
            if (state.file['path'] != null) {
              this.selectedFile = state.file;
              // print('file selection updated');
              // print(this.selectedFile);
            } else {
              this.selectedFile = {};
            }
          }

          if (state is TeachercreatenoticeformSubmissionLoading) {
            _showLoadingModel();
          }

          if (state is TeachercreatenoticeformSubmissionError) {
            Navigator.of(context).pop();
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }

          if (state is TeachercreatenoticeformSubmissionSuccessful) {
            Navigator.of(context).pop();
            CustomSnackbarError.showErrorSnackbar(context,
                'teacher_noticeboard_flow.notice_created_successfully'.tr());
            int count = 0;
            Navigator.popUntil(context, (route) {
              return count++ == 2;
            });
            BlocProvider.of<TeachernoticeboardlistingBloc>(context)
                .add(TeachernoticeboardlistingInitialEvent());
          }
        },
        child: BlocBuilder<TeachercreatenoticeformBloc,
            TeachercreatenoticeformState>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () {
                // print('testing gesssture');
                FocusScope.of(context).unfocus();
              },
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                  backgroundColor: Color(0XFFFFFFFF),
                  leading: IconButton(
                    icon: Icon(Icons.chevron_left_sharp),
                    onPressed: () {
                      // Navigator.of(context).pop();
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Icon(
                              TutorTimeIcons.noun_warning_793052,
                              color: Color(0XFFFFCA34),
                              size: 6 * SizeConfig.textMultiplier,
                            ),
                            content: Text(
                              'teacher_noticeboard_flow.discard_changes_confirmation'
                                  .tr(),
                              textAlign: TextAlign.center,
                              style: CustomTextStyle.bodyTextLight(context),
                            ),
                            actionsAlignment: MainAxisAlignment.center,
                            actions: [
                              Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    TextButton(
                                      child: Text(
                                        'teacher_noticeboard_flow.confirm_btn'
                                            .tr(),
                                        style: CustomTextStyle.alertButtonText(
                                            context),
                                        textAlign: TextAlign.center,
                                      ),
                                      onPressed: () {
                                        //  // print('confirm to delete the labum btn pressed');
                                        Navigator.of(context).pop();
                                        Navigator.of(context).pop();
                                        // theBloc..add(AlbumdetailEventDeleteAlbum(albumId));
                                      },
                                    ),
                                    TextButton(
                                        child: Text(
                                          'teacher_noticeboard_flow.cancel_btn'
                                              .tr(),
                                          style: CustomTextStyle
                                              .alertCancelButtonText(context),
                                        ),
                                        onPressed: () {
                                          //  // print('cancel btn pressed');
                                          Navigator.of(context).pop();
                                        }),
                                  ])
                            ],
                          );
                        },
                      );
                    },
                  ),
                  elevation: 0.0,
                  centerTitle: false,
                  title: Text(
                    this.appbartitle,
                    textAlign: TextAlign.left,
                    // style: TextStyle(
                    //     color: Color(0XFF303030),
                    //     fontSize: 2.0 * SizeConfig.textMultiplier,
                    //     fontWeight: FontWeight.bold),
                    style: CustomTextStyle.appBarTitleBlackThin(context),
                  ),
                  actions: [
                    IconButton(
                        icon: Icon(TutorTimeIcons.icons_plus),
                        onPressed: this.enableAttachmentbutton == true
                            ? () {
                                this._actionSheet(BlocProvider.of<
                                    TeachercreatenoticeformBloc>(context));
                              }
                            : null),
                    IconButton(
                        icon: Icon(Icons.send),
                        onPressed: this.enablePostbutton == true
                            ? () {
                                // () {
                                if (formGlobalKey.currentState!.validate()) {
                                  // // print('can submit now');
                                  // String selectedFilePath = '';
                                  // if(this.selectedFile['path'] != null){
                                  //   selectedFilePath = this.selectedFile['path'];
                                  // }
                                  // print(widget.selectedClassList);
                                  BlocProvider.of<TeachercreatenoticeformBloc>(
                                      context)
                                    ..add(TeachercreatenoticeSubmit(
                                      this.title,
                                      this.description,
                                      this.finalImagePathList,
                                      this.selectedFile,
                                      widget.selectedClassList,
                                    ));
                                }
                              }
                            : null
                        // }
                        ),
                  ],
                ),
                body: BlocBuilder<TeachercreatenoticeformBloc,
                    TeachercreatenoticeformState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                        // physics: const BouncingScrollPhysics(
                        //   parent: AlwaysScrollableScrollPhysics()),
                        child: Column(
                      mainAxisSize: MainAxisSize.min,
                      // mainAxisAlignment: MainAxisAlignment.start,
                      // mainAxisSize: MainAxisSize.max,
                      children: [
                        Form(
                          key: formGlobalKey,
                          child: Column(
                            // mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                keyboardType: TextInputType.text,
                                style: CustomTextStyle.mediumInputText(context),
                                // maxLines: 2,
                                decoration: InputDecoration(
                                  // border: InputBorder.all(),
                                  contentPadding: EdgeInsets.only(
                                      left: 5.0 * SizeConfig.widthMultiplier,
                                      right: 2.0),
                                  hintText:
                                      'teacher_noticeboard_flow.form_placeholder_title'
                                          .tr(),
                                  hintStyle:
                                      CustomTextStyle.largePlaceholderText(
                                          context),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0XFFE8E8E8)),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0XFFE8E8E8)),
                                  ),
                                  border: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color(0XFFE8E8E8), width: 0.0),
                                  ),
                                  // hintMaxLines: 1
                                ),
                                onChanged: (value) {
                                  //  BlocProvider.of<TeachercreatenoticeformBloc>(context).add(TeachercreatenoticeformTitleFieldsUpdate(value));
                                  this.title = value;
                                  // // print(this.title);
                                  _updateformFields(
                                      BlocProvider.of<
                                          TeachercreatenoticeformBloc>(context),
                                      this.title,
                                      this.description);
                                },
                                validator: (value) {
                                  int allowed_length = 100;
                                  if (value!.isEmpty) {
                                    return 'teacher_noticeboard_flow.form_validation_title_required'
                                        .tr();
                                  } else {
                                    if (value.length > allowed_length) {
                                      return 'teacher_noticeboard_flow.form_validation_title_length'
                                              .tr() +
                                          allowed_length.toString() +
                                          'teacher_noticeboard_flow.max_chars'
                                              .tr();
                                    } else {
                                      return null;
                                    }
                                  }
                                },
                              ),
                              TextFormField(
                                keyboardType: TextInputType.multiline,
                                maxLines: 10,
                                decoration: InputDecoration(
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.only(
                                        left: 5.0 * SizeConfig.widthMultiplier,
                                        right: 2.0),
                                    hintText:
                                        'teacher_noticeboard_flow.form_placeholder_description'
                                            .tr(),
                                    hintStyle:
                                        CustomTextStyle.regularPlaceholderText(
                                            context)),
                                onChanged: (value) {
                                  this.description = value;
                                  _updateformFields(
                                      BlocProvider.of<
                                          TeachercreatenoticeformBloc>(context),
                                      this.title,
                                      this.description);
                                },
                                validator: (value) {
                                  int allowed_length = 1500;
                                  if (value!.isEmpty) {
                                    return 'teacher_noticeboard_flow.form_validation_description_required'
                                        .tr();
                                  } else {
                                    if (value.length > allowed_length) {
                                      return 'teacher_noticeboard_flow.form_validation_description_length'
                                              .tr() +
                                          allowed_length.toString() +
                                          'teacher_noticeboard_flow.max_chars'
                                              .tr();
                                    } else {
                                      return null;
                                    }
                                  }
                                },
                              ),
                              this.finalImagePathList.length > 0 &&
                                      this.finalImagePathList.length < 2
                                  ? Container(
                                      padding: EdgeInsets.all(12.0),
                                      child: Text(
                                        finalImagePathList.length.toString() +
                                            'teacher_noticeboard_flow.photo_attached'
                                                .tr(),
                                        style:
                                            CustomTextStyle.silentText(context),
                                      ))
                                  : SizedBox(),
                              this.finalImagePathList.length > 1
                                  ? Container(
                                      padding: EdgeInsets.all(12.0),
                                      child: Text(
                                          finalImagePathList.length.toString() +
                                              'teacher_noticeboard_flow.photos_attached'
                                                  .tr(),
                                          style: CustomTextStyle.silentText(
                                              context)))
                                  : SizedBox(),
                              this.finalImagePathList.length > 0
                                  ? Container(
                                      height: 15 * SizeConfig.heightMultiplier,
                                      child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          padding: EdgeInsets.all(8.0),
                                          shrinkWrap: true,
                                          itemCount:
                                              this.finalImagePathList.length,
                                          itemBuilder: (ctx, i) {
                                            return Stack(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Container(
                                                    // padding: EdgeInsets.all(10.0),
                                                    width: 30 *
                                                        SizeConfig
                                                            .widthMultiplier,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20)),
                                                      child: Image.file(
                                                        File(finalImagePathList[
                                                            i]),
                                                        fit: BoxFit.cover,
                                                        width: double.infinity,
                                                        height: double.infinity,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                    top: -8,
                                                    left: -10,
                                                    child: IconButton(
                                                        icon: Icon(
                                                          Icons
                                                              .remove_circle_outlined,
                                                          color:
                                                              Color(0XFFEC1C24),
                                                        ),
                                                        onPressed: () {
                                                          // print(
                                                              // 'remove this image from the list');

                                                          List<String>
                                                              newImageList =
                                                              this.finalImagePathList;
                                                          newImageList.remove(
                                                              finalImagePathList[
                                                                  i]);
                                                          BlocProvider.of<
                                                                      TeachercreatenoticeformBloc>(
                                                                  context)
                                                              .add(TeachercreatenoticeUpdateImageList(
                                                                  newImageList));
                                                        }))
                                              ],
                                            );
                                          }),
                                    )
                                  : SizedBox(),
                              this.selectedFile['name'] != null
                                  ? Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Container(
                                                      child: this.selectedFile[
                                                                  'extension'] ==
                                                              'pdf'
                                                          ? Icon(
                                                              TutorTimeIcons
                                                                  .icons_invoice_pdf,
                                                              size: 5 *
                                                                  SizeConfig
                                                                      .textMultiplier,
                                                              color: Color(
                                                                  0XFF0071BB))
                                                          : Icon(
                                                              TutorTimeIcons
                                                                  .noun_notepad_791718,
                                                              size: 5 *
                                                                  SizeConfig
                                                                      .textMultiplier,
                                                              color: Color(
                                                                  0XFF0071BB),
                                                            )),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    this.selectedFile['name'],
                                                    textAlign: TextAlign.left,
                                                  )
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  IconButton(
                                                      icon: Icon(
                                                          Icons.close_outlined),
                                                      onPressed: () {
                                                        // print(
                                                            // 'remove the selected image');

                                                        this.selectedFile = {};
                                                        BlocProvider.of<
                                                                    TeachercreatenoticeformBloc>(
                                                                context)
                                                            .add(TeachercreatenoticeFileSelectionUpdated(
                                                                this.selectedFile));
                                                      }),
                                                ],
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  : SizedBox()
                            ],
                          ),
                        )
                      ],
                    ));
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
