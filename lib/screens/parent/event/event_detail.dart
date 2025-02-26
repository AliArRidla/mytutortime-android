import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/eventBlocs/eventListing/parenteventlisting_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
// import 'package:mytutortime/repositories/parent_repository.dart';
// import 'package:mytutortime/screens/parent/event/event_booking.dart';
import 'package:mytutortime/screens/parent/event/event_choose_student.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:http/http.dart' as http;

class ParentEventDetailPage extends StatefulWidget {
  final dynamic event;
  final bool isUpcoming;
  final dynamic bookingDetails;
  const ParentEventDetailPage(
      {required this.event,
      required this.isUpcoming,
      this.bookingDetails,
      Key? key})
      : super(key: key);

  @override
  _ParentEventDetailPageState createState() => _ParentEventDetailPageState();
}

class _ParentEventDetailPageState extends State<ParentEventDetailPage> {
  String imageUrl = '';
  double totalAmoutnPaid = 0;
  var negara;
  var title;
  var desc;

  @override
  void initState() {
    super.initState();
    loadImages();
  }

  Future<void> loadImages() async {
    if (widget.event['images'] != null) {
      try {
        var imageArray = jsonDecode(widget.event['images']);
        if (imageArray['url'] != null && imageArray['url'] != '') {
          // Cek status code sebelum mengatur imageUrl
          var response = await http.head(Uri.parse(imageArray['url']));
          if (response.statusCode == 200) {
            // Gambar dapat diakses, atur imageUrl seperti biasa
            setState(() {
              imageUrl = imageArray['url'];
            });
          } else {
            // Gambar tidak dapat diakses, atur imageUrl menjadi string kosong
            setState(() {
              imageUrl = '';
            });
          }
        }
      } catch (e) {
        // Tangkap kesalahan jika terjadi, dan atur imageUrl menjadi string kosong
        setState(() {
          imageUrl = '';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // print('event details');
    // print(widget.event);
    if (context.locale.toString() == 'en_US') {
      negara = 'en';
    } else if (context.locale.toString() == 'zh_Hant') {
      negara = 'tc';
    } else {
      negara = 'sc';
    }
    // print(context.locale);
    if (widget.event['translations'] != [] &&
        widget.event['translations'].isNotEmpty) {
      print(widget.event);
      if (widget.event['title'] == null) {
        var translate = widget.event['translations']
            .where((translation) => translation['locale'] == negara)
            .toList();
        // title = 'Default Title Apps';
        // desc = 'Default Desc Apps';

        // print(translate.toString());
        title = translate[0]['title'];
        desc = translate[0]['description'];
      } else {
        title = this.widget.event['title'];
        desc = this.widget.event['description'];
      }
    } else {
      print(widget.event);
      title = 'old data';
      desc = 'old data';
    }

    // print(widget.event['total_tickets_remaining']);

    // if (widget.event['images'] != null) {
    //   var imageArray = jsonDecode(widget.event['images']);
    //   if (imageArray['url'] != null && imageArray['url'] != '') {
    //     this.imageUrl = imageArray['url'];
    //   }
    // }

    if (widget.isUpcoming == false) {
      if (widget.bookingDetails['total_amount'] != null) {
        this.totalAmoutnPaid = widget.bookingDetails['total_amount'] / 100;
      }
    }

    return BlocProvider.value(
      value: BlocProvider.of<ParenteventlistingBloc>(context),
      // create: (context) => SubjectBloc(),
      child: BlocListener<ParenteventlistingBloc, ParenteventlistingState>(
        listener: (context, state) {
          // TODO: implement listener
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
                widget.isUpcoming == true
                    ? 'parent_events_flow.upcoming_event'.tr()
                    : 'parent_events_flow.booked_event'.tr(),
                style: CustomTextStyle.appBarTitleBlack(context),
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  imageUrl != ''
                      ? Container(
                          width: MediaQuery.of(context).size.width,
                          height: 33 * SizeConfig.heightMultiplier,
                          child: Image.network(
                            this.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        )
                      : SizedBox(),
                  Container(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Container(
                          child: Text(
                            title ?? "",
                            style: CustomTextStyle.boldSmallTitle(context),
                          ),
                        ),
                        this.widget.isUpcoming == true &&
                                this.widget.event['is_recommended'] == 1
                            ? Container(
                                padding: EdgeInsets.only(
                                    top: 1 * SizeConfig.heightMultiplier,
                                    bottom: 2 * SizeConfig.heightMultiplier),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Icon(
                                          Icons.star_rate_rounded,
                                          color: Color(0XFFFFCA34),
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text('parent_events_flow.recommended'
                                            .tr())
                                      ],
                                    )
                                  ],
                                ))
                            : SizedBox(),
                        this.widget.isUpcoming == false
                            ? Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 2 * SizeConfig.heightMultiplier,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 4,
                                          child: Container(
                                              margin: EdgeInsets.only(
                                                  right: 20.0 *
                                                      SizeConfig
                                                          .widthMultiplier),
                                              child: Text(
                                                'parent_events_flow.no_of_tickets_booked'
                                                    .tr(),
                                                style: CustomTextStyle
                                                    .silentTextLabel(context),
                                              )),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Column(
                                                children: [
                                                  Icon(
                                                    TutorTimeIcons.ticket_svg,
                                                    size: 5 *
                                                        SizeConfig
                                                            .textMultiplier,
                                                    color: Color(0XFF0071BB),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                children: [
                                                  Text(
                                                    ' x ${widget.bookingDetails["booked_ticket_count"]}',
                                                    style: TextStyle(
                                                        color: Colors.white),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    // Text('You have booked this event', style: CustomTextStyle.bodyTextLight(context),),

                                    SizedBox(
                                      height: 2 * SizeConfig.heightMultiplier,
                                    )
                                  ],
                                ),
                              )
                            : SizedBox(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 20.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_events_flow.detail_page_label_date'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                this.widget.event['start_date'],
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 20.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_events_flow.detail_page_label_time'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                '${this.widget.event['start_time']} - ${this.widget.event['end_time']}',
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 20.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_events_flow.detail_page_label_location'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                this.widget.event['location'],
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 20.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_events_flow.detail_page_label_teacher'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                this.widget.event['incharge_name'],
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 20.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_events_flow.detail_page_label_fee'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                'parent_events_flow.detail_page_label_fee_hkd'
                                        .tr() +
                                    this.widget.event['price'] +
                                    'parent_events_flow.detail_page_label_fee_per_person'
                                        .tr(),
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        widget.isUpcoming == false
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                        margin: EdgeInsets.only(
                                            right: 20.0 *
                                                SizeConfig.widthMultiplier),
                                        child: Text(
                                          'parent_events_flow.total_amount_paid'
                                              .tr(),
                                          style:
                                              CustomTextStyle.silentTextLabel(
                                                  context),
                                        )),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Text(
                                      'HKD ${this.totalAmoutnPaid.toString()}',
                                      style: CustomTextStyle.bodyTextLight(
                                          context),
                                    ),
                                  )
                                ],
                              )
                            : SizedBox(),
                        widget.isUpcoming == false
                            ? SizedBox(
                                height: 2 * SizeConfig.heightMultiplier,
                              )
                            : SizedBox(),
                        widget.isUpcoming == true
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                        margin: EdgeInsets.only(
                                            right: 20.0 *
                                                SizeConfig.widthMultiplier),
                                        child: Text(
                                          'parent_events_flow.detail_page_label_no_of_tickets'
                                              .tr(),
                                          style:
                                              CustomTextStyle.silentTextLabel(
                                                  context),
                                        )),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Text(
                                      'parent_events_flow.detail_page_label_no_of_tickets_max'
                                              .tr() +
                                          this
                                              .widget
                                              .event['max_tickets_per_user']
                                              .toString() +
                                          'parent_events_flow.detail_page_label_per_family'
                                              .tr(),
                                      style: CustomTextStyle.bodyTextLight(
                                          context),
                                    ),
                                  )
                                ],
                              )
                            : SizedBox(),
                        SizedBox(
                          height: 4 * SizeConfig.heightMultiplier,
                        ),
                        Container(
                          child: Text(
                            desc ?? "",
                            style: CustomTextStyle.bodyTextLight(context),
                          ),
                        ),
                        SizedBox(
                          height: 4 * SizeConfig.heightMultiplier,
                        ),
                        widget.isUpcoming == true
                            ? Align(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  height: 5.5 * SizeConfig.heightMultiplier,
                                  width: 70 * SizeConfig.widthMultiplier,
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStateProperty.all(
                                                  Color(0XFF0071BB))),
                                      onPressed: () {
                                        if (widget.event[
                                                'total_tickets_remaining'] ==
                                            0) {
                                          // print("ticket habis");

                                          // 9 < 1
                                          //1 < 10
                                          // 4 < 3 == false
                                        } else {
                                          // disini
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute<
                                          //             ParentEventBookingPage>(
                                          //         builder: (_) =>
                                          //             BlocProvider.value(
                                          //                 value: BlocProvider
                                          //                     .of<ParenteventlistingBloc>(
                                          //                         context),
                                          //                 child:
                                          //                     RepositoryProvider
                                          //                         .value(
                                          //                   // create: (context) => _teacherRepository,
                                          //                   value: RepositoryProvider
                                          //                       .of<ParentRepository>(
                                          //                           context),
                                          //                   child:
                                          //                       ParentEventBookingPage(
                                          //                           event: this
                                          //                               .widget
                                          //                               .event),
                                          //                 ))));

                                          // Navigator.of(context).push(MaterialPageRoute<
                                          //                 ParentEventDetailPage>(
                                          //             builder: (_) =>
                                          //                 BlocProvider.value(
                                          //                     value: BlocProvider
                                          //                         .of<ParenteventlistingBloc>(
                                          //                             context),
                                          //                     child:
                                          //                         RepositoryProvider
                                          //                             .value(
                                          //                       // create: (context) => _teacherRepository,
                                          //                       value:
                                          //                           _parentRepository,
                                          //                       child: ParentEventDetailPage(
                                          //                           event: this
                                          //                                   .eventList[
                                          //                               reverseIndex],
                                          //                           isUpcoming:
                                          //                               true),
                                          //                     ))));

                                          Navigator.of(context)
                                              .push(MaterialPageRoute(
                                            builder: (context) =>
                                                ParentEventChooseStudent(
                                              event: this.widget.event,
                                              isUpcoming: true,
                                            ),
                                          ));
                                        }
                                        // Navigator.of(context).push(MaterialPageRoute<TeacherCreateNoticeSelectClass>(
                                        //     builder: (_) => BlocProvider.value(
                                        //         value: BlocProvider.of<TeachernoticeboardlistingBloc>(context),
                                        //         child: RepositoryProvider.value(
                                        //           // create: (context) => _teacherRepository,
                                        //           value: _teacherRepository,
                                        //           child: TeacherCreateNoticeSelectClass(),
                                        //         ))));
                                      },
                                      child: Text(
                                        'parent_events_flow.detail_page_book_btn'
                                            .tr(),
                                        style: (widget.event[
                                                    'total_tickets_remaining'] >
                                                0)
                                            ? CustomTextStyle
                                                .floatingActionButtonText(
                                                    context)
                                            : CustomTextStyle
                                                    .floatingActionButtonText(
                                                        context)
                                                .copyWith(color: Colors.grey),
                                      )),
                                ),
                              )
                            : SizedBox(),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
