import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumDetail/albumdetail_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
// import 'package:mytutortime/screens/common-layouts/alert_confirmation_dialog.dart';
// import 'package:mytutortime/screens/common-layouts/image_detail_page.dart';
import 'package:mytutortime/screens/common-layouts/image_slider.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class TeacherPhotoAlbumDetail extends StatefulWidget {
  final Map<dynamic, dynamic>? album;
  const TeacherPhotoAlbumDetail({this.album, Key? key}) : super(key: key);

  @override
  _TeacherPhotoAlbumDetailState createState() =>
      _TeacherPhotoAlbumDetailState();
}

class _TeacherPhotoAlbumDetailState extends State<TeacherPhotoAlbumDetail> {
  TeacherRepository _teacherRepository = TeacherRepository();

  @override
  Widget build(BuildContext context) {
    // print('AlbumlistingBloc detail page hashcode: ');
    // print(widget.album!['students']);
    var students = [];
    students = widget.album!['students'] ?? [];
    // print(identityHashCode(BlocProvider.of<AlbumlistingBloc>(context)));

    var parseDate = new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
        .parse(widget.album!['created_at']);
    var inputDate = DateTime.parse(parseDate.toString());

    var outputFormat = DateFormat('d MMM y');
    var outputDate = outputFormat.format(inputDate);
    // print(outputDate)
    // print(widget.album!['classes']);
    String classesString = 'teacher_photo_album_flow.class'.tr();
    int imageCount = widget.album!['album_images'].toList().length;
    if (widget.album!['classes'].length > 0) {
      // this.photoAlbums[i]['classes']!.forEach((class))
      // print('more than one class');
      List<dynamic> classes = widget.album!['classes'].toList();
      classes.asMap().forEach((key, theClass) {
        // print(theClass['class_code']);
        if (classes.length > key + 1) {
          classesString += theClass['class_code'] + ', ';
        } else {
          classesString += theClass['class_code'];
        }
      });
    }
    String dateClassAndImages = outputDate.toString() +
        " | " +
        classesString +
        " | " +
        imageCount.toString() +
        'teacher_photo_album_flow.photos'.tr();

    // print('the album detail page');
    // print(widget.album);

    void _deleteAlbum(parentBloc, theBloc, albumId) async {
      return showModalBottomSheet(
          context: context,
          builder: (context) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ListTile(
                  leading: new Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                  ),
                  title: new Text(
                      'teacher_photo_album_flow.delete_album_btn'.tr()),
                  onTap: () {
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
                            'teacher_photo_album_flow.delete_confirmation_text'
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
                                      'teacher_photo_album_flow.confirm_btn'
                                          .tr(),
                                      style: CustomTextStyle.alertButtonText(
                                          context),
                                      textAlign: TextAlign.center,
                                    ),
                                    onPressed: () {
                                      //  print('confirm to delete the labum btn pressed');
                                      print(albumId);
                                      // Navigator.of(context).pop();
                                      theBloc
                                        ..add(AlbumdetailEventDeleteAlbum(
                                            albumId));
                                    },
                                  ),
                                  TextButton(
                                      child: Text(
                                        'teacher_photo_album_flow.cancel_btn'
                                            .tr(),
                                        style: CustomTextStyle
                                            .alertCancelButtonText(context),
                                      ),
                                      onPressed: () {
                                        //  print('cancel btn pressed');
                                        Navigator.of(context).pop();
                                      }),
                                ])
                          ],
                        );
                      },
                    );
                  },
                ),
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
            );
          });
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<AlbumlistingBloc>(context),
        ),
        BlocProvider(
          create: (context) =>
              AlbumdetailBloc(teacherRepository: _teacherRepository),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AlbumdetailBloc, AlbumdetailState>(
            listener: (context, state) {
              // TODO: implement listener
              if (state is AlbumdetailDeleteFailed) {
                CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
              }

              if (state is AlbumdetailDeleteSuccessful) {
                CustomSnackbarError.showErrorSnackbar(context,
                    'teacher_photo_album_flow.deleted_successfully'.tr());
                int count = 0;
                Navigator.popUntil(context, (route) {
                  return count++ == 3;
                });
                BlocProvider.of<AlbumlistingBloc>(context)
                    .add(AlbumlistingEventInit());
              }
            },
          ),
          BlocListener<AlbumlistingBloc, AlbumlistingState>(
            listener: (context, state) {
              // TODO: implement listener
            },
          ),
        ],
        child: BlocBuilder<AlbumdetailBloc, AlbumdetailState>(
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(
                iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                backgroundColor: Color(0XFFFFFFFF),
                leading: IconButton(
                  icon: Icon(Icons.chevron_left_sharp),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                actions: [
                  TextButton(
                    child: Text(
                      'teacher_photo_album_flow.edit_btn'.tr(),
                      style: CustomTextStyle.silentText(context),
                    ),
                    onPressed: () {
                      // print('testing edit button');
                      _deleteAlbum(
                          BlocProvider.of<AlbumlistingBloc>(context),
                          BlocProvider.of<AlbumdetailBloc>(context),
                          widget.album!['id']);
                    },
                  )
                ],
                elevation: 0.0,
                centerTitle: true,
                title: Text(
                  'teacher_photo_album_flow.page_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
              ),
              backgroundColor: Colors.white,
              body: BlocBuilder<AlbumdetailBloc, AlbumdetailState>(
                builder: (context, state) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0, top: 25.0),
                        child: Container(
                          // height: 100.0,
                          // width: 100.0,
                          child: Text(
                            widget.album!['title'],
                            style: CustomTextStyle.pageSectionTitle(context),
                          ),
                        ),
                      ),
                      Padding(
                          padding: EdgeInsets.only(left: 25.0, top: 15.0),
                          child: Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                students.length > 0
                                    ? Container(
                                        alignment: Alignment.centerLeft,
                                        // padding: EdgeInsets.only(
                                        //   left: 5 *
                                        //       SizeConfig
                                        //           .widthMultiplier,
                                        // ),
                                        width: double.infinity,
                                        height:
                                            2.5 * SizeConfig.heightMultiplier,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemCount: students.length,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                right: 7,
                                              ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(2.0)),
                                                child: Container(
                                                  color: Color(0xFFD69FD1),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              3.0),
                                                      child: Text(
                                                        students[index].toString(),
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFFFFFFFF),
                                                            fontSize: 1.3 *
                                                                SizeConfig
                                                                    .textMultiplier),
                                                      )),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    : SizedBox(),
                                SizedBox(
                                  height: 2 * SizeConfig.heightMultiplier,
                                ),
                                Text(
                                  dateClassAndImages,
                                  style:
                                      CustomTextStyle.silentTextDateMultiline(
                                          context),
                                ),
                              ],
                            ),
                          )),
                      SizedBox(height: 3.0 * SizeConfig.heightMultiplier),
                      Expanded(
                          child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GridView.builder(
                            shrinkWrap: false,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisSpacing: 1 * SizeConfig.widthMultiplier,
                              mainAxisSpacing: 1 * SizeConfig.heightMultiplier,
                              crossAxisCount: 3,
                              childAspectRatio:
                                  MediaQuery.of(context).size.width /
                                      (MediaQuery.of(context).size.height / 2),
                            ),
                            itemCount:
                                widget.album!['album_images'].toList().length,
                            itemBuilder: (BuildContext ctx, i) {
                              List<dynamic> albumImages =
                                  widget.album!['album_images'].toList();
                              return GestureDetector(
                                  onTap: () {
                                    // ImageDetailPage
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //       builder: (context) => ImageDetailPage(
                                    //           imageUrl: albumImages[i]
                                    //                   ['image_url']
                                    //               .toString())),
                                    //   // builder: (context) => UpdateAccountSuccessful()),
                                    // );

                                    //navigate to slider detail page
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => ImageSliderPage(
                                                images: albumImages,
                                                initialPageIndex: i + 1,
                                              )),
                                      // builder: (context) => UpdateAccountSuccessful()),
                                    );
                                  },
                                  child: Container(
                                    child: Image.network(
                                      albumImages[i]['image_url'],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ));
                            }),
                      ))
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
