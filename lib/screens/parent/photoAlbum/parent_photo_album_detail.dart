import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery_saver/gallery_saver.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:mytutortime/blocs/parentBlocs/photoAlbumBlocs/photoAlbumDetail/parentphotoalbumdetail_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/common-layouts/image_detail_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mytutortime/screens/common-layouts/image_slider.dart';
import 'package:mytutortime/screens/widgets/custom_loading.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ParentPhotoAlbumDetail extends StatefulWidget {
  final Map<dynamic, dynamic>? album;

  const ParentPhotoAlbumDetail({this.album, Key? key}) : super(key: key);

  @override
  _ParentPhotoAlbumDetailState createState() => _ParentPhotoAlbumDetailState();
}

class _ParentPhotoAlbumDetailState extends State<ParentPhotoAlbumDetail> {
  ParentRepository _parentRepository = ParentRepository();
  bool selectionMode = false;
  List<String> selectedImages = [];



  @override
  Widget build(BuildContext context) {
    var students = [];
    students = widget.album!['students'] ?? [];
    final Size size = MediaQuery.of(context).size;
    var parseDate = new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
        .parse(widget.album!['created_at']);
    var inputDate = DateTime.parse(parseDate.toString());

    var outputFormat = DateFormat('d MMM y');
    var outputDate = outputFormat.format(inputDate);
    // // print(outputDate)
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

    return BlocProvider(
      create: (context) =>
          ParentphotoalbumdetailBloc(parentRepository: _parentRepository),
      child:
          BlocListener<ParentphotoalbumdetailBloc, ParentphotoalbumdetailState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParentphotoalbumdetailSelectionModeDeactivated) {
            this.selectedImages = [];
            this.selectionMode = false;
          }

          if (state is ParentphotoalbumdetailSelectionModeActivated) {
            this.selectionMode = true;
          }

          if (state is ParentphotoalbumdetailSelectionUpdated) {
            this.selectedImages = state.updatedSelectedImages;
          }
        },
        child: BlocBuilder<ParentphotoalbumdetailBloc,
            ParentphotoalbumdetailState>(
          builder: (context, state) {
            return Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                  backgroundColor: Color(0XFFFFFFFF),
                  leading: IconButton(
                    icon: Icon(Icons.chevron_left_sharp),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  elevation: 0.0,
                  centerTitle: true,
                  title: Text(
                    'parent_photo_album_flow.page_title'.tr(),
                    // style: TextStyle(
                    //     color: Color(0XFF303030),
                    //     fontSize: 2.0 * SizeConfig.textMultiplier,
                    //     fontWeight: FontWeight.bold),
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        // BlocProvider.of<TeacherattendanceclassBloc>(context)
                        //     .add(CancelSelectionMode(studentDataList));
                        // // print('cancel button is pressed!');
                        // // print('select clicked');
                        // Navigator.of(context).remo
                        // Navigator.of(context).popUntil((route) => route.isFirst);
                        // Navigator.of(context).pushAndRemoveUntil(
                        //     MaterialPageRoute(builder: (c) => TeacherAttendance()),
                        //     (route) => false);
                        if (this.selectionMode == true) {
                          // this.selectedImages = [];

                          BlocProvider.of<ParentphotoalbumdetailBloc>(context)
                            ..add(ParentphotoalbumdetailSelectionModeOff());
                        } else {
                          BlocProvider.of<ParentphotoalbumdetailBloc>(context)
                            ..add(ParentphotoalbumdetailSelectionModeOn());
                        }
                      },
                      child: selectionMode == true
                          ? Text('actions.cancel',
                                  style: CustomTextStyle.silentText(context))
                              .tr()
                          : Text('actions.select',
                                  style: CustomTextStyle.silentText(context))
                              .tr(),
                    )
                  ],
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButtonAnimator: null,
                floatingActionButton: this.selectedImages.length > 0
                    ? Container(
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  width: 1.0, color: Color(0xFFE8E8E8))),
                          // boxShadow: [
                          //   BoxShadow(color: Colors.green, spreadRadius: 3),
                          // ],
                        ),
                        height: 10 * SizeConfig.heightMultiplier,
                        // color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  IconButton(
                                      color: Color(0XFFEC1C24),
                                      icon: Icon(TutorTimeIcons.icons_share),
                                      onPressed: () async {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              backgroundColor:
                                                  Colors.transparent,
                                              // title: new Text("Alert!!"),
                                              content: customLoading(),
                                            );
                                          },
                                        );

                                        int countImageIndex = 0;
                                        bool allFilesExists = true;
                                        List<String> filePaths = [];

                                        for (final imageUrl in selectedImages) {
                                          final uri = Uri.parse(imageUrl);
                                          Client httpClient = Client();
                                          var resp = await httpClient.get(uri);
                                          var bytes = resp.bodyBytes;

                                          var temp =
                                              await getTemporaryDirectory();
                                          var path = '${temp.path}/image' +
                                              countImageIndex.toString() +
                                              '.jpg';

                                          File(path).writeAsBytesSync(bytes);

                                          if (!File(path).existsSync()) {
                                            // print('file doesnt exist');
                                            allFilesExists = false;
                                          } else {
                                            filePaths.add(path);
                                          }
                                          countImageIndex++;
                                        }

                                        if (allFilesExists == false) {
                                          CustomSnackbarError.showErrorSnackbar(
                                              context,
                                              'Error saving file to temp folder');
                                          Navigator.of(context).pop();
                                        } else {
                                          Navigator.of(context).pop();
                                          // final box = context.findRenderObject() as RenderBox?;
                                          await Share.shareFiles(
                                            filePaths,
                                            // sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size
                                            // sharePositionOrigin: Rect.fromLTWH(
                                            //     0,
                                            //     0,
                                            //     size.width,
                                            //     size.height / 2),
                                            sharePositionOrigin: Rect.fromLTWH(
                                                50, 50, 20, size.height - 100),
                                          );

                                          //delete all the temporarily stored files
                                          for (final imgPath in filePaths) {
                                            await File(imgPath).delete();
                                          }

                                          BlocProvider.of<
                                                  ParentphotoalbumdetailBloc>(
                                              context)
                                            ..add(
                                                ParentphotoalbumdetailSelectionModeOff());
                                        }
                                        // Navigator.of(context).pop();

                                        // File(path).writeAsBytesSync(bytes);
                                        // // Share.shareFiles([path],text: 'Share Image');
                                        //   await Share.shareFiles([path]);

                                        // // print(path);
                                        // // print(path);
                                        // // File('/data/user/0/hk.com.mytutortime.mtt/cache/image.jpg').delete();
                                        // await File('${temp.path}/image.jpg').delete();

                                        // }
                                      })
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                      color: Color(0XFFEC1C24),
                                      icon: Icon(TutorTimeIcons.icons_download),
                                      onPressed: () async {
                                        //save images to album
                                        int downloadedImages = 0;
                                        // this.selectedImages.forEach((imageUrl) async {
                                        //     await GallerySaver.saveImage(imageUrl,albumName: 'MyTutorTime').then((success){
                                        //       if(success == true){
                                        //         downloadedImages++;
                                        //       }
                                        //    });
                                        // });

                                        for (final imageUrl in selectedImages) {
                                          await GallerySaver.saveImage(imageUrl,
                                                  albumName: 'MyTutorTime')
                                              .then((success) {
                                            if (success == true) {
                                              downloadedImages++;
                                            }
                                          });
                                        }

                                        if (downloadedImages > 0) {
                                          if (downloadedImages > 1) {
                                            String respMessage = downloadedImages
                                                    .toString() +
                                                'action_responses.photos_saved'
                                                    .tr();
                                            CustomSnackbarError
                                                .showErrorSnackbar(
                                                    context, respMessage);
                                            BlocProvider.of<
                                                    ParentphotoalbumdetailBloc>(
                                                context)
                                              ..add(
                                                  ParentphotoalbumdetailSelectionModeOff());
                                          } else {
                                            CustomSnackbarError.showErrorSnackbar(
                                                context,
                                                'action_responses.photo_saved'
                                                    .tr());
                                            BlocProvider.of<
                                                    ParentphotoalbumdetailBloc>(
                                                context)
                                              ..add(
                                                  ParentphotoalbumdetailSelectionModeOff());
                                          }
                                        }

                                        //  GallerySaver.saveImage(widget.imageUrl!,albumName: 'MyTutorTime').then((value){
                                        // //  CustomSnackBar.success(message: 'Photo saved');
                                        //   CustomSnackbarError.showErrorSnackbar(context, 'Photo saved');
                                        // });
                                      })
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    : null,
                body: Column(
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
                                style: CustomTextStyle.silentTextDateMultiline(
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
                              // i think we need give a limit here
                          itemBuilder: (BuildContext ctx, i) {
                            List<dynamic> albumImages =
                                widget.album!['album_images'].toList();
                           return GestureDetector(
                                onTap: () {
                                  if (this.selectionMode == true) {
                                    List<String> newSelectedImages = this.selectedImages;

                                    if (newSelectedImages.contains(albumImages[i]['image_url'])) {
                                      newSelectedImages.remove(albumImages[i]['image_url']);
                                    } else {
                                      newSelectedImages.add(albumImages[i]['image_url']);
                                    }

                                    BlocProvider.of<ParentphotoalbumdetailBloc>(context).add(
                                      ParentphotoalbumdetailUpdateSelection(newSelectedImages),
                                    );
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ImageSliderPage(
                                          images: albumImages,
                                          initialPageIndex: i,
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: Stack(
                                  children: [
                                    CachedNetworkImage(
                                      imageUrl: albumImages[i]['image_url'],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                                    this.selectedImages.contains(albumImages[i]['image_url'])
                                        ? Positioned(
                                            top: 0,
                                            left: 0,
                                            child: Container(
                                              height: MediaQuery.of(context).size.width,
                                              width: MediaQuery.of(context).size.height,
                                              color: Color.fromRGBO(0, 0, 0, 0.6),
                                            ),
                                          )
                                        : SizedBox(height: 0),
                                    this.selectedImages.contains(albumImages[i]['image_url'])
                                        ? Positioned(
                                            bottom: SizeConfig.heightMultiplier * 1,
                                            right: SizeConfig.widthMultiplier * 2,
                                            child: Icon(
                                              Icons.check,
                                              color: Colors.white,
                                            ),
                                          )
                                        : SizedBox(height: 0),
                                  ],
                                ),
                              ); }),
                                                  ))
                  ],
                ));
          },
        ),
      ),
    );
  }
}
