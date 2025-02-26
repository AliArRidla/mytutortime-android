import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/bottomNavigation/teacherbottomnavigation_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_class.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/feed_detail.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';

class TeacheractivityfeedSearch extends StatefulWidget {
  const TeacheractivityfeedSearch({Key? key}) : super(key: key);

  @override
  _TeacheractivityfeedSearchState createState() =>
      _TeacheractivityfeedSearchState();
}

class _TeacheractivityfeedSearchState extends State<TeacheractivityfeedSearch> {
  bool imageSelected = false;
  List<XFile>? galleryImages;
  TeacherRepository _teacherRepository = TeacherRepository();
  List<dynamic> activityFeeds = [];

  searchFeed(bloc) async {}
  // void createShortcuts(TeacherbottomnavigationBloc theBloc, type) {
  //   // BlocProvider
  //   print('createFeedShortcut is called now');
  //   theBloc..add(TeacherbottomnavigationTriggerShortcut(type));
  // }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              TeacheractivityfeedBloc(teacherRepository: _teacherRepository)
                ..add(TeacheractivityfeedEventInit()),
        ),
        // BlocProvider.value(
        //     value: BlocProvider.of<TeacherbottomnavigationBloc>(context))
      ],
      // child: BlocListener<TeacherbottomnavigationBloc,
      //     TeacherbottomnavigationState>(
      //   listener: (context, state) {
      //     // TODO: implement listener

      //     if (state is TeacherbottomnavigationCreateFeedTriggered) {
      //       print(
      //           'create feed button is triggered from the home page shortcut');
      //       // bottomActionSheet(
      //       //     BlocProvider.of<TeacheractivityfeedBloc>(context));
      //     }
      //   },
      child: BlocListener<TeacheractivityfeedBloc, TeacheractivityfeedState>(
        listener: (context, state) {
          // TODO: implement listener
          // print('the current state is ^^^^^^^^^^^');
          // print(state);

          if (state is TeacheractivityfeedInitial) {
            print('the current state is ^^^^^^^^^^^ initial {}{}}{{}{}{}{{');
            imageSelected = false;
          }

          if (state is TeacheractivityfeedLoaded) {
            this.activityFeeds = state.activityFeeds;
          }

          if (state is TeacheractivityfeedSelectClassError) {
            CustomSnackbarError.showErrorSnackbar(context, state.error);
          }

          if (state is TeacheractivityfeedSelectClassLoaded) {
            // print('image is ready, we can proceed to the next step');
            Navigator.of(context).push(MaterialPageRoute<CreateFeedSelectClass>(
                builder: (_) => BlocProvider.value(
                    value: BlocProvider.of<TeacheractivityfeedBloc>(context),
                    child: CreateFeedSelectClass(
                      imageStringList: state.selectedImages,
                      imagePathList: state.selectedImagePaths,
                      classList: state.classList,
                    ))));
          }
        },
        child: BlocBuilder<TeacheractivityfeedBloc, TeacheractivityfeedState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Color(0XFFFFFFFF),
              appBar: AppBar(
                iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                backgroundColor: Color(0XFFFFFFFF),
                leading: Icon(Icons.search_outlined),
                elevation: 0.0,
                centerTitle: true,
                // title: TextFormField(
                //   decoration: InputDecoration(
                //       border: InputBorder.none,
                //       focusedBorder: InputBorder.none,
                //       enabledBorder: InputBorder.none,
                //       errorBorder: InputBorder.none,
                //       disabledBorder: InputBorder.none,
                //       contentPadding: EdgeInsets.only(bottom: 1.0),
                //       isDense: true,
                //       hintText: 'teacher_activity_feed_page.page_title'.tr(),
                //       hintStyle: CustomTextStyle.silentText(context)),
                //   onChanged: (value) => {
                //     // if(value.length > )
                //     print('typing..'),
                //     BlocProvider.of<TeacheractivityfeedBloc>(context)
                //       ..add(SearchFeed(value))
                //   },
                // ),
                title: TextFormField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      contentPadding: EdgeInsets.only(bottom: 1.0),
                      isDense: true,
                      hintText: 'teacher_activity_feed_page.page_title'.tr(),
                      hintStyle: CustomTextStyle.silentText(context)),
                  onTap: () {
                    // print("search");
                  },
                  // 'teacher_activity_feed_page.page_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                actions: [
                  TextButton(
                      onPressed: () {
                        // print("cancel");
                        // this.createShortcuts(
                        //     BlocProvider.of<TeacherbottomnavigationBloc>(
                        //         context),
                        //     "feed");
                      },
                      child: Text('actions.cancel',
                              style: CustomTextStyle.silentText(context))
                          .tr())
                ],
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButtonAnimator: null,
              floatingActionButton: imageSelected == false
                  ? SizedBox(
                      height: 5.5 * SizeConfig.heightMultiplier,
                      width: 70 * SizeConfig.widthMultiplier,
                      child: ElevatedButton(
                          style: ButtonStyle(
                              backgroundColor:
                                  MaterialStateProperty.all(Color(0XFF0071BB))),
                          onPressed: () {
                            // bottomActionSheet(
                            //     BlocProvider.of<TeacheractivityfeedBloc>(
                            //         context));
                          },
                          child: Text(
                            'teacher_activity_feed_page.create_feed_btn'.tr(),
                            style: CustomTextStyle.floatingActionButtonText(
                                context),
                          )),
                    )
                  : null,
              // CircularProgressIndicator(
              //     color: Color(0XFFEC1C24),
              //   ),
              body: BlocBuilder<TeacheractivityfeedBloc,
                  TeacheractivityfeedState>(
                builder: (context, state) {
                  if (state is TeacheractivityfeedInitial) {
                    // return Text('this is initial state');
                  }

                  if (state is TeacheractivityfeedLoading) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.only(),
                        child: CircularProgressIndicator(
                          color: Color(0XFFEC1C24),
                        ),
                      ),
                    );
                  }

                  if (state is TeacheractivityfeedLoadingError) {
                    return Center(
                        child: Text(
                      state.errorMsg,
                      textAlign: TextAlign.center,
                    ));
                  }

                  if (state is TeacheractivityfeedLoaded) {
                    //  if(this.activityFeeds.length > 0){
                    return RefreshIndicator(
                      color: Color(0xFFEC1C24),
                      onRefresh: () async {
                        // print('refreshing page');
                        // return false;
                        BlocProvider.of<TeacheractivityfeedBloc>(context)
                          ..add(TeacheractivityfeedEventInit());
                      },
                      child: ListView.separated(
                        physics: BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        itemCount: this.activityFeeds.length,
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
                        itemBuilder: (context, i) {
                          List<dynamic> tags = [];
                          if (this.activityFeeds[i]['tags'] != null) {
                            // tags = jsonDecode(this.activityFeeds[i]['tags']);
                            // print("this is the tags");
                            // print(this.activityFeeds[i]['tags']);
                            tags.add(this.activityFeeds[i]['tags']);
                            // print("after decode tags");
                            // print(jsonDecode(this.activityFeeds[i]['tags']));
                          }
                          // print("------");
                          // print(tags);
                          // print("------");
                          var parseDate =
                              new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                  .parse(this.activityFeeds[i]['created_at']);
                          var inputDate = DateTime.parse(parseDate.toString());

                          var outputFormat = DateFormat('d MMM y');
                          var outputDate = outputFormat.format(inputDate);

                          //  Navigator.of(context).push(MaterialPageRoute(
                          //           builder: (context) => (TeacherFeedDetail(
                          //               imageUrl: this.activityFeeds[i]['image_url'],
                          //               description: this.activityFeeds[i]['description'],
                          //               tag: activityFeeds[i]['tags'],
                          //               childrenList: activityFeeds[i]['students']))));

                          if (this.activityFeeds.length > 0) {
                            return GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                // Navigator.of(context).push(MaterialPageRoute(
                                //     builder: (context) => (TeacherFeedDetail(
                                //         imageUrl: this.activityFeeds[i]['image_url'],
                                //         description: this.activityFeeds[i]['description'],
                                //         tag: tags[0],
                                //         childrenList: activityFeeds[i]['students']))));

                                Navigator.of(context).push(MaterialPageRoute<
                                        TeacherFeedDetail>(
                                    builder: (_) => BlocProvider.value(
                                        value: BlocProvider.of<
                                            TeacheractivityfeedBloc>(context),
                                        child: RepositoryProvider.value(
                                          // create: (context) => _teacherRepository,
                                          value: _teacherRepository,
                                          child: TeacherFeedDetail(
                                              feedId: this.activityFeeds[i]
                                                  ['id'],
                                              imageUrl: this.activityFeeds[i]
                                                  ['image_url'],
                                              className: this.activityFeeds[i]
                                                  ['class_name'],
                                              description: this.activityFeeds[i]
                                                  ['description'],
                                              tag: tags.length > 0
                                                  ? tags[0]
                                                  : null,
                                              childrenList: activityFeeds[i]
                                                  ['students']),
                                        ))));
                              },
                              child: Container(
                                //  child: Text('Testing'),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(children: [
                                      Padding(
                                        padding: const EdgeInsets.all(14.0),
                                        child: Container(
                                          height:
                                              12 * SizeConfig.heightMultiplier,
                                          width:
                                              24 * SizeConfig.widthMultiplier,
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            child: Image.network(
                                              this.activityFeeds[i]
                                                  ['image_url'],
                                              fit: BoxFit.cover,
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                            ),
                                          ),
                                        ),
                                      )
                                    ]),
                                    Expanded(
                                        // mainAxisSize: MainAxisSize.min,
                                        // mainAxisAlignment: MainAxisAlignment.start,
                                        // crossAxisAlignment: CrossAxisAlignment.start,
                                        child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                          SizedBox(
                                            height:
                                                2 * SizeConfig.heightMultiplier,
                                          ),
                                          tags.length > 0
                                              ?
                                              ClipRRect(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(2.0)),
                                                  child: Container(
                                                    color: Color(0xFFD69FD1),
                                                    child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(3.0),
                                                        child: Text(
                                                          tags[0]
                                                              .toString()
                                                              .toUpperCase(),
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFFFFFFFF),
                                                              fontSize: 1.3 *
                                                                  SizeConfig
                                                                      .textMultiplier),
                                                        )),
                                                  ),
                                                )
                                              : SizedBox(),
                                          SizedBox(
                                            height:
                                                2 * SizeConfig.heightMultiplier,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 4.0),
                                            child: Container(
                                              // width: MediaQuery.of(context).size.width,
                                              child: Text(
                                                this.activityFeeds[i]
                                                    ['description'],
                                                softWrap: false,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height:
                                                1 * SizeConfig.heightMultiplier,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 4.0),
                                            child: Container(
                                              child: Text(
                                                outputDate,
                                                style:
                                                    CustomTextStyle.silentText(
                                                        context),
                                              ),
                                            ),
                                          )
                                        ])),
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return Center(
                              child: Text('Create your first feed'),
                            );
                          }
                        },
                      ),
                    );
                    //  }else{
                    //    return Center(
                    //      child: Text('Create your first feed'),
                    //    );
                    //  }
                  }

                  return Center(
                    child: CircularProgressIndicator(
                      color: Color(0XFFEC1C24),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
      // ),
    );
  }
}
