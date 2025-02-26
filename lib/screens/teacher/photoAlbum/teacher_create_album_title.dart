import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/createAlbumTitle/teachercreatealbumtitle_bloc.dart';
// import 'package:mytutortime/blocs/teacherBlocs/createAlbumTitle/teachercreatealbumtitle_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_create_album_cover.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:multi_image_picker2/multi_image_picker2.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:images_picker/images_picker.dart';
// import 'package:image_pickers/image_pickers.dart';

class TeacherCreateAlbumtitle extends StatefulWidget {
  const TeacherCreateAlbumtitle({Key? key}) : super(key: key);

  @override
  _TeacherCreateAlbumtitleState createState() =>
      _TeacherCreateAlbumtitleState();
}

class _TeacherCreateAlbumtitleState extends State<TeacherCreateAlbumtitle> {
  String albumTitle = '';
  bool nextButton = false;
  bool imageSelected = false;
  List<String> finalImageBase64List = [];
  List<String> finalImagePathList = [];
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    void selectImage(AlbumlistingBloc theParentBloc, theBloc, source) async {
      this.finalImageBase64List = [];
      this.finalImagePathList = [];

      // List<Media>? selectedImages = await ImagesPicker.pick(
      //   count: 20,
      //   pickType: PickType.image,
      //   quality: null,
      //   maxSize: null,
      // );

      List<XFile>? selectedImages = await _picker.pickMultiImage(
                    maxWidth: null,
                    maxHeight: null,
                    imageQuality: null,                     
      );

      // List<Media> selectedImages = await ImagePickers.pickerPaths(
      //   galleryMode: GalleryMode.image,
      //   selectCount: 50,
      //   showGif: false,
      //   showCamera: true,
      //   // compressSize: 500,
      //   // uiConfig: UIConfig(uiThemeColor: Color(0xffff0f50)),
      //   // cropConfig: CropConfig(
      //   //   enableCrop: false,
      //   //   width: 2,
      //   //   height: 1,
      //   // ),
      // );

      print('this is a test line');
      // print(selectedImages!.first.name);
      for (var i = 0; i < selectedImages!.length; i++) {
        print(selectedImages!.elementAt(i).name);
      }
      if (selectedImages != null) {
        if (selectedImages.length > 0) {
          selectedImages.forEach((img) {
            List<int> imageBytes = File(img.path!).readAsBytesSync();
            String baseimage = base64Encode(imageBytes);

            int imageSizeBytes = baseimage.length;
            double imageSizeMB = imageSizeBytes / (1024 * 1024);
            // print('ukuran ' + img.size.toString());
            // print(
            //     'Ukuran gambar ${img.path}: ${imageSizeBytes} bytes (${imageSizeMB.toStringAsFixed(2)} MB)');

            finalImageBase64List.add(baseimage);
            finalImagePathList.add(img.path!);
          });
          Navigator.of(context).push(MaterialPageRoute<TeacherCreateAlbumCover>(
              builder: (_) => BlocProvider.value(
                  value: theParentBloc,
                  child: TeacherCreateAlbumCover(
                    albumTitle: this.albumTitle,
                    finalImageBase64List: this.finalImageBase64List,
                    finalImagePathList: this.finalImagePathList,
                  ))));
        } else {
          // print('no images selected >>>>>>>>>>>>');
          CustomSnackbarError.showErrorSnackbar(context, "No images selected");
        }
      } else {
        // print('no images selected <><><<<><><>');
        CustomSnackbarError.showErrorSnackbar(context, "No images selected");
      }
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TeachercreatealbumtitleBloc(),
        ),
        BlocProvider.value(value: BlocProvider.of<AlbumlistingBloc>(context))
      ],
      child: BlocListener<TeachercreatealbumtitleBloc,
          TeachercreatealbumtitleState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is TeachercreatealbumtitleUpdated) {
            if (state.albumtitle.length > 0) {
              this.albumTitle = state.albumtitle;
              this.nextButton = true;
            } else {
              this.nextButton = false;
            }
          }
        },
        child: BlocBuilder<TeachercreatealbumtitleBloc,
            TeachercreatealbumtitleState>(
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
                    'teacher_photo_album_flow.create_album_title_page_title'
                        .tr(),
                    // style: TextStyle(
                    //     color: Color(0XFF303030),
                    //     fontSize: 2.0 * SizeConfig.textMultiplier,
                    //     fontWeight: FontWeight.bold),
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButtonAnimator: null,
                floatingActionButton: nextButton
                    ? SizedBox(
                        height: 5.5 * SizeConfig.heightMultiplier,
                        width: 70 * SizeConfig.widthMultiplier,
                        child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color(0XFF0071BB))),
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //       builder: (context) => TeacherCreateAlbumtitle()),
                              //       // builder: (context) => UpdateAccountSuccessful()),
                              // );
                              if (albumTitle.length > 0) {
                                selectImage(
                                    BlocProvider.of<AlbumlistingBloc>(context),
                                    BlocProvider.of<
                                        TeachercreatealbumtitleBloc>(context),
                                    'gallery');
                              }
                            },
                            child: Text(
                              'teacher_photo_album_flow.next_btn'.tr(),
                              style: CustomTextStyle.floatingActionButtonText(
                                  context),
                            )),
                      )
                    : null,
                body: BlocBuilder<TeachercreatealbumtitleBloc,
                    TeachercreatealbumtitleState>(
                  builder: (context, state) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 20.0 * SizeConfig.heightMultiplier,
                        ),
                        Container(
                          // height: 6.0 * SizeConfig.heightMultiplier,
                          child: Center(
                            child: TextFormField(
                              // height: 10.0 ,
                              textAlignVertical: TextAlignVertical.center,
                              textAlign: TextAlign.center,
                              textCapitalization: TextCapitalization.sentences,
                              showCursor: true,
                              cursorColor: Color(0XFFEC1C24),
                              maxLines: null,
                              inputFormatters: [
                                new LengthLimitingTextInputFormatter(60)
                              ],
                              // cursorHeight: 4.5 * SizeConfig.heightMultiplier,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.only(left: 2.0, right: 2.0),
                                hintText:
                                    'teacher_photo_album_flow.enter_title'.tr(),
                                hintStyle: CustomTextStyle.largePlaceholderText(
                                    context),
                                // hintMaxLines: 1
                              ),
                              style: CustomTextStyle.largeInputText(context),
                              onChanged: (value) {
                                // if (value.length > 0) {
                                BlocProvider.of<TeachercreatealbumtitleBloc>(
                                    context)
                                  ..add(TeachercreatealbumtitleChanged(value));
                                // }
                              },
                            ),
                          ),
                        )
                      ],
                      // child: Text('Photo album listing page'),
                    );
                  },
                ));
          },
        ),
      ),
    );
  }
}
