import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/bottomNavigation/teacherbottomnavigation_bloc.dart';
import 'package:mytutortime/blocs/teacherHome/teacherhome_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacher_drawer_menu.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

import '../../repositories/authentication_repository.dart';

class TeacherHome extends StatefulWidget {
  // const TeacherHome({required teacherBottomNavigationKey, Key? key }) : globalTeacherBottomNavigationKey = teacherBottomNavigationKey,super(key: key);

  @override
  _TeacherHomeState createState() => _TeacherHomeState();
}

class _TeacherHomeState extends State<TeacherHome> {
  AuthenticationRepository authenticationRepository =
      AuthenticationRepository();
  TeacherRepository _teacherRepository = TeacherRepository();
  List<dynamic> classList = [];
  @override
  void createShortcuts(TeacherbottomnavigationBloc theBloc, type) {
    // BlocProvider
    // print('createFeedShortcut is called now');
    theBloc..add(TeacherbottomnavigationTriggerShortcut(type));
  }

  @override
  Widget build(BuildContext context) {
    // authenticationRepository.updateLanguange('en');
    String nameClass;
    return BlocBuilder<PreferencesBloc, PreferencesState>(
      builder: (context, state) {
        EasyLocalization.of(context)!.setLocale(
            Locale(context.locale.languageCode, context.locale.countryCode));
        return Scaffold(
          backgroundColor: Color(0XFFFFFFFF),
          body: SingleChildScrollView(
            child: MultiBlocProvider(
              providers: [
                BlocProvider.value(
                  value: BlocProvider.of<TeacherbottomnavigationBloc>(context),
                ),
                BlocProvider.value(
                  value: BlocProvider.of<TeacherhomeBloc>(context),
                ),
              ],
              child: Column(children: [
                Container(
                  // color: Colors.green,
                  child: ClipPath(
                    clipper: CustomShape(),
                    child: Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  "assets/images/TopBackgroundRed.png"),
                              fit: BoxFit.cover)),
                      width: double.infinity,
                      height: 22.0 * SizeConfig.heightMultiplier,
                      // color: Color(0XFFEC1C24),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(
                            height: 10.0 * SizeConfig.heightMultiplier,
                          ),
                          Text(
                            'teacher_home_page.title'.tr(),
                            style: CustomTextStyle.pageTitleWhite(context),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                BlocBuilder<TeacherhomeBloc, TeacherhomeState>(
                  builder: (context, state) {
                    if (state is TeacherhomeInitial) {
                      BlocProvider.of<TeacherhomeBloc>(context)
                        ..add(RefreshClassListGo());
                    }

                    if (state is TeacherhomeLoading) {
                      return CircularProgressIndicator(
                        color: Color(0XFFEC1C24),
                      );
                    }

                    if (state is TeacherhomeLoaded) {
                      this.classList = state.classList;

                      double classListSectionHeight =
                          40.0 * SizeConfig.heightMultiplier;
                      if (state.classList.length < 5) {
                        classListSectionHeight =
                            20.0 * SizeConfig.heightMultiplier;
                      }
                      return Container(
                        margin: EdgeInsets.only(
                            top: 0 * SizeConfig.heightMultiplier),
                        child: RefreshIndicator(
                          onRefresh: () async {
                            BlocProvider.of<TeacherhomeBloc>(context)
                              ..add(RefreshClassListGo());
                          },
                          child: ListView.separated(
                              shrinkWrap: true,
                              padding: EdgeInsets.only(top: 0.0),
                              physics: const BouncingScrollPhysics(
                                  parent: AlwaysScrollableScrollPhysics()),
                              // itemCount: 15,
                              itemCount: classList.length,
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      border: Border(
                                          top: BorderSide(
                                              width: 1.0,
                                              color: Color(0XFFE8E8E8)))),
                                );
                              },
                              itemBuilder: (context, i) {
                                if (classList[i].className != null) {
                                  nameClass = classList[i].className.className;
                                  // // print(nameClass);
                                } else {
                                  nameClass = "need to be translated";
                                }
                                Color color = Color(
                                    0XFFEC1C24); //red (when no one is checked in)
                                if (classList[i].totalCheckedinStudents > 0 &&
                                    classList[i].totalCheckedinStudents ==
                                        classList[i].totalStudents) {
                                  color = Color(
                                      0xFF94DB79); //greem (all students are checked in)
                                }
                                if (classList[i].totalCheckedinStudents > 0 &&
                                    classList[i].totalCheckedinStudents <
                                        classList[i].totalStudents) {
                                  color = Color(
                                      0xFFFFCA34); //yellow (only some students are checked-in)
                                }
                                return ListTile(
                                  title: Text(
                                    // classList[i].className,
                                    nameClass!,
                                    style:
                                        CustomTextStyle.bodyTextLight(context),
                                  ),
                                  trailing: Icon(
                                    Icons.circle,
                                    size: 1.8 * SizeConfig.textMultiplier,
                                    color: color,
                                  ),
                                  onTap: () {
                                    // print('class item is pressed');
                                  },
                                );
                              }),
                        ),
                      );
                    }

                    if (state is TeacherhomeloadingError) {
                      // return Text(state.error);
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                              padding: EdgeInsets.only(
                                  top: 1.0 * SizeConfig.heightMultiplier),
                              child: Icon(
                                TutorTimeIcons.noun_exclamation_mark_793050,
                                color: Color(0XFFFFCA34),
                              )),
                          Container(
                            padding: EdgeInsets.only(
                                left: 2.0 * SizeConfig.widthMultiplier),
                            child: Text(
                              state.error,
                              style: CustomTextStyle.instructionText(context),
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],
                      );
                    }
                    return CircularProgressIndicator(
                      color: Color(0XFFEC1C24),
                    );
                  },
                ),

                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: 4.0 * SizeConfig.heightMultiplier,
                            left: 3.0 * SizeConfig.widthMultiplier),
                        child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Create..',
                              style: CustomTextStyle.pageSectionTitle(context),
                              textAlign: TextAlign.left,
                            )),
                      ),
                      SizedBox(
                        height: 3.0 * SizeConfig.heightMultiplier,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Column(
                            children: [
                              Container(
                                color: Colors.transparent,
                                padding: EdgeInsets.only(
                                    left: 3.0 * SizeConfig.widthMultiplier,
                                    right: 3.0 * SizeConfig.widthMultiplier),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/feed-image.png',
                                        width:
                                            20.0 * SizeConfig.widthMultiplier,
                                      ),
                                      SizedBox(
                                        height:
                                            1.0 * SizeConfig.heightMultiplier,
                                      ),
                                      Text('Feed',
                                          style: CustomTextStyle.inkwellText(
                                              context))
                                    ],
                                  ),
                                  onTap: () => {
                                    // print('create feed button is pressed'), 
                                    this.createShortcuts(
                                        BlocProvider.of<
                                                TeacherbottomnavigationBloc>(
                                            context),
                                        "feed")
                                  },
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                color: Colors.transparent,
                                padding: EdgeInsets.only(
                                    left: 3.0 * SizeConfig.widthMultiplier,
                                    right: 3.0 * SizeConfig.widthMultiplier),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/album-image.png',
                                        width:
                                            20.0 * SizeConfig.widthMultiplier,
                                      ),
                                      SizedBox(
                                        height:
                                            1.0 * SizeConfig.heightMultiplier,
                                      ),
                                      Text('Album',
                                          style: CustomTextStyle.inkwellText(
                                              context))
                                    ],
                                  ),
                                  onTap: () => {
                                    // print('create album button is pressed'),
                                    this.createShortcuts(
                                        BlocProvider.of<
                                                TeacherbottomnavigationBloc>(
                                            context),
                                        "album")
                                  },
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                color: Colors.transparent,
                                padding: EdgeInsets.only(
                                    left: 3.0 * SizeConfig.widthMultiplier,
                                    right: 3.0 * SizeConfig.widthMultiplier),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/notice-image.png',
                                        width:
                                            20.0 * SizeConfig.widthMultiplier,
                                      ),
                                      SizedBox(
                                        height:
                                            1.0 * SizeConfig.heightMultiplier,
                                      ),
                                      Text('Notice',
                                          style: CustomTextStyle.inkwellText(
                                              context))
                                    ],
                                  ),
                                  onTap: () => {
                                    // print('create notice button is pressed'),
                                    this.createShortcuts(
                                        BlocProvider.of<
                                                TeacherbottomnavigationBloc>(
                                            context),
                                        "notice")
                                  },
                                ),
                              )
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                )
                // Container(
                //   height: 20 * SizeConfig.heightMultiplier,
                //   color: Colors.green,
                // )
              ]),
            ),
          ),
        );
      },
    );
  }
}
