import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/noticeboardListing/teachernoticeboardlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/common-layouts/notice_detail.dart';
import 'package:mytutortime/screens/teacher/noticeBoard/create_notice_select_class.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';

class TeacherNoticeBoardListing extends StatefulWidget {
  final bool? triggerCreateNotice;
  const TeacherNoticeBoardListing({this.triggerCreateNotice, Key? key})
      : super(key: key);

  @override
  _TeacherNoticeBoardListingState createState() =>
      _TeacherNoticeBoardListingState();
}

class _TeacherNoticeBoardListingState extends State<TeacherNoticeBoardListing> {
  TeacherRepository _teacherRepository = TeacherRepository();

  bool loadingList = false;
  List<dynamic> myData = [];
  List<dynamic> otherData = [];
  late ScrollController _myDataScrollController;
  late ScrollController _othersDataScrollController;
  bool reachedLastItemForMydata = false;
  bool reachedLastItemForOtherdata = false;

  late TeachernoticeboardlistingBloc _teachernoticeboardlistingBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _myDataScrollController = new ScrollController()
      ..addListener(_myDataScrollListener);
    _othersDataScrollController = new ScrollController()
      ..addListener((_othersDataScrollListener));
    this._teachernoticeboardlistingBloc =
        TeachernoticeboardlistingBloc(teacherRepository: _teacherRepository);
  }

  @override
  void dispose() {
    _myDataScrollController.removeListener(_myDataScrollListener);
    _othersDataScrollController.removeListener((_othersDataScrollListener));
    super.dispose();
  }

  void _myDataScrollListener() async {
    if (_myDataScrollController.position.pixels ==
        _myDataScrollController.position.maxScrollExtent) {
      // startLoader();
      // this.loadingMore
      // // print('reached the last scroll item *********');
      // // print('last items id is: ');
      // // print(this.myData.last['id']);

      if (this.reachedLastItemForMydata == false) {
        this._teachernoticeboardlistingBloc
          ..add(TeachernoticeboardlistingLoadingMoreEvent(
              'mydata', this.myData.last['id']));
      } else {
        // // print('that was the last time, not going to call the api again');
      }
    }
  }

  void _othersDataScrollListener() async {
    if (_othersDataScrollController.position.pixels ==
        _othersDataScrollController.position.maxScrollExtent) {
      // startLoader();
      // this.loadingMore
      // // print('Others data: reached the last scroll item *********');
      // // print('last items id is: ');
      // // print(this.otherData.last['id']);

      // if (this.reachedLastItemForOtherdata == false) {
      //   this._teachernoticeboardlistingBloc
      //     ..add(TeachernoticeboardlistingLoadingMoreEvent(
      //         'others', this.otherData.last['id']));
      // } else {
      //   // print(
      //       'others data: that was the last time, not going to call the api again');
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    List<dynamic> dataClass;
    // setState(() {
    //   // print("===================================");
    //   // print(this.myData);
    //   // print("===================================");
    // });
    return BlocProvider.value(
      // create: (context) =>
      //     TeachernoticeboardlistingBloc(teacherRepository: _teacherRepository)
      //       ..add(TeachernoticeboardlistingInitialEvent()),
      value: _teachernoticeboardlistingBloc
        ..add(TeachernoticeboardlistingInitialEvent()),
      child: BlocListener<TeachernoticeboardlistingBloc,
          TeachernoticeboardlistingState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is TeachernoticeboardlistingLoading) {
            loadingList = true;
          }

          if (state is TeachernoticeboardlistingLoadingError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }

          if (state is TeachernoticeboardlistingLoaded) {
            this.loadingList = false;
            this.myData = state.myData;

            // this.otherData = state.othersData;
            if (widget.triggerCreateNotice == false) {
              Navigator.of(context).push(
                  MaterialPageRoute<TeacherCreateNoticeSelectClass>(
                      builder: (_) => BlocProvider.value(
                          value: BlocProvider.of<TeachernoticeboardlistingBloc>(
                              context),
                          child: RepositoryProvider.value(
                            // create: (context) => _teacherRepository,
                            value: _teacherRepository,
                            child: TeacherCreateNoticeSelectClass(),
                          ))));
            }
          }

          if (state is TeachernoticeboardlistingLoadedMore) {
            // print('state updated ###');
            // print(state.dataType);
            if (state.dataType == "mydata") {
              // this.loadingMoreMydata = true;
              // this.myData.add(state.newMydata);
              if (state.newMydata.length > 0) {
                this.myData = this.myData + state.newMydata;
              } else {
                this.reachedLastItemForMydata = true;
              }
            } else {
              if (state.newOthersData.length > 0) {
                this.otherData = this.otherData + state.newOthersData;
              } else {
                this.reachedLastItemForOtherdata = true;
              }

              // this.otherData.add(state.newOthersData);
              // this.loadingMoreOtherdata = true;
            }
          }
        },
        child: BlocBuilder<TeachernoticeboardlistingBloc,
            TeachernoticeboardlistingState>(
          builder: (context, state) {
            return
                // DefaultTabController(
                //   length: 1,
                //   child:
                Scaffold(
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
                  'teacher_noticeboard_flow.page_title'.tr(),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                // bottom: TabBar(
                //   tabs: [
                //     Tab(
                //       icon: Text(
                //         'teacher_noticeboard_flow.my_posts'.tr(),
                //         style: CustomTextStyle.redShortTitleLight(context),
                //       ),
                //     ),
                //     Tab(
                //       // text: 'teacher_noticeboard_flow.other_posts'.tr(),
                //       icon: Text('teacher_noticeboard_flow.other_posts'.tr(),
                //           style: CustomTextStyle.redShortTitleLight(context)),
                //     )
                //   ],
                // ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButtonAnimator: null,
              floatingActionButton: SizedBox(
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
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //       builder: (context) => TeacherCreateAlbumtitle()),
                      //   // builder: (context) => UpdateAccountSuccessful()),
                      // );

                      // // print('testing if the same instance of the bloc and repositoy is provided on the listing page');

                      // // print('the bloc object number is: ');
                      // // print(identityHashCode(BlocProvider.of<TeachernoticeboardlistingBloc>(context)));

                      // // print('the repository object number is: ');
                      // // print(identityHashCode(_teacherRepository));

                      Navigator.of(context).push(
                          MaterialPageRoute<TeacherCreateNoticeSelectClass>(
                              builder: (_) => BlocProvider.value(
                                  value: BlocProvider.of<
                                      TeachernoticeboardlistingBloc>(context),
                                  child: RepositoryProvider.value(
                                    // create: (context) => _teacherRepository,
                                    value: _teacherRepository,
                                    child: TeacherCreateNoticeSelectClass(),
                                  ))));
                    },
                    child: Text(
                      'teacher_noticeboard_flow.create_notice_btn'.tr(),
                      style: CustomTextStyle.floatingActionButtonText(context),
                    )),
              ),
              body: BlocBuilder<TeachernoticeboardlistingBloc,
                  TeachernoticeboardlistingState>(
                builder: (context, state) {
                  return
                      // TabBarView(
                      //   children: [
                      this.loadingList == true
                          ? customLoadingScreen()
                          :
                          // Container(
                          //   child: Text('my posts'),
                          // ),
                          ListView.separated(
                              itemCount: this.myData.length,
                              padding: const EdgeInsets.all(20.0),
                              controller: _myDataScrollController,
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return SizedBox(
                                  height: 2 * SizeConfig.heightMultiplier,
                                );
                              },
                              itemBuilder: (ctx, i) {
                                // // print(this.myData.length);

                                if (i < this.myData.length) {
                                  var parseDate = new DateFormat(
                                          "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                      .parse(this.myData[i]['created_at']);
                                  var inputDate =
                                      DateTime.parse(parseDate.toString());

                                  var outputFormat = DateFormat('d MMM y');
                                  var outputDate =
                                      outputFormat.format(inputDate);
                                  // return GestureDetector(
                                  //   onTap: () {
                                  //     Navigator.of(context).push(MaterialPageRoute<
                                  //             NoticeDetailScreen>(
                                  //         builder: (_) => BlocProvider.value(
                                  //             value: BlocProvider.of<
                                  //                     TeachernoticeboardlistingBloc>(
                                  //                 context),
                                  //             child: RepositoryProvider.value(
                                  //               // create: (context) => _teacherRepository,
                                  //               value: _teacherRepository,
                                  //               child: NoticeDetailScreen(
                                  //                   notice: this.myData[i]),
                                  //             ))));
                                  //   },
                                  //   child: ClipRRect(
                                  //     borderRadius: BorderRadius.circular(8.0),
                                  //     child: Container(
                                  //       padding: EdgeInsets.all(8.0),
                                  //       color: Color(0XFFF6F6F6),
                                  //       height: 9 * SizeConfig.heightMultiplier,
                                  //       child: Column(
                                  //         crossAxisAlignment:
                                  //             CrossAxisAlignment.start,
                                  //         children: [
                                  //           Container(
                                  //             padding:
                                  //                 EdgeInsets.only(left: 8.0),
                                  //             child: Text(
                                  //               this.myData[i]['title'],
                                  //               style: CustomTextStyle
                                  //                   .boldLittleTitle(context),
                                  //             ),
                                  //           ),
                                  //           Container(
                                  //             padding: EdgeInsets.only(
                                  //                 top: 0.0, left: 8.0),
                                  //             child: Row(
                                  //               mainAxisAlignment:
                                  //                   MainAxisAlignment
                                  //                       .spaceBetween,
                                  //               children: [
                                  //                 Column(
                                  //                   children: [
                                  //                     SizedBox(
                                  //                       width: MediaQuery.of(
                                  //                                   context)
                                  //                               .size
                                  //                               .width *
                                  //                           0.55,
                                  //                       child: Text(
                                  //                         this.myData[i]
                                  //                             ['class_name'],
                                  //                         overflow: TextOverflow
                                  //                             .ellipsis,
                                  //                         maxLines: 2,
                                  //                         style: CustomTextStyle
                                  //                             .silentText(
                                  //                                 context),
                                  //                       ),
                                  //                     )
                                  //                   ],
                                  //                 ),
                                  //                 Column(
                                  //                   children: [
                                  //                     Text(
                                  //                       outputDate,
                                  //                       style: CustomTextStyle
                                  //                           .silentText(
                                  //                               context),
                                  //                     )
                                  //                   ],
                                  //                 )
                                  //               ],
                                  //             ),
                                  //           )
                                  //         ],
                                  //       ),
                                  //     ),
                                  //   ),
                                  // );

                                  return GestureDetector(
                                    onTap: () async {
                                      _teacherRepository
                                          .markNoticeRead(this.myData[i]['id']);
                                      Navigator.of(context).push(MaterialPageRoute<
                                              NoticeDetailScreen>(
                                          builder: (_) => BlocProvider.value(
                                              value: BlocProvider.of<
                                                      TeachernoticeboardlistingBloc>(
                                                  context),
                                              child: RepositoryProvider.value(
                                                // create: (context) => _teacherRepository,
                                                value: _teacherRepository,
                                                child: NoticeDetailScreen(
                                                    notice: this.myData[i]),
                                              ))));
                                    },
                                    child: Container(
                                      height: 9 * SizeConfig.heightMultiplier,
                                      child: Card(
                                        color: Color(0XFFF6F6F6),
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          side: BorderSide(
                                              width: 2,
                                              color: (this.myData[i]['read'] ==
                                                      false) // highli
                                                  ? Color.fromARGB(
                                                      255, 231, 70, 70)
                                                  : Color(0XFFF6F6F6)),
                                          // jika id ini sama dengan 0
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding:
                                                  EdgeInsets.only(left: 15.0),
                                              child: Text(
                                                this.myData[i]['title'] ?? 'need to be translated',
                                                overflow: TextOverflow.ellipsis,
                                                style: CustomTextStyle
                                                    .boldLittleTitle(context),
                                              ),
                                            ),
                                            Container(
                                              padding: EdgeInsets.only(
                                                  top: 0.0,
                                                  left: 15.0,
                                                  right: 15.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    children: [
                                                      SizedBox(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.55,
                                                        child: Text(
                                                          this.myData[i]
                                                              ['class_name'],
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          maxLines: 2,
                                                          style: CustomTextStyle
                                                              .silentText(
                                                                  context),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  Column(
                                                    children: [
                                                      Text(
                                                        outputDate,
                                                        style: CustomTextStyle
                                                            .silentText(
                                                                context),
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                } else {
                                  // return Text('testing...');
                                  if (this.reachedLastItemForOtherdata !=
                                      false) {
                                    return customLoadingScreen();
                                  } else {
                                    return SizedBox(
                                      height: 0,
                                    );
                                  }
                                }
                              });
                  // this.loadingList == true
                  //     ? customLoadingScreen()
                  //     : ListView.separated(
                  //         controller: this._othersDataScrollController,
                  //         itemCount: this.otherData.length,
                  //         padding: const EdgeInsets.all(20.0),
                  //         separatorBuilder:
                  //             (BuildContext context, int index) {
                  //           return SizedBox(
                  //             height: 2 * SizeConfig.heightMultiplier,
                  //           );
                  //         },
                  //         itemBuilder: (ctx, i) {
                  //           if (i < this.otherData.length) {
                  //             var parseDate = new DateFormat(
                  //                     "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                  //                 .parse(
                  //                     this.otherData[i]['created_at']);
                  //             var inputDate =
                  //                 DateTime.parse(parseDate.toString());

                  //             var outputFormat = DateFormat('d MMM y');
                  //             var outputDate =
                  //                 outputFormat.format(inputDate);

                  //             return GestureDetector(
                  //               onTap: () {
                  //                 Navigator.of(context).push(
                  //                     MaterialPageRoute<
                  //                             NoticeDetailScreen>(
                  //                         builder: (_) =>
                  //                             BlocProvider.value(
                  //                                 value: BlocProvider
                  //                                     .of<TeachernoticeboardlistingBloc>(
                  //                                         context),
                  //                                 child:
                  //                                     RepositoryProvider
                  //                                         .value(
                  //                                   // create: (context) => _teacherRepository,
                  //                                   value:
                  //                                       _teacherRepository,
                  //                                   child: NoticeDetailScreen(
                  //                                       notice: this
                  //                                           .otherData[i]),
                  //                                 ))));
                  //               },
                  //               child: ClipRRect(
                  //                 borderRadius:
                  //                     BorderRadius.circular(8.0),
                  //                 child: Container(
                  //                   padding: EdgeInsets.all(8.0),
                  //                   color: Color(0XFFF6F6F6),
                  //                   height:
                  //                       9 * SizeConfig.heightMultiplier,
                  //                   child: Column(
                  //                     crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                     children: [
                  //                       Container(
                  //                         padding: EdgeInsets.only(
                  //                             left: 8.0),
                  //                         child: Text(
                  //                           this.otherData[i]['title'],
                  //                           style: CustomTextStyle
                  //                               .boldLittleTitle(
                  //                                   context),
                  //                         ),
                  //                       ),
                  //                       Container(
                  //                         padding: EdgeInsets.only(
                  //                             top: 10.0, left: 8.0),
                  //                         child: Row(
                  //                           mainAxisAlignment:
                  //                               MainAxisAlignment
                  //                                   .spaceBetween,
                  //                           children: [
                  //                             Column(
                  //                               children: [
                  //                                 Text(
                  //                                   this.otherData[i]
                  //                                       ['class_name'],
                  //                                   style:
                  //                                       CustomTextStyle
                  //                                           .silentText(
                  //                                               context),
                  //                                 )
                  //                               ],
                  //                             ),
                  //                             Column(
                  //                               children: [
                  //                                 Text(
                  //                                   outputDate,
                  //                                   style:
                  //                                       CustomTextStyle
                  //                                           .silentText(
                  //                                               context),
                  //                                 )
                  //                               ],
                  //                             )
                  //                           ],
                  //                         ),
                  //                       )
                  //                     ],
                  //                   ),
                  //                 ),
                  //               ),
                  //             );
                  //           } else {
                  //             // return customLoadingScreen();
                  //             if (this.reachedLastItemForOtherdata !=
                  //                 false) {
                  //               return customLoadingScreen();
                  //             } else {
                  //               return SizedBox(
                  //                 height: 0,
                  //               );
                  //             }
                  //           }
                  //         }),
                  // ],
                  // );
                },
              ),
              // ),
            );
          },
        ),
      ),
    );
  }
}
