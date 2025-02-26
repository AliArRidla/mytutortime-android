import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/models/event.dart';
import 'package:mytutortime/size_config.dart';

class CalendarDetail extends StatefulWidget {
  final Event calendarEvent;
  const CalendarDetail({required this.calendarEvent, Key? key})
      : super(key: key);

  @override
  _CalendarDetailState createState() => _CalendarDetailState();
}

class _CalendarDetailState extends State<CalendarDetail> {
  late Event event;

  String appbarTitle = '';
  String displayDate = '';
  String displayDateBook = '';

  @override
  Widget build(BuildContext context) {
    this.event = widget.calendarEvent;
    // print(widget.calendarEvent.titleTranslate.toString());

    // displayDate = this.event.date!.day.toString() +
    //     '-' +
    //     this.event.date!.month.toString() +
    //     '-' +
    //     this.event.date!.year.toString();
    // displayDate = this.event.date!.day.toString() +
    //     '-' +
    //     this.event.date!.month.toString() +
    //     '-' +
    //     this.event.date!.year.toString();

    // // displayDateBook = this.event.bookByDate!.day.toString() +
    // //     '-' +
    // //     this.event.bookByDate!.month.toString() +
    // //     '-' +
    // //     this.event.bookByDate!.year.toString();

    // displayDateBook = this.event.bookByDate?.day.toString() ?? 'N/A';
    // displayDateBook += '-' + (this.event.bookByDate?.month.toString() ?? 'N/A');
    // displayDateBook += '-' + (this.event.bookByDate?.year.toString() ?? 'N/A');

    displayDate =
        '${event.date?.day ?? 'N/A'}-${event.date?.month ?? 'N/A'}-${event.date?.year ?? 'N/A'}';

    displayDateBook =
        '${event.bookByDate?.day ?? 'N/A'}-${event.bookByDate?.month ?? 'N/A'}-${event.bookByDate?.year ?? 'N/A'}';

    // displayDateBook = this.event.bookByDate!.day.toString() +
    //     '-' +
    //     this.event.bookByDate!.month.toString() +
    //     '-' +
    //     this.event.bookByDate!.year.toString();
    var judul = this.event.title;
    var deskripsi = this.event.description;
    // print("maju " + this.event.title);
    String kode = context.locale.toString();

    if (context.locale != null) {
      if (kode == 'en_US') {
        kode = 'en';
      } else if (kode == 'zh_Hant') {
        kode = 'tc';
      } else {
        kode = 'sc';
      }
    } else {
      kode = 'sc';
    }

    for (var i = 0; i < 3; i++) {
      // print(this.event.titleTranslate);
      if (this.event.titleTranslate == null) {
        judul = this.event.title;
        deskripsi = this.event.description;
      } else {
        // print("cobaa");
        if (this.event.titleTranslate[i]['locale'] == kode) {
          judul = this.event.titleTranslate[i]['class_name'];
          if (judul == null && this.event.type == 'event') {
            // print(judul);
            judul = this.event.titleTranslate[i]['title'];
          } else if (this.event.type == 'class') {
            judul = this.event.titleTranslate[i]['class_name'];
          } else {
            judul = "The title need to be added";
            // print(this.event.type);
          }
          deskripsi = this.event.titleTranslate[i]['class_description'];
        } else {
          // print("salah " + this.event.titleTranslate[i]['locale']);
        }
      }
    }

    switch (this.event.type) {
      case ("class"):
        this.appbarTitle =
            'parent_calendar_page.detail_page_title_class_type'.tr();
        // print(this.event.titleTranslate.toString());
        break;
      case ("event"):
        this.appbarTitle =
            'parent_calendar_page.detail_page_title_event_type'.tr();
        break;
      default:
        this.appbarTitle =
            'parent_calendar_page.detail_page_title_reminder_type'.tr();
    }

    return Scaffold(
      backgroundColor: Color(0XFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0XFFFFFFFF),
        elevation: 0,
        centerTitle: true,
        title: Text(
          this.appbarTitle,
          style: CustomTextStyle.appBarTitleBlack(context),
        ),
        leading: IconButton(
          icon: Icon(Icons.chevron_left_sharp),
          color: Color(0XFFEC1C24),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                judul ?? '',
                style: CustomTextStyle.pageSubtitle(context),
              ),
              (this.event.type == "event"
                  ? SizedBox()
                  : SizedBox(
                      height: 2 * SizeConfig.heightMultiplier,
                    )),
              (this.event.studentNames != ''
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Container(
                              margin: EdgeInsets.only(
                                  right: 20.0 * SizeConfig.widthMultiplier),
                              child: Text(
                                'parent_calendar_page.detail_page_label_student'
                                    .tr(),
                                style: CustomTextStyle.silentTextLabel(context),
                              )),
                        ),
                        Expanded(
                          flex: 6,
                          child: Text(
                            this.event.studentNames != ''
                                ? this.event.studentNames!
                                : "",
                            style: CustomTextStyle.bodyTextLight(context),
                          ),
                        ),
                      ],
                    )
                  : SizedBox()),
              SizedBox(
                height: 1.5 * SizeConfig.heightMultiplier,
              ),
              (this.event.type == "event" && this.event.type != "class"
                  ? Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 10.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_calendar_page.detail_page_label_book_before'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                displayDateBook,
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 1.5 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: EdgeInsets.only(
                                      right: 10.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'parent_calendar_page.detail_page_label_event_date'
                                        .tr(),
                                    style: CustomTextStyle.silentTextLabel(
                                        context),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Text(
                                displayDate,
                                style: CustomTextStyle.bodyTextLight(context),
                              ),
                            )
                          ],
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Container(
                              margin: EdgeInsets.only(
                                  right: 20.0 * SizeConfig.widthMultiplier),
                              child: Text(
                                'parent_calendar_page.detail_page_label_date'
                                    .tr(),
                                style: CustomTextStyle.silentTextLabel(context),
                              )),
                        ),
                        Expanded(
                          flex: 6,
                          child: Text(
                            displayDate,
                            style: CustomTextStyle.bodyTextLight(context),
                          ),
                        )
                      ],
                    )),
              SizedBox(
                height: 1.5 * SizeConfig.heightMultiplier,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                        margin: EdgeInsets.only(
                            right: 15.0 * SizeConfig.widthMultiplier),
                        child: Text(
                          'parent_calendar_page.detail_page_label_time'.tr(),
                          style: CustomTextStyle.silentTextLabel(context),
                        )),
                  ),
                  Expanded(
                    flex: 6,
                    child: Text(
                      '${this.event.startTime} - ${this.event.endTime}',
                      style: CustomTextStyle.bodyTextLight(context),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 1.5 * SizeConfig.heightMultiplier,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                        margin: EdgeInsets.only(
                            right: 15.0 * SizeConfig.widthMultiplier),
                        child: Text(
                          'parent_calendar_page.detail_page_label_location'
                              .tr(),
                          style: CustomTextStyle.silentTextLabel(context),
                        )),
                  ),
                  Expanded(
                    flex: 6,
                    child: Text(
                      this.event.location != '' ? this.event.location! : '',
                      style: CustomTextStyle.bodyTextLight(context),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 1.5 * SizeConfig.heightMultiplier,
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
                          'parent_calendar_page.detail_page_label_teacher'.tr(),
                          style: CustomTextStyle.silentTextLabel(context),
                        )),
                  ),
                  Expanded(
                    flex: 6,
                    child: Text(
                      (this.event.teacherName == null)
                          ? ''
                          : this.event.teacherName,
                      style: CustomTextStyle.bodyTextLight(context),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 7 * SizeConfig.heightMultiplier,
              ),
              Container(
                child: Text(
                  deskripsi ?? '',
                  style: CustomTextStyle.bodyTextLight(context),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
