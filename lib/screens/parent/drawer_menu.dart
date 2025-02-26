// import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/calendarBlocs/calendarListing/parentcalendarlisting_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/messengerBlocs/MessageListing/parentmessagelist_bloc.dart';
import 'package:mytutortime/blocs/parentDrawerMenu/parentdrawermenu_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/screens/common-layouts/account_setting.dart';
// import 'package:mytutortime/screens/common-layouts/update_account_successful.dart';
import 'package:mytutortime/screens/parent/checkin_checkout_history.dart';
import 'package:mytutortime/screens/parent/event/parent_event_listing.dart';
import 'package:mytutortime/screens/parent/invoice/invoice_listing.dart';
import 'package:mytutortime/screens/parent/noticeboard/noticeboard_listing.dart';
import 'package:mytutortime/screens/parent/photoAlbum/parent_photo_album_listing.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:carousel_slider_plus/carousel_slider_plus.dart' as carousel_slider_plus;
import 'package:flutter/material.dart' hide CarouselController;

import '../../custom_text_styles.dart';

class DrawerMenu extends StatefulWidget {
  @override
  _DrawerMenuState createState() => _DrawerMenuState();
}

class _DrawerMenuState extends State<DrawerMenu> {
  AuthenticationRepository _authenticationRepository =
      AuthenticationRepository();
  List<Child> children = [];

  int _currentCarousellIndex = 0;
  final carousel_slider_plus.CarouselSliderController _controller = carousel_slider_plus.CarouselSliderController();
  // final carousel_slider.CarouselController _controllerSlider = carousel_slider.CarouselController();
  // final 

  //   return new List<Widget>.generate(children.length, (index) {
  //     if(index == 0){
  //       return Container(color: Colors.blue, height: 40.0, width: 40.0);
  //     }else if(index == 1){
  //       return Container(color: Colors.yellow, height: 40.0, width: 40.0);
  //     }else{
  //       return Container(color: Colors.green, height: 40.0, width: 40.0);
  //     }

  //   });
  // }

  Widget _generateFirstSlide() {
    List<Widget> rowWidgets = [];

    children.take(5).forEach((kid) => {
          rowWidgets.add(Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Container(
                    //batasi
                    margin: EdgeInsets.all(0 * SizeConfig.widthMultiplier),
                    // margin: EdgeInsets.all(0),
                    width: 20 * SizeConfig.widthMultiplier,
                    // width: SizeConfig.w,
                    height: 10 * SizeConfig.heightMultiplier,
                    child: ClipPath(
                      clipper: CustomImageClipper(),
                      // child: Image.network(
                      //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                      // ),
                      child: kid.gender == "m"
                          ? Image.asset(
                              "assets/images/boy-avatar.png",
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                            )
                          : Image.asset(
                              "assets/images/girl-avatar.png",
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                            ),
                    ),
                  ),
                  Positioned(
                      top: 0,
                      right: 3 * SizeConfig.widthMultiplier,
                      child: Container(
                        // color: Colors.white,
                        width: SizeConfig.widthMultiplier * 4,
                        height: SizeConfig.heightMultiplier * 4,
                        decoration: kid.status == "in"
                            ? BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 2.0))
                            : BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 2.0)
                                // borderRadius: BorderRadius.all(1.0)
                                ),
                      )),
                ],
              )
            ],
          ))
        });

    // return rowWidgets.toList();
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: rowWidgets.toList());
  }

  List<Widget> slides() {
    List<Widget> sliders = [];
    int ind = -1;

    while (ind < children.length) {
      // if(ind == 0){
      if (sliders.length < 1) {
        // sliders = _generateFirstSlide();
        Widget row = _generateFirstSlide();
        sliders.add(row);
        ind++;
      } else {
        // sliders.add()
        sliders.add(
          Row(mainAxisAlignment: MainAxisAlignment.start, children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Stack(
                  children: [
                    Container(
                      margin:
                          EdgeInsets.only(left: 6 * SizeConfig.widthMultiplier),
                      // padding: EdgeInsets.all(2.0),
                      width: 20 * SizeConfig.widthMultiplier,
                      height: 10 * SizeConfig.heightMultiplier,
                      child: ClipPath(
                        clipper: CustomImageClipper(),
                        // child: Image.network(
                        //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                        // ),
                        child: children[ind].gender == "m"
                            ? Image.asset(
                                "assets/images/boy-avatar.png",
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                              )
                            : Image.asset(
                                "assets/images/girl-avatar.png",
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                              ),
                      ),
                    ),
                    Positioned(
                        top: 0,
                        right: 3 * SizeConfig.widthMultiplier,
                        child: Container(
                          // color: Colors.white,
                          width: SizeConfig.widthMultiplier * 4,
                          height: SizeConfig.heightMultiplier * 4,
                          decoration: children[ind].status == "in"
                              ? BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 2.0))
                              : BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 2.0)
                                  // borderRadius: BorderRadius.all(1.0)
                                  ),
                        )),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 1 * SizeConfig.heightMultiplier,
                ),
                Text(
                  '${children[ind].firstName} ${children[ind].lastName}',
                  style: CustomTextStyle.titleSmallWhite(context),
                ),
                SizedBox(
                  height: 1 * SizeConfig.heightMultiplier,
                ),
                children[ind].status == "in"
                    ? Text(
                        'drawer_menu_items.checked_in'.tr(),
                        style: CustomTextStyle.subtitleSmallWhite(context),
                      )
                    : Text(
                        'drawer_menu_items.checked_out'.tr(),
                        style: CustomTextStyle.subtitleSmallWhite(context),
                        textAlign: TextAlign.left,
                      ),
              ],
            )
          ]),
        );
        ind++;
      }
    }

    return sliders;
  }

  List<Widget> customIndicators() {
    List<Widget> indicators = [];
    int ind = -1;
    int actualCount = 0;

    while (ind < children.length) {
      indicators.add(
        GestureDetector(
          onTap: () => _controller.animateToPage(actualCount),          
          child: Container(
            // color: Colors.yellow,
            width: 2 * SizeConfig.widthMultiplier,
            height: 5.0 * SizeConfig.heightMultiplier,
            margin: EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (Theme.of(context).brightness == Brightness.dark
                        ? Colors.blue
                        : Colors.white)
                    .withOpacity(
                        _currentCarousellIndex == actualCount ? 0.9 : 0.4)),
          ),
        ),
      );
      ind++;
      actualCount++;
    }

    return indicators;
  }

  Widget _generateSlides() {
    return carousel_slider_plus.CarouselSlider(
      options: carousel_slider_plus.CarouselOptions(
          reverse: false,
          viewportFraction: 1,
          enableInfiniteScroll: false,
          height: 10 * SizeConfig.heightMultiplier,
          onPageChanged: (index, reason) {
            setState(() {
              _currentCarousellIndex = index;
            });
          }),
      controller: _controller,
      items: slides(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        child: Drawer(
            backgroundColor: Colors.white,
            child: BlocProvider(
                // create: (context) => TeacherattendanceBloc(teacherRepository: _teacherRepository),
                create: (context) => ParentdrawermenuBloc(
                    authenticationRepository: _authenticationRepository)
                  ..add(Initial()),
                child:
                    BlocListener<ParentdrawermenuBloc, ParentdrawermenuState>(
                  listener: (context, state) {
                    // TODO: implement listener
                    if (state is ParentdrawermenuInitial) {
                      // print('the state is initial now ');
                    }

                    if (state is ParentdrawerLoadChildrenFailed) {
                      // print('the state is ParentdrawerLoadChildrenFailed');
                      CustomSnackbarError.showErrorSnackbar(
                          context, state.errorMsg);
                    }

                    if (state is ParentdraweChildrenLoaded) {
                      this.children = state.children;
                    }
                  },
                  child:
                      BlocBuilder<ParentdrawermenuBloc, ParentdrawermenuState>(
                          builder: (context, state) {
                    return Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              child: ClipPath(
                                clipper: CustomShape(),
                                child: Container(
                                  decoration: BoxDecoration(
                                      image: DecorationImage(
                                          image: AssetImage(
                                              "assets/images/TopBackgroundRed.png"),
                                          fit: BoxFit.cover)),
                                  width: double.infinity,
                                  height: 30.0 * SizeConfig.heightMultiplier,
                                  // color: Color(0XFFEC1C24),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    // crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        height:
                                            10.0 * SizeConfig.heightMultiplier,
                                      ),
                                      _generateSlides(),
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: customIndicators()),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8 * SizeConfig.heightMultiplier,
                              right: 2 * SizeConfig.widthMultiplier,
                              child: IconButton(
                                  onPressed: () => {
                                        // // print("kembaliiii"),
                                        BlocProvider.of<PreferencesBloc>(
                                                context)
                                            .add(InitialEventPref()),
                                        // BlocProvider.of<ParentmessagelistBloc>(
                                        //         context)
                                        //     .add(
                                        //         ParentmessagelistInitialEvent()),
                                        BlocProvider.of<
                                                    ParentcalendarlistingBloc>(
                                                context)
                                            .add(InitialCalendar()),
                                        Navigator.pop(context)
                                      },
                                  icon: Icon(
                                    Icons.close,
                                    size: 8 * SizeConfig.widthMultiplier,
                                    color: Colors.white,
                                  )),
                            ),
                          ],
                        ),
                        Flexible(
                          child: ListView(
                            // Important: Remove any padding from the ListView.
                            padding: EdgeInsets.zero,
                            // children: <Widget>[
                            children:
                                ListTile.divideTiles(context: context, tiles: [
                              // DrawerHeader(
                              //   child: Text('Drawer Header'),
                              //   decoration: BoxDecoration(
                              //     color: Colors.blue,
                              //   ),
                              // ),
                              //   ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Text('drawer_menu_items.activity_feed'.tr(),style: CustomTextStyle.drawerMenuText(context),),
                              //   onTap: () {
                              //     // print('attendance clicked');
                              //   },
                              // ),
                              // ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Text('Check-In / Out',style: CustomTextStyle.drawerMenuText(context),),
                              //   onTap: () {
                              //     // print('attendance clicked');
                              //   },
                              // ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.checked_in_out'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            CheckinCheckoutHistoryPage()),
                                  );
                                },
                              ),
                              // ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Text('Activity Feed',style: CustomTextStyle.drawerMenuText(context),),
                              //   onTap: () {
                              //     // print('attendance clicked');
                              //   },
                              // ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.photo_album'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  // print('attendance clicked');
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ParentPhotoAlbumListing()));
                                },
                              ),
                              // ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Text('Calendar',style: CustomTextStyle.drawerMenuText(context),),
                              //   onTap: () {
                              //     // print('attendance clicked');
                              //   },
                              // ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.notice_board'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  // // print('attendance clicked');

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ParentNoticeboardListing()));
                                },
                              ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.events'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  // // print('attendance clicked');
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ParentEventListing()));
                                },
                              ),
                              // ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Text('Messenger',style: CustomTextStyle.drawerMenuText(context),),
                              //   onTap: () {
                              //     // print('attendance clicked');
                              //   },
                              // ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.invoices'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  // print('Invoices clicked');

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            ParentInvoiceListing()),
                                  );
                                },
                              ),
                              ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: 8 * SizeConfig.widthMultiplier),
                                title: Text(
                                  'drawer_menu_items.settings'.tr(),
                                  style:
                                      CustomTextStyle.drawerMenuText(context),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        // builder: (context) => SignupPage()),
                                        builder: (context) => AccountSetting()),
                                    // builder: (context) => UpdateAccountSuccessful()),
                                    // builder: (context) => UpdateAccountSuccessful()),
                                  );
                                },
                              ),
                              Container(
                                // bottom: 5,
                                child: Container(
                                  padding:
                                      EdgeInsets.only(left: 25.0, top: 20.0),
                                  alignment: Alignment.centerLeft,
                                  width: 20 * SizeConfig.widthMultiplier,
                                  // height: 15 * SizeConfig.heightMultiplier,
                                  child: Image.asset(
                                    "assets/images/TTxFS.png",
                                    width: 50 * SizeConfig.widthMultiplier,
                                    // width: 2 * SizeConfig.widthMultiplier,
                                    // height: 5 * SizeConfig.heightMultiplier,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.center,
                                  ),
                                ),
                              )
                              // ListTile(
                              //   contentPadding: EdgeInsets.only(left: 8 * SizeConfig.widthMultiplier),
                              //   title: Container(
                              //     alignment: Alignment.centerLeft,
                              //     width: 2 * SizeConfig.widthMultiplier,
                              //     height: 5 * SizeConfig.heightMultiplier,
                              //     child: Image.asset(
                              //       "assets/images/TTxFS.png",
                              //       // width: 2 * SizeConfig.widthMultiplier,
                              //       // height: 5 * SizeConfig.heightMultiplier,
                              //       fit: BoxFit.contain,
                              //       alignment: Alignment.center,
                              //     ),
                              //   ),
                              // )
                            ]).toList(),
                          ),
                        ),
                      ],
                    );
                  }),
                ))));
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

class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5,
        size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9,
        size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5,
        size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01,
        size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}
