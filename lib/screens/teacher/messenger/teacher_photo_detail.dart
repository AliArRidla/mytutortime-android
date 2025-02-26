import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart';
import 'package:flutter/material.dart';
import 'package:gallery_saver/gallery_saver.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:mytutortime/screens/widgets/custom_loading.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class MessagePhotoDetail extends StatefulWidget {
  final String? imageUrl;
  const MessagePhotoDetail({this.imageUrl, Key? key}) : super(key: key);

  @override
  State<MessagePhotoDetail> createState() => _MessagePhotoDetailState();
}

class _MessagePhotoDetailState extends State<MessagePhotoDetail> {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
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
      ),
      body: Center(
        child: Container(
            width: MediaQuery.of(context).size.width,
            child: CachedNetworkImage(
              fit: BoxFit.fitWidth,
              imageUrl: widget.imageUrl!,
              placeholder: (context, url) => CircularProgressIndicator(),
              errorWidget: (context, url, error) => Icon(Icons.error),
            )),
      ),
      floatingActionButton: Container(
        height: 8 * SizeConfig.heightMultiplier,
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
                    final uri = Uri.parse(widget.imageUrl!);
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
                    // final box = context.findRenderObject() as RenderBox?;
                    // var l = 0.0;
                    // var t = 1100.0;

                    await Share.shareFiles(
                      [path],

                      // sharePositionOrigin: Rect.fromLTWH(size.width / -2.3,
                      //     size.width, size.width / 2, size.height / 2.3)
                      // sharePositionOrigin:
                      //     Rect.fromLTWH(l, t, size.width - l, size.height - t),
                      sharePositionOrigin:
                          Rect.fromLTWH(50, 50, 20, size.height - 100),
                    );

                    // print(path);
                    // print(path);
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
                    var linkImage = widget.imageUrl! + '.png';
                    GallerySaver.saveImage(linkImage, albumName: 'MyTutorTime')
                        .then((value) {
                      //  CustomSnackBar.success(message: 'Photo saved');
                      CustomSnackbarError.showErrorSnackbar(
                          context, 'action_responses.photo_saved'.tr());
                    });
                    // // print(linkImage);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
