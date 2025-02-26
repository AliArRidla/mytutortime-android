import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gallery_saver/gallery_saver.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:http/http.dart';
import 'package:mytutortime/screens/widgets/custom_loading.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';

class ImageSliderPage extends StatefulWidget {
  final List<dynamic> images;
  final int? initialPageIndex;
  const ImageSliderPage({required this.images, this.initialPageIndex, Key? key})
      : super(key: key);

  @override
  _ImageSliderPageState createState() => _ImageSliderPageState();
}

class _ImageSliderPageState extends State<ImageSliderPage> {
  List<String> imageList = [];
  int initialPage = 0;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    // print('reached slider page');
    // print(widget.images);

    // print('initial page is :');
    // print(widget.initialPageIndex);

    for (dynamic imageItem in widget.images) {
      imageList.add(imageItem['image_url']);
    }

    if (widget.initialPageIndex != null) {
      this.initialPage = widget.initialPageIndex!;
    }

    return Scaffold(
      backgroundColor: Color(0xFF303030),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            TutorTimeIcons.icons_arrow_left,
            size: 2.5 * SizeConfig.textMultiplier,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Color(0xFF303030),
        elevation: 0.0,
        // actions: [
        //    IconButton(
        //     color: Color(0xFFEC1C24),
        //     icon:  Icon(TutorTimeIcons.icons_download),
        //       onPressed: () async{
        //         GallerySaver.saveImage(widget.imageUrl!,albumName: 'MyTutorTime').then((value){
        //         //  CustomSnackBar.success(message: 'Photo saved');
        //           CustomSnackbarError.showErrorSnackbar(context, 'Photo saved');
        //         });
        //       },
        //     ),
        // ],
      ),
      body: CarouselSlider(
        options: CarouselOptions(
            height: MediaQuery.of(context).size.height,
            viewportFraction: 0.9,
            enableInfiniteScroll: false,
            enlargeCenterPage: true,
            initialPage: initialPage),
        items: imageList.map((i) {
          int indx = imageList.indexOf(i);
          return Builder(
            builder: (BuildContext context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                        child: Container(
                      child: Text(
                        '${indx + 1} / ${imageList.length}',
                        style: TextStyle(color: Colors.white),
                      ),
                    )),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.7,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(color: Colors.transparent),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        child: Image.network(
                          i.toString(),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Container(
                      // color: Colors.amber,
                      width: MediaQuery.of(context).size.width,
                      height: 10 * SizeConfig.heightMultiplier,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        // crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            children: [
                              IconButton(
                                color: Colors.white,
                                icon: Icon(TutorTimeIcons.icons_share),
                                onPressed: () async {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        backgroundColor: Colors.transparent,
                                        // title: new Text("Alert!!"),
                                        content: customLoading(),
                                      );
                                    },
                                  );
                                  final uri = Uri.parse(i.toString());
                                  Client httpClient = Client();
                                  var resp = await httpClient.get(uri);
                                  var bytes = resp.bodyBytes;

                                  var temp = await getTemporaryDirectory();
                                  var path = '${temp.path}/image.jpg';

                                  if (File(path).existsSync()) {
                                    // print('file exists!');
                                  } else {
                                    // print('file doesnt exist');
                                  }
                                  Navigator.of(context).pop();

                                  File(path).writeAsBytesSync(bytes);
                                  // Share.shareFiles([path],text: 'Share Image');
                                  //                 var l = 0.0;
                                  // var t = 1100.0;
                                  await Share.shareFiles(
                                    [path],
                                    sharePositionOrigin: Rect.fromLTWH(
                                        50, 50, 20, size.height - 100),
                                  );

                                  // File('/data/user/0/hk.com.mytutortime.mtt/cache/image.jpg').delete();
                                  await File('${temp.path}/image.jpg').delete();
                                },
                              )
                            ],
                          ),
                          Column(
                            children: [
                              IconButton(
                                color: Colors.white,
                                icon: Icon(TutorTimeIcons.icons_download),
                                onPressed: () async {
                                  GallerySaver.saveImage(i.toString(),
                                          albumName: 'MyTutorTime')
                                      .then((value) {
                                    //  CustomSnackBar.success(message: 'Photo saved');
                                    CustomSnackbarError.showErrorSnackbar(
                                        context, 'action_responses.photo_saved'.tr());
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
