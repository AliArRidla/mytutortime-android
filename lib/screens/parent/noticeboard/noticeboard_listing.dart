import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/noticeboardBlocs/noticeboardListing/parentnoticeboardlising_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/noticeboardListing/teachernoticeboardlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/common-layouts/notice_detail.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ParentNoticeboardListing extends StatefulWidget {
  const ParentNoticeboardListing({Key? key}) : super(key: key);

  @override
  _ParentNoticeboardListingState createState() =>
      _ParentNoticeboardListingState();
}

class _ParentNoticeboardListingState extends State<ParentNoticeboardListing> {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  late ParentnoticeboardlisingBloc _parentnoticeboardlistingBloc;
  late ScrollController _myDataScrollController;
  List<dynamic> noticeList = [];
  bool reachedLastItemForNoticeList = false;

  ParentRepository _parentRepository = ParentRepository();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _myDataScrollController = new ScrollController()
      ..addListener(_myDataScrollListener);
    this._parentnoticeboardlistingBloc =
        ParentnoticeboardlisingBloc(parentRepository: _parentRepository);
  }

  void _myDataScrollListener() async {
    if (_myDataScrollController.position.pixels ==
        _myDataScrollController.position.maxScrollExtent) {}
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ParentnoticeboardlisingBloc(parentRepository: _parentRepository)
            ..add(ParentnoticeboardlisingInitEvent()),
      child: BlocListener<ParentnoticeboardlisingBloc,
          ParentnoticeboardlisingState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is ParentnoticeboardlistingLoaded) {
            this.noticeList = state.notices;
          }
        },
        child: Scaffold(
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
              'parent_noticeboard_flow.page_title'.tr(),
              style: CustomTextStyle.appBarTitleBlack(context),
            ),
            actions: [
              // IconButton(
              //   icon: Icon(TutorTimeIcons.icons_filter),
              //   onPressed: (){

              //   }
              // ),
            ],
          ),
          body: BlocBuilder<ParentnoticeboardlisingBloc,
              ParentnoticeboardlisingState>(
            builder: (context, state) {
              if (state is ParentnoticeboardlistingLoading) {
                //     print("====================================");
                // print(listId);
                // print("====================================");
                return customLoadingScreen();
              }
              return ListView.separated(
                  padding: const EdgeInsets.all(20.0),
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(
                      height: 2 * SizeConfig.heightMultiplier,
                    );
                  },
                  itemCount: noticeList.length < 11
                      ? noticeList.length
                      : noticeList.length + 1,
                  itemBuilder: (ctx, i) {
                    // for (var j = 0; j < noticeList.length; j++) {
                    //   listId.add(noticeList[j]['id']);
                    // }
                    print(this.noticeList[i]['translations'].toString());
                    if (i < this.noticeList.length) {
                      var parseDate =
                          new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                              .parse(this.noticeList[i]['created_at']);
                      var inputDate = DateTime.parse(parseDate.toString());

                      var outputFormat = DateFormat('d MMM y');
                      var outputDate = outputFormat.format(inputDate);

                      //generate class list
                      String classListString = '';
                      if (this.noticeList[i]['classes'] != null) {
                        // classList = this.noticeList[i]['classes'].toList().join(', ');
                        List classList = this.noticeList[i]['classes'].toList();

                        classList.forEach((classItem) {
                          if (classListString == '') {
                            classListString += classItem['class_code'];
                          } else {
                            classListString += ', ' + classItem['class_code'];
                          }
                        });
                      }
                      return GestureDetector(
                        onTap: () async {
                          _parentRepository
                              .markNoticeRead(this.noticeList[i]['id']);
                          // print("ininiii");
                          Navigator.of(context).push(
                              MaterialPageRoute<NoticeDetailScreen>(
                                  builder: (_) => BlocProvider.value(
                                      value: BlocProvider.of<
                                          ParentnoticeboardlisingBloc>(context),
                                      child: RepositoryProvider.value(
                                        // create: (context) => _teacherRepository,
                                        value: _parentRepository,
                                        child: NoticeDetailScreen(
                                            notice: this.noticeList[i]),
                                      ))));
                        },
                        child: Container(
                          height: 9 * SizeConfig.heightMultiplier,
                          child: Card(
                            color: Color(0XFFF6F6F6),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: BorderSide(
                                  width: 2,
                                  color: (this.noticeList[i]['read'] ==
                                          false) // highli
                                      ? Color.fromARGB(255, 231, 70, 70)
                                      : Color(0XFFF6F6F6)),
                              // jika id ini sama dengan 0
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: EdgeInsets.only(left: 15.0),
                                  child: Text(
                                    (this
                                                .noticeList[i]['translations']
                                                .toString() !=
                                            '[]'
                                        ? this
                                            .noticeList[i]['translations'][0]
                                                ['title']
                                            .toString()
                                        : "need to be translated"),
                                    overflow: TextOverflow.ellipsis,
                                    style: CustomTextStyle.boldLittleTitle(
                                        context),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      top: 0.0, left: 15.0, right: 15.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.55,
                                            child: Text(
                                              classListString,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 2,
                                              style: CustomTextStyle.silentText(
                                                  context),
                                            ),
                                          )
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            outputDate,
                                            style: CustomTextStyle.silentText(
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
                      if (this.reachedLastItemForNoticeList == false) {
                        return customLoadingScreen();
                      } else {
                        return SizedBox(
                          height: 0,
                        );
                      }
                    }
                  });
            },
          ),
        ),
      ),
    );
  }
}
