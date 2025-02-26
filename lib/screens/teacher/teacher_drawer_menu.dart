import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/accountsettings/accountsettings_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/bottomNavigation/teacherbottomnavigation_bloc.dart';
import 'package:mytutortime/blocs/teacherHome/teacherhome_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/screens/common-layouts/account_setting.dart';
import 'package:mytutortime/screens/common-layouts/update_account_successful.dart';
import 'package:mytutortime/screens/teacher/noticeBoard/notice_board_listing.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_photo_album.dart';
import 'package:mytutortime/screens/teacher/teacher_home.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

import '../../repositories/teacher_repository.dart';

class TeacherDrawerMenu extends StatefulWidget {
  // final bool isFromShortcut;
  final String pageToOpen;

  TeacherDrawerMenu(this.pageToOpen) : super();
  @override
  _TeacherDrawerMenuState createState() => _TeacherDrawerMenuState();
}

class _TeacherDrawerMenuState extends State<TeacherDrawerMenu> {
  TeacherRepository _teacherRepository = TeacherRepository();
  var myHome;
// void openAlbumPage(){
//      Navigator.push(context,MaterialPageRoute(builder: (context) => TeacherPhotoAlbum()));
// }

  // Future<void> _pullToRefresh(teacherhomeBloc) async {
  //   // print('pull to refresh is pressed');
  //   await teacherhomeBloc
  //     ..add(RefreshClassList());
  // }

// final homeBloc = BlocProvider.of(TeacherhomeBloc(teacherRepository: _teacherRepository));
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // print('drawer initstate is being triggered');

    // print('the page to open is');
    // print(widget.pageToOpen);

    // // print()

    // print('TeacherbottomnavigationBloc state is');
    // // print(BlocProvider.of<TeacherbottomnavigationBloc>(context).state);
  }

  @override
  Widget build(BuildContext context) {
    //  if(widget.pageToOpen == "album"){
    //   this.openAlbumPage();
    // }
    // Future<void> _pullToRefresh(teacherhomeBloc) async {
    //   // print('pull to refresh is pressed');
    //   await teacherhomeBloc
    //     ..add(RefreshClassList());
    // }

    return Container(
      // width: double.infinity,
      // width: MediaQuery.of(context).size.width * 0.75,
      width: MediaQuery.of(context).size.width,
      // width: MediaQuery.of(context).size.width * 0.65,
      child: Drawer(
        backgroundColor: Colors.white,
        child: Stack(
          children: [
            Column(
              children: [
                Flexible(
                  child: ListView(
                    // Important: Remove any padding from the ListView.
                    padding: EdgeInsets.zero,
                    children: ListTile.divideTiles(context: context, tiles: [
                      // DrawerHeader(
                      //   child: Text('Drawer Header'),
                      //   decoration: BoxDecoration(
                      //     color: Colors.blue,
                      //   ),
                      // ),

                      // Container(
                      //   child: ClipPath(
                      //     clipper: CustomShape(),
                      //     child: Container(
                      //       decoration: BoxDecoration(
                      //           image: DecorationImage(
                      //               image:
                      //                   AssetImage("assets/images/TopBackgroundRed.png"),
                      //               fit: BoxFit.cover)),
                      //       width: double.infinity,
                      //       height: 30.0 * SizeConfig.heightMultiplier,
                      //       // color: Color(0XFFEC1C24),
                      //       child: Column(
                      //         mainAxisSize: MainAxisSize.max,
                      //         children: [
                      //           SizedBox(
                      //             height: 20.0,
                      //           ),
                      //           Row(
                      //             crossAxisAlignment: CrossAxisAlignment.center,
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               Container(
                      //                   color: Colors.blue, height: 40.0, width: 40.0),
                      //               Container(
                      //                   color: Colors.yellow, height: 40.0, width: 40.0),
                      //               Container(
                      //                   color: Colors.green, height: 40.0, width: 40.0),
                      //             ],
                      //           ),
                      //         ],
                      //       ),

                      //       // child: Center(
                      //       //   child: Container(
                      //       //     width: 40.0 * SizeConfig.widthMultiplier,
                      //       //     child: Text(
                      //       //       'parent_attendance_page.title'.tr(),
                      //       //       textAlign: TextAlign.center,
                      //       //       style: TextStyle(
                      //       //         color: Color(0XFFFFFFFF),
                      //       //         fontSize: 2.5 * SizeConfig.textMultiplier,
                      //       //         fontWeight: FontWeight.bold,
                      //       //       ),
                      //       //     ),
                      //       //   ),
                      //       // ),
                      //     ),
                      //   ),
                      // ),

                      //  "attendance": "Attendance",
                      //     "activity_feed": "Activity Feed",
                      //     "photo_album": "Photo Album",
                      //     "notice_board": "Notice Board",
                      //     "calendar": "Calendar",
                      //     "messenger": "Messenger",
                      //     "settings": "Account Settings"
                      SizedBox(
                        height: 2 * SizeConfig.heightMultiplier,
                      ),
                      ListTile(
                        trailing: Icon(TutorTimeIcons.icons_close),
                        onTap: () async {
                          BlocProvider.of<PreferencesBloc>(context)
                              .add(InitialEventPref());
                          Navigator.of(context).pop();
                          BlocProvider.of<TeacherhomeBloc>(context)
                            ..add(RefreshClassListGo());
                        },
                      ),
                      // ListTile(
                      //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                      //   title: Text('drawer_menu_items.attendance'.tr(),style: CustomTextStyle.drawerMenuText(context),),
                      //   onTap: () {
                      //     // Update the state of the app.
                      //     // ...
                      //     // print('attendance clicked');
                      //   },
                      // ),
                      // ListTile(
                      //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                      //   title: Text('drawer_menu_items.activity_feed'.tr(),style: CustomTextStyle.drawerMenuText(context),),
                      //   onTap: () {
                      //     // print('attendance clicked');
                      //   },
                      // ),
                      ListTile(
                        contentPadding: EdgeInsets.only(
                            left: 8 * SizeConfig.widthMultiplier),
                        title: Text(
                          'drawer_menu_items.photo_album'.tr(),
                          style: CustomTextStyle.drawerMenuText(context),
                        ),
                        onTap: () {
                          // Update the state of the app.
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => TeacherPhotoAlbum()),
                            // builder: (context) => UpdateAccountSuccessful()),
                          );
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.only(
                            left: 8 * SizeConfig.widthMultiplier),
                        title: Text(
                          'drawer_menu_items.notice_board'.tr(),
                          style: CustomTextStyle.drawerMenuText(context),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    TeacherNoticeBoardListing()),
                            // builder: (context) => UpdateAccountSuccessful()),
                          );
                        },
                      ),

                      // ListTile(
                      //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                      //   title: Text('drawer_menu_items.calendar'.tr(),style: CustomTextStyle.drawerMenuText(context),),
                      //   onTap: () {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //           builder: (context) => AccountSetting()),
                      //           // builder: (context) => UpdateAccountSuccessful()),
                      //     );
                      //   },
                      // ),
                      // ListTile(
                      //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                      //   title: Text('drawer_menu_items.messenger'.tr(),style: CustomTextStyle.drawerMenuText(context),),
                      //   onTap: () {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //           builder: (context) => AccountSetting()),
                      //           // builder: (context) => UpdateAccountSuccessful()),
                      //     );
                      //   },
                      // ),
                      ListTile(
                        contentPadding: EdgeInsets.only(
                            left: 8 * SizeConfig.widthMultiplier),
                        title: Text(
                          'drawer_menu_items.settings'.tr(),
                          style: CustomTextStyle.drawerMenuText(context),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AccountSetting()),
                            // builder: (context) => UpdateAccountSuccessful()),
                          );
                        },
                      ),
                    ]).toList(),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 5.0,
              child: Container(
                padding: EdgeInsets.all(20.0),
                alignment: Alignment.centerLeft,
                width: 60 * SizeConfig.widthMultiplier,
                // height: 15 * SizeConfig.heightMultiplier,
                child: Image.asset(
                  "assets/images/TTxFS.png",
                  // width: 2 * SizeConfig.widthMultiplier,
                  // height: 5 * SizeConfig.heightMultiplier,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CustomShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width / 2, height, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}
