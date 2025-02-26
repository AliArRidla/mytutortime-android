import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/bottomNavigation/teacherbottomnavigation_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_class.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/feed_detail.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/teacher_feed_search.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';

class TeacherActivityFeed extends StatefulWidget {
  const TeacherActivityFeed({Key? key}) : super(key: key);

  @override
  _TeacherActivityFeedState createState() => _TeacherActivityFeedState();
}

class _TeacherActivityFeedState extends State<TeacherActivityFeed> {
  bool imageSelected = false;
  List<XFile>? galleryImages;
  TeacherRepository _teacherRepository = TeacherRepository();
  List<dynamic> activityFeeds = [];
  searchFeed(bloc) async {}
  TextEditingController _searchController = TextEditingController();
  String keySearch = '';
  @override
  Widget build(BuildContext context) {
    // var searchkey = '';
    void selectImage(theBloc, source) async {
      Navigator.of(context).pop();
      // XFile? newImage = await ImagePicker().pickImage(source: ImageSource.camera);
      XFile? newImage = await ImagePicker().pickImage(
        source: source == "camera" ? ImageSource.camera : ImageSource.gallery,
        // imageQuality: source == "camera" ? 95 : 100,
        // maxHeight: source == "camera" ? 600 : null,
        // maxWidth: source == "camera" ? 800 : null,
        imageQuality: 100,
        maxHeight: null,
        maxWidth: null,
      );

      if (newImage == null) {
        return;
      }
      imageSelected = true;

      // print('chosen image: ');
      // print(newImage);
      // print('the image path is: ');
      // print(newImage.path);
      List<int> imageBytes = File(newImage.path).readAsBytesSync();
      String baseimage = base64Encode(imageBytes);

      List<String> finalImageList = [baseimage];
      List<String> finalImagePathList = [newImage.path];

      theBloc
          .add(CreateFeedImageReadyevent(finalImageList, finalImagePathList));
      //navigate to the next page
      // Navigator.of(context).push(
      //   MaterialPageRoute<CreateFeedSelectClass>(
      //       builder: (_) => BlocProvider(
      //           // value: BlocProvider.of<theBloc>(context),
      //           bloc: theBloc
      //           child: CreateFeedSelectClass(
      //               // childList: finalSelectedStudentList,
      //               // guestClass: routeData['grade'].id,
      //               // grade: routeData['grade'],
      //               // isGuest: false,
      //               // attendanceType: "in",
      //               ))
      //   ));
    }

    bottomActionSheet(theBloc) async {
      return showModalBottomSheet(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          context: context,
          builder: (context) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.only(
                      left: 3 * SizeConfig.widthMultiplier,
                      top: 4 * SizeConfig.widthMultiplier),
                  child: ListTile(
                    leading: new Icon(
                      Icons.image_outlined,
                      color: Color(0xFFFFCA34),
                      size: 8 * SizeConfig.widthMultiplier,
                    ),
                    title: new Text(
                      'teacher_activity_feed_page.photo_library'.tr(),
                      style:
                          CustomTextStyle.bottomActionsheetOptionsText(context),
                    ),
                    onTap: () {
                      // selectImagefromGallery(theBloc);

                      selectImage(theBloc, "gallery");

                      // Navigator.pop(context);
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(
                      left: 3 * SizeConfig.widthMultiplier,
                      top: 1 * SizeConfig.widthMultiplier,
                      bottom: 4 * SizeConfig.heightMultiplier),
                  child: ListTile(
                    leading: new Icon(Icons.camera_alt_outlined,
                        color: Color(0xFF94DB79),
                        size: 8 * SizeConfig.widthMultiplier),
                    title:
                        new Text('teacher_activity_feed_page.take_photo'.tr()),
                    onTap: () {
                      // Navigator.pop(context);
                      // capturNewImage(theBloc);
                      selectImage(theBloc, "camera");
                    },
                  ),
                ),
              ],
            );
          });
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              TeacheractivityfeedBloc(teacherRepository: _teacherRepository)
                ..add(TeacheractivityfeedEventInit()),
        ),
        // BlocProvider.value(
        // value: BlocProvider.of<TeacherbottomnavigationBloc>(context))
      ],

      child: BlocListener<TeacheractivityfeedBloc, TeacheractivityfeedState>(
        listener: (context, state) {
          // TODO: implement listener
          // // print('the current state is ^^^^^^^^^^^');
          // // print(state);

          if (state is TeacheractivityfeedInitial) {
            // print('the current state is ^^^^^^^^^^^ initial {}{}}{{}{}{}{{');
            imageSelected = false;
          }

          if (state is TeacheractivityfeedLoaded) {
            this.activityFeeds = state.activityFeeds;
          }

          if (state is TeacheractivityfeedSelectClassError) {
            CustomSnackbarError.showErrorSnackbar(context, state.error);
          }

          if (state is TeacheractivityfeedSelectClassLoaded) {
            // // print('image is ready, we can proceed to the next step');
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
            return BlocBuilder<PreferencesBloc, PreferencesState>(
              builder: (context, state) {
                return Scaffold(
                  backgroundColor: Color(0XFFFFFFFF),
                  appBar: AppBar(
                    iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                    backgroundColor: Color(0XFFFFFFFF),
                    leading: Icon(Icons.search_outlined),
                    elevation: 0.0,
                    centerTitle: true,
                    title: TextFormField(
                      // initialValue: searchkey,
                      controller: _searchController,
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.only(bottom: 1.0),
                          isDense: true,
                          hintText:
                              'teacher_activity_feed_page.page_title'.tr(),
                          hintStyle: CustomTextStyle.silentText(context)),
                      onChanged: (searchKey) => {
                        // print('typing..'),
                        // _searchController
                        setState(() {
                          keySearch = searchKey;
                        }),
                        if (keySearch.length > 2)
                          {
                            BlocProvider.of<TeacheractivityfeedBloc>(context)
                              ..add(SearchFeed(keySearch))
                          }
                        else
                          {
                            keySearch == "",
                            BlocProvider.of<TeacheractivityfeedBloc>(context)
                              ..add(TeacheractivityfeedEventInit())
                          }
                      },
                      style: CustomTextStyle.appBarTitleBlack(context),
                    ),
                    actions: [
                      TextButton(
                          onPressed: () {
                            BlocProvider.of<TeacheractivityfeedBloc>(context)
                              ..add(TeacheractivityfeedEventInit());

                            setState(() {
                              keySearch = "";
                              _searchController.clear();
                              // // print("----kosong");
                            });
                            FocusManager.instance.primaryFocus?.unfocus();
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
                                  backgroundColor: MaterialStateProperty.all(
                                      Color(0XFF0071BB))),
                              onPressed: () {
                                bottomActionSheet(
                                    BlocProvider.of<TeacheractivityfeedBloc>(
                                        context));
                              },
                              child: Text(
                                'teacher_activity_feed_page.create_feed_btn'
                                    .tr(),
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

                            // jckjdas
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
                            // // print('refreshing page');
                            // return false;
                            BlocProvider.of<TeacheractivityfeedBloc>(context)
                              ..add(TeacheractivityfeedEventInit());
                          },
                          child: ListView.separated(
                            physics: BouncingScrollPhysics(
                                parent: AlwaysScrollableScrollPhysics()),
                            itemCount: this.activityFeeds.length,
                            cacheExtent: 500,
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
                              List<dynamic> tags = [];
                              if (this.activityFeeds[i]['tags'] != null) {
                                // tags = jsonDecode(this.activityFeeds[i]['tags']);
                                // // print("this is the tags");
                                // // print(this.activityFeeds[i]['tags']);
                                tags.add(this.activityFeeds[i]['tags']);
                                // // print("after decode tags");
                                // // print(jsonDecode(this.activityFeeds[i]['tags']));
                              }
                              var parseDate = new DateFormat(
                                      "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                  .parse(this.activityFeeds[i]['created_at']);
                              var inputDate =
                                  DateTime.parse(parseDate.toString());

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
                                    // print("=======");
                                    // // print(tags[0][0].toString());
                                    // print("=======");
                                    Navigator.of(context).push(
                                        MaterialPageRoute<TeacherFeedDetail>(
                                            builder: (_) => BlocProvider.value(
                                                value: BlocProvider.of<
                                                        TeacheractivityfeedBloc>(
                                                    context),
                                                child: RepositoryProvider.value(
                                                  // create: (context) => _teacherRepository,
                                                  value: _teacherRepository,
                                                  child: TeacherFeedDetail(
                                                      feedId:
                                                          this.activityFeeds[i]
                                                              ['id'],
                                                      className:
                                                          this.activityFeeds[i]
                                                              ['class'],
                                                      imageUrl:
                                                          this.activityFeeds[i]
                                                              ['image_url'],
                                                      description:
                                                          this.activityFeeds[i]
                                                              ['description'],
                                                      tag: tags[0].length > 0
                                                          ? tags[0]
                                                          : null,
                                                      childrenList:
                                                          activityFeeds[i]
                                                              ['students']),
                                                ))));
                                  },
                                  child: Container(
                                    //  child: Text('Testing'),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(children: [
                                          Padding(
                                            padding: const EdgeInsets.all(14.0),
                                            child: Container(
                                              height: 12 *
                                                  SizeConfig.heightMultiplier,
                                              width: 24 *
                                                  SizeConfig.widthMultiplier,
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
                                                height: 2 *
                                                    SizeConfig.heightMultiplier,
                                              ),
                                              // tags[0].length > 0
                                              //     ? Container(
                                              //         alignment:
                                              //             Alignment.centerLeft,
                                              //         // padding: EdgeInsets.only(
                                              //         //   left: 5 *
                                              //         //       SizeConfig
                                              //         //           .widthMultiplier,
                                              //         // ),
                                              //         width: double.infinity,
                                              //         height: 2.5 *
                                              //             SizeConfig
                                              //                 .heightMultiplier,
                                              //         child: ListView.builder(
                                              //           scrollDirection:
                                              //               Axis.horizontal,
                                              //           shrinkWrap: true,
                                              //           itemCount: tags[0].length,
                                              //           itemBuilder:
                                              //               (context, index) {
                                              //             return Padding(
                                              //               padding:
                                              //                   const EdgeInsets
                                              //                       .only(
                                              //                 right: 7,
                                              //               ),
                                              //               child: ClipRRect(
                                              //                 borderRadius:
                                              //                     const BorderRadius
                                              //                             .all(
                                              //                         Radius
                                              //                             .circular(
                                              //                                 2.0)),
                                              //                 child: Container(
                                              //                   color: Color(
                                              //                       0xFFD69FD1),
                                              //                   child: Padding(
                                              //                       padding:
                                              //                           const EdgeInsets
                                              //                                   .all(
                                              //                               3.0),
                                              //                       child: Text(
                                              //                         tags[0][index]
                                              //                             .toString()
                                              //                             .toUpperCase(),
                                              //                         textAlign:
                                              //                             TextAlign
                                              //                                 .center,
                                              //                         style: TextStyle(
                                              //                             color: Color(
                                              //                                 0xFFFFFFFF),
                                              //                             fontSize: 1.3 *
                                              //                                 SizeConfig
                                              //                                     .textMultiplier),
                                              //                       )),
                                              //                 ),
                                              //               ),
                                              //             );
                                              //           },
                                              //         ),
                                              //       )

                                              //     // ClipRRect(
                                              //     //     borderRadius:
                                              //     //         const BorderRadius.all(
                                              //     //             Radius.circular(2.0)),
                                              //     //     child: Container(
                                              //     //       color: Color(0xFFD69FD1),
                                              //     //       child: Padding(
                                              //     //           padding:
                                              //     //               const EdgeInsets
                                              //     //                   .all(3.0),
                                              //     //           child: Text(
                                              //     //             tags[0]
                                              //     //                 .toString()
                                              //     //                 .toUpperCase(),
                                              //     //             style: TextStyle(
                                              //     //                 color: Color(
                                              //     //                     0xFFFFFFFF),
                                              //     //                 fontSize: 1.3 *
                                              //     //                     SizeConfig
                                              //     //                         .textMultiplier),
                                              //     //           )),
                                              //     //     ),
                                              //     //   )
                                              //     : SizedBox(),

                                              SizedBox(
                                                height: 2 *
                                                    SizeConfig.heightMultiplier,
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
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 1 *
                                                    SizeConfig.heightMultiplier,
                                              ),

                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 4.0),
                                                child: Container(
                                                  child: Text(
                                                    outputDate,
                                                    style: CustomTextStyle
                                                        .silentText(context),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 4.0, top: 2.0),
                                                child: Container(
                                                  child: Text(
                                                    this.activityFeeds[i]
                                                        ['class'],
                                                    style: CustomTextStyle
                                                            .silentText(context)
                                                        .copyWith(
                                                            color: Colors
                                                                .red[600]),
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
            );
          },
        ),
      ),
      // ),
    );
  }
}
