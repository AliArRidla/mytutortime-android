import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/eventBlocs/eventListing/parenteventlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/drawer_menu.dart';
import 'package:mytutortime/screens/parent/event/event_detail.dart';
import 'package:mytutortime/size_config.dart';

class ParentEventListing extends StatefulWidget {
  const ParentEventListing({Key? key}) : super(key: key);

  @override
  _ParentEventListingState createState() => _ParentEventListingState();
}

class _ParentEventListingState extends State<ParentEventListing> {
  ParentRepository _parentRepository = ParentRepository();

  List<dynamic> eventList = [];
  List<dynamic> bookedEventList = [];
  var j = 0;
  var id = 0;
  var negara = 'en';

  void refreshPage(ParenteventlistingBloc theBloc) async {
    theBloc..add(ParenteventlistingInitEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ParenteventlistingBloc(parentRepository: _parentRepository)
            ..add(ParenteventlistingInitEvent()),
      child: DefaultTabController(
        length: 2,
        child: BlocListener<ParenteventlistingBloc, ParenteventlistingState>(
          listener: (context, state) {
            // TODO: implement listener

            if (state is ParenteventlistingLoaded) {
              this.eventList = state.eventList;
              // print(this.eventList);
              for (var i = 0; i < state.bookedEventList.length; i++) {
                if (state.bookedEventList[i]['event'] != null) {
                  j += 1;
                  id = state.bookedEventList[i]['id'];
                  this.bookedEventList.add(state.bookedEventList[i]);
                  // this.bookedEventList.toSet().toList();
                }
              }
              // print("========================");
              // print(this.bookedEventList.length);
              // print(this.bookedEventList);
              this.bookedEventList.toSet().toList();
              // // print(this.bookedEventList.toSet().toList().length);
              // // print("========================");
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
                    // Navigator.push(context,
                    //     MaterialPageRoute(builder: (context) => DrawerMenu()));
                  },
                ),
                elevation: 0.0,
                centerTitle: true,
                title: Text(
                  'parent_events_flow.page_title'.tr(),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                bottom: TabBar(
                    unselectedLabelColor: Color(0XFFC1C1C1),
                    // indicatorColor: Colors.blue,
                    labelStyle: CustomTextStyle.redShortTitle(context),
                    labelPadding: EdgeInsets.all(4.0),
                    labelColor: Color(0XFFEC1C24),
                    tabs: [
                      Text('parent_events_flow.upcoming_event'.tr()),
                      Text('parent_events_flow.booked_event'.tr())
                    ]),
              ),
              body:
                  BlocBuilder<ParenteventlistingBloc, ParenteventlistingState>(
                builder: (context, state) {
                  if (state is ParenteventlistingLoading) {
                    return customLoadingScreen();
                  }
                  return TabBarView(
                    children: [
                      Tab(
                          child: eventList.length < 1
                              ? RefreshIndicator(
                                  onRefresh: () async {
                                    //  // print('testing');
                                    // return;
                                    refreshPage(
                                        BlocProvider.of<ParenteventlistingBloc>(
                                            context));
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        height:
                                            20 * SizeConfig.heightMultiplier,
                                      ),
                                      Container(
                                          width:
                                              35 * SizeConfig.widthMultiplier,
                                          height:
                                              20 * SizeConfig.heightMultiplier,
                                          child: Image.asset(
                                            'assets/images/no-events.png',
                                            fit: BoxFit.contain,
                                          )),
                                      // SizedBox(
                                      //   height: 2 * SizeConfig.heightMultiplier,
                                      // ),
                                      Container(
                                        // color: Colors.red,
                                        child: Text(
                                          'parent_events_flow.no_events'.tr(),
                                          style: CustomTextStyle
                                              .mediumPlaceholderText(context),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              : RefreshIndicator(
                                  onRefresh: () async {
                                    bookedEventList = [];
                                    refreshPage(
                                        BlocProvider.of<ParenteventlistingBloc>(
                                            context));
                                  },
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: ListView.builder(
                                            itemCount: this.eventList.length,
                                            itemBuilder: (ctx, i) {
                                              int reverseIndex =
                                                  this.eventList.length - 1 - i;
                                              dynamic eventImageUrl = '';
                                              if (this.eventList[reverseIndex]
                                                      ['images'] !=
                                                  null) {
                                                dynamic imageArray = jsonDecode(
                                                    this.eventList[reverseIndex]
                                                        ['images']);
                                                eventImageUrl =
                                                    imageArray['url'];
                                              }

                                              if (context.locale.toString() ==
                                                  'en_US') {
                                                negara = 'en';
                                              } else if (context.locale
                                                      .toString() ==
                                                  'zh_Hant') {
                                                negara = 'tc';
                                              } else {
                                                negara = 'sc';
                                              }

                                              // Get the translations for the current locale
                                              var translations = this
                                                  .eventList[reverseIndex]
                                                      ['translations']
                                                  .where((translation) =>
                                                      translation['locale'] ==
                                                      negara)
                                                  .toList();

                                              // If translations for the current locale are not available, fall back to a default locale (e.g., 'en')
                                              if (translations.isEmpty) {
                                                translations = this
                                                    .eventList[reverseIndex]
                                                        ['translations']
                                                    .where((translation) =>
                                                        translation['locale'] ==
                                                        'en')
                                                    .toList();
                                              }

                                              // If there are still no translations, or if title and description are both null, use a default text
                                              var title = translations
                                                      .isNotEmpty
                                                  ? translations[0]['title']
                                                  : 'Default Title Apps'; // Replace 'Default Title' with your actual default text

                                              // print(context.locale.toString());

                                              return GestureDetector(
                                                onTap: () {
                                                  // print(
                                                  // '============ open event detail page ============');
                                                  Navigator.of(context).push(MaterialPageRoute<
                                                          ParentEventDetailPage>(
                                                      builder: (_) =>
                                                          BlocProvider.value(
                                                              value: BlocProvider
                                                                  .of<ParenteventlistingBloc>(
                                                                      context),
                                                              child:
                                                                  RepositoryProvider
                                                                      .value(
                                                                // create: (context) => _teacherRepository,
                                                                value:
                                                                    _parentRepository,
                                                                child: ParentEventDetailPage(
                                                                    event: this
                                                                            .eventList[
                                                                        reverseIndex],
                                                                    isUpcoming:
                                                                        true),
                                                              ))));
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                          // flex: 1,
                                                          child: Container(
                                                        margin:
                                                            EdgeInsets.all(4.0),
                                                        width: 4 *
                                                            SizeConfig
                                                                .widthMultiplier,
                                                        height: 20 *
                                                            SizeConfig
                                                                .widthMultiplier,
                                                        child: eventImageUrl !=
                                                                ''
                                                            ? ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child: Image
                                                                    .network(
                                                                  eventImageUrl,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ))
                                                            : Icon(Icons.event,
                                                                size: 14.0 *
                                                                    SizeConfig
                                                                        .widthMultiplier),
                                                      )),
                                                      Expanded(
                                                          flex: 3,
                                                          child: Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    5.0),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  '$title',
                                                                  style: CustomTextStyle
                                                                      .boldLittleTitle(
                                                                          context),
                                                                ),
                                                                // Text(
                                                                //   "test",
                                                                //   style: CustomTextStyle
                                                                //       .boldLittleTitle(
                                                                //           context),
                                                                // ),
                                                                SizedBox(
                                                                  height: 0.5 *
                                                                      SizeConfig
                                                                          .heightMultiplier,
                                                                ),
                                                                Text(
                                                                  this.eventList[
                                                                          reverseIndex]
                                                                      [
                                                                      'start_date'],
                                                                  style: CustomTextStyle
                                                                      .silentTextLabel(
                                                                          context),
                                                                )
                                                              ],
                                                            ),
                                                          ))
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),
                                      ),
                                    ],
                                  ),
                                )),
                      Tab(
                        child: bookedEventList.length > 0
                            ? RefreshIndicator(
                                onRefresh: () async {
                                  // // print('testing');
                                  bookedEventList = [];
                                  // return;
                                  refreshPage(
                                      BlocProvider.of<ParenteventlistingBloc>(
                                          context));
                                },
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: ListView.builder(
                                          itemCount:
                                              this.bookedEventList.length,
                                          itemBuilder: (ctx, i) {
                                            int reverseIndex =
                                                this.bookedEventList.length -
                                                    1 -
                                                    i;

                                            // print(bookedEventList[reverseIndex]['event']['translations']);
                                            var translations = this
                                                .bookedEventList[reverseIndex]
                                                    ['event']['translations']
                                                .where((translation) =>
                                                    translation['locale'] ==
                                                    negara)
                                                .toList();
                                            if (translations.isEmpty) {
                                              translations = this
                                                  .bookedEventList[reverseIndex]
                                                      ['event']['translations']
                                                  .where((translation) =>
                                                      translation['locale'] ==
                                                      'en')
                                                  .toList();
                                            }

                                            var titleBooked =
                                                translations.isNotEmpty
                                                    ? translations[0]['title']
                                                    : 'Default Title Apps';
                                            // var imageArray = jsonDecode(bookedEventList[reverseIndex]['event']['images']);
                                            // // print("=======================");
                                            // // print(bookedEventList);
                                            // // print("=======================");
                                            String eventImageUrl = '';

                                            if (this.bookedEventList[
                                                    reverseIndex]['event'] ==
                                                null) {
                                              eventImageUrl = "";
                                            } else {
                                              if (this.bookedEventList[
                                                          reverseIndex]['event']
                                                      ['images'] ==
                                                  null) {
                                                eventImageUrl = "";
                                              } else {
                                                dynamic imageArray = jsonDecode(
                                                    this.bookedEventList[
                                                            reverseIndex]
                                                        ['event']['images']);
                                                eventImageUrl =
                                                    imageArray['url'];
                                                eventImageUrl = '';
                                                // print("test");
                                                // print(eventImageUrl);
                                              }
                                            }
                                            return GestureDetector(
                                              onTap: () {
                                                // print('open event detail page');
                                                Navigator.of(context).push(MaterialPageRoute<
                                                        ParentEventDetailPage>(
                                                    builder: (_) =>
                                                        BlocProvider.value(
                                                            value: BlocProvider
                                                                .of<ParenteventlistingBloc>(
                                                                    context),
                                                            child:
                                                                RepositoryProvider
                                                                    .value(
                                                              // create: (context) => _teacherRepository,
                                                              value:
                                                                  _parentRepository,
                                                              child:
                                                                  ParentEventDetailPage(
                                                                event: bookedEventList[
                                                                        reverseIndex]
                                                                    ['event'],
                                                                isUpcoming:
                                                                    false,
                                                                bookingDetails:
                                                                    bookedEventList[
                                                                        i],
                                                              ),
                                                            ))));
                                              },
                                              child: Container(
                                                padding: EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                        // flex: 1,
                                                        child: Container(
                                                      margin:
                                                          EdgeInsets.all(4.0),
                                                      width: 5 *
                                                          SizeConfig
                                                              .widthMultiplier,
                                                      height: 20 *
                                                          SizeConfig
                                                              .widthMultiplier,
                                                      child: eventImageUrl != ''
                                                          ? ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.network(
                                                                eventImageUrl,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ))
                                                          : (bookedEventList[
                                                                          reverseIndex]
                                                                      [
                                                                      'event'] ==
                                                                  null)
                                                              ? SizedBox()
                                                              : Icon(
                                                                  Icons.event,
                                                                  size: 14.0 *
                                                                      SizeConfig
                                                                          .widthMultiplier),
                                                    )),
                                                    Expanded(
                                                        flex: 3,
                                                        child: Container(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  5.0),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                // (
                                                                // bookedEventList[reverseIndex]
                                                                //           [
                                                                //           'event'] ==
                                                                //       null)
                                                                //   ? ""
                                                                //   : bookedEventList[reverseIndex]
                                                                //           [
                                                                //           'event']
                                                                //       [
                                                                //       'title'],

                                                                titleBooked ??
                                                                    "",
                                                                style: CustomTextStyle
                                                                    .boldLittleTitle(
                                                                        context),
                                                              ),
                                                              SizedBox(
                                                                height: 0.5 *
                                                                    SizeConfig
                                                                        .heightMultiplier,
                                                              ),
                                                              Text(
                                                                (this.bookedEventList[reverseIndex]
                                                                            [
                                                                            'event'] ==
                                                                        null)
                                                                    ? ""
                                                                    : this.bookedEventList[reverseIndex]
                                                                            [
                                                                            'event']
                                                                        [
                                                                        'start_date'],
                                                                style: CustomTextStyle
                                                                    .silentTextLabel(
                                                                        context),
                                                              )
                                                            ],
                                                          ),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                            );
                                          }),
                                    ),
                                  ],
                                ),
                              )
                            : RefreshIndicator(
                                onRefresh: () async {
                                  // // print('testing');
                                  // return;
                                  refreshPage(
                                      BlocProvider.of<ParenteventlistingBloc>(
                                          context));
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Column(
                                      children: [
                                        SizedBox(
                                          height:
                                              20 * SizeConfig.heightMultiplier,
                                        ),
                                        Container(
                                            width:
                                                35 * SizeConfig.widthMultiplier,
                                            height: 20 *
                                                SizeConfig.heightMultiplier,
                                            child: Image.asset(
                                              'assets/images/no-events.png',
                                              fit: BoxFit.contain,
                                            )),
                                        Container(
                                          // color: Colors.red,
                                          child: Text(
                                            'parent_events_flow.no_events'.tr(),
                                            style: CustomTextStyle
                                                .mediumPlaceholderText(context),
                                          ),
                                        )
                                      ],
                                    ))

                                    // SizedBox(
                                    //   height: 2 * SizeConfig.heightMultiplier,
                                    // ),
                                  ],
                                ),
                              ),
                      )
                    ],
                  );
                },
              )),
        ),
      ),
    );
  }
}
