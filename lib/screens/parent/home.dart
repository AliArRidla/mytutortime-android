import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mytutortime/blocs/parentBlocs/activityFeed/parentactivityfeed_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/repositories/preferences_repository.dart';
import 'package:mytutortime/screens/common-layouts/account_setting.dart';
import 'package:mytutortime/screens/parent/activity_feed_photo_detail.dart';
import 'package:mytutortime/screens/parent/drawer_menu.dart';
import 'package:mytutortime/screens/parent/locale_bloc.dart';
import 'package:mytutortime/screens/widgets/custom_loading.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:path_provider/path_provider.dart';
// import 'package:timeago/timeagso.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:share_plus/share_plus.dart';
// import 'package:image_downloader/image_downloader.dart';
import 'package:gallery_saver/gallery_saver.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
// import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:http/http.dart' show Client;

class ParentHome extends StatefulWidget {
  // GlobalKey<ScaffoldState> scaffoldKey;

  // ParentHome({Key key, this.scaffoldKey}) : super(key: key);
  @override
  _ParentHomeState createState() => _ParentHomeState();

  // ParentHome(this.scaffoldKey);
  // ParentHome(this.scaffoldKey, {Key key})
  //     : super(key: key); //add also..example this.abc,this...
}

class _ParentHomeState extends State<ParentHome> {
  ParentRepository _parentRepository = ParentRepository();
  PreferencesRepository _preferencesRepository = PreferencesRepository();
  AuthenticationRepository authenticationRepository =
      AuthenticationRepository();
  List<dynamic> activityFeeds = [];
  List<int> downloadingImage = [];

  @override
  Widget build(BuildContext context) {
    // authenticationRepository.updateLanguange('en');
    final Size size = MediaQuery.of(context).size;
    // // print(context.locale.languageCode);
    return BlocConsumer<PreferencesBloc, PreferencesState>(
      listener: (context, state) {
        // print("from home " + context.locale.toString());
      },
      builder: (context, state) {
        EasyLocalization.of(context)!.setLocale(
            Locale(context.locale.languageCode, context.locale.countryCode));
        return Scaffold(
          // key: widget.scaffoldKey,
          // endDrawer: DrawerMenu(),
          backgroundColor: Color(0XFFFFFFFF),
          appBar: AppBar(
            iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
            backgroundColor: Color(0XFFFFFFFF),
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colors
                    .transparent, // Mengatur warna ikon menjadi transparan
              ),
              onPressed: () {
                // Logika ketika tombol leading ditekan
                Navigator.pop(context);
              },
            ),
            // toolbarHeight: 5 * SizeConfig.heightMultiplier,
            title: Text(
              'parent_home_page.title'.tr(),
              style: CustomTextStyle.appBarTitleBlack(context),
              // style: TextStyle(
              //     color: Color(0XFF303030),
              //     fontSize: 2.0 * SizeConfig.textMultiplier,
              //     fontWeight: FontWeight.bold),
            ),
          ),
          body: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    ParentactivityfeedBloc(parentRepository: _parentRepository)
                      ..add(InitialEvent()),
              ),
              // BlocProvider(
              //   create: (_) => PreferencesBloc(
              //       preferencesRepository: _preferencesRepository),
              // ),
            ],
            child: BlocBuilder<ParentactivityfeedBloc, ParentactivityfeedState>(
              builder: (context, state) {
                if (state is ParentactivityfeedLoaded) {
                  this.activityFeeds = state.feedList;
                  return RefreshIndicator(
                    color: Color(0xFFEC1C24),
                    onRefresh: () async {
                      // // print('refreshing page');
                      // return false;
                      BlocProvider.of<ParentactivityfeedBloc>(context)
                        ..add(InitialEvent());
                    },
                    child: ListView.separated(
                        physics: BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        cacheExtent: 500,
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                border: Border(
                                    top: BorderSide(
                                        width: 1.0, color: Color(0XFFE8E8E8)))),
                          );
                        },
                        itemCount: this.activityFeeds.length,
                        itemBuilder: (context, i) {
                          int reverseIndex = this.activityFeeds.length - 1 - i;
                          List<dynamic> tags = [];
                          if (this.activityFeeds[reverseIndex]['tags'] !=
                              null) {
                            tags.add(this.activityFeeds[reverseIndex]['tags']);
                          }
                          if (this.activityFeeds.length > 0) {
                            return Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Container(
                                //  height: 200,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ActivityFeedPhotoDetail(
                                                      imageUrl:
                                                          this.activityFeeds[
                                                                  reverseIndex]
                                                              ['image_url'])),
                                        );
                                      },
                                      child: Container(
                                        height:
                                            32 * SizeConfig.heightMultiplier,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: Image.network(
                                            this.activityFeeds[reverseIndex]
                                                ['image_url'],
                                            fit: BoxFit.cover,
                                            width: MediaQuery.of(context)
                                                .size
                                                .width,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 1 * SizeConfig.heightMultiplier,
                                    ),
                                    // Text(tags.length.toString()),
                                    tags.length > 1
                                        ? ClipRRect(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(2.0)),
                                            child: Container(
                                              color: Color(0xFFD69FD1),
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(3.0),
                                                  child: Text(
                                                    tags
                                                        .toString()
                                                        .toUpperCase()
                                                        .replaceAll('[', '')
                                                        .replaceAll(']', ''),
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFFFFFFFF),
                                                        fontSize: 1.3 *
                                                            SizeConfig
                                                                .textMultiplier),
                                                  )),
                                            ),
                                          )
                                        : SizedBox(),
                                    SizedBox(
                                      height: 1 * SizeConfig.heightMultiplier,
                                    ),
                                    Container(
                                      child: Text(
                                        this.activityFeeds[reverseIndex]
                                            ['description'],
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Container(
                                      // color: Colors.red,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Text(
                                                timeago.format(DateTime.parse(
                                                    this.activityFeeds[
                                                            reverseIndex]
                                                        ['created_at'])),
                                                style:
                                                    CustomTextStyle.silentText(
                                                        context),
                                              )
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Row(
                                                children: [
                                                  // this.downloadingImage.contains(i) ? SizedBox(
                                                  //   width: 10.0,
                                                  //   height: 10.0,
                                                  //   child: CircularProgressIndicator(
                                                  //       color: Color(0XFFEC1C24),
                                                  //     ),
                                                  // ) :
                                                  IconButton(
                                                    color: Color(0xFFEC1C24),
                                                    icon: Icon(TutorTimeIcons
                                                        .icons_download),
                                                    onPressed: () async {
                                                      // setState(() {
                                                      //   this.downloadingImage.add(i);
                                                      // });

                                                      // Future.delayed(Duration(seconds: 6));
                                                      // await ImageDownloader.downloadImage(this.activityFeeds[i]['image_url']);
                                                      GallerySaver.saveImage(
                                                              this.activityFeeds[
                                                                      reverseIndex]
                                                                  ['image_url'],
                                                              albumName:
                                                                  'MyTutorTime')
                                                          .then((value) {
                                                        //  CustomSnackBar.success(message: 'Photo saved');
                                                        CustomSnackbarError
                                                            .showErrorSnackbar(
                                                                context,
                                                                'action_responses.photo_saved'
                                                                    .tr());

                                                        //  setState(() {
                                                        //   this.downloadingImage.remove(i);
                                                        //  });
                                                      });
                                                    },
                                                  ),
                                                  IconButton(
                                                    color: Color(0xFFEC1C24),
                                                    icon: Icon(TutorTimeIcons
                                                        .icons_share),
                                                    onPressed: () async {
                                                      showDialog(
                                                        // barrierColor: Colors.white,

                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
                                                          return AlertDialog(
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            // title: new Text("Alert!!"),
                                                            content:
                                                                customLoading(),
                                                          );
                                                        },
                                                      );
                                                      final uri = Uri.parse(
                                                          this.activityFeeds[
                                                                  reverseIndex]
                                                              ['image_url']);
                                                      Client httpClient =
                                                          Client();
                                                      var resp =
                                                          await httpClient
                                                              .get(uri);
                                                      var bytes =
                                                          resp.bodyBytes;

                                                      var temp =
                                                          await getTemporaryDirectory();
                                                      var path =
                                                          '//${temp.path}/image.jpg';

                                                      if (File(path)
                                                          .existsSync()) {
                                                        // print('file exists!');
                                                      } else {
                                                        // print(
                                                        // 'file doesnt exist');
                                                      }
                                                      Navigator.of(context)
                                                          .pop();

                                                      File(path)
                                                          .writeAsBytesSync(
                                                              bytes);
                                                      // var l = 0.0;
                                                      // var t = 1100.0;
                                                      // Share.shareFiles([path],text: 'Share Image');
                                                      await Share.shareFiles(
                                                        [path],
                                                        // sharePositionOrigin:
                                                        //     Rect.fromLTWH(
                                                        //         l,
                                                        //         t,
                                                        //         size.width - l,
                                                        //         size.height - t),
                                                        // sharePositionOrigin:
                                                        //     Rect.fromLTWH(
                                                        //         size.width / 1.5,
                                                        //         size.height,
                                                        //         size.width / 2,
                                                        //         size.height),
                                                        sharePositionOrigin:
                                                            Rect.fromLTWH(
                                                                50,
                                                                50,
                                                                20,
                                                                size.height -
                                                                    100),
                                                      );

                                                      // print(path);
                                                      // File('/data/user/0/hk.com.mytutortime.mtt/cache/image.jpg').delete();
                                                      await File(
                                                              '${temp.path}/image.jpg')
                                                          .delete();
                                                    },
                                                  )
                                                ],
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return Container(
                              child: Text('No Feeds Found'),
                            );
                          }
                        }),
                  );
                }

                return customLoading();
              },
            ),
          ),
        );
      },
    );
  }
}
