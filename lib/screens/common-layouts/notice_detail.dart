import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/noticeboardBlocs/noticeboardListing/parentnoticeboardlising_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/noticeboardListing/teachernoticeboardlisting_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/common-layouts/image_detail_page.dart';
import 'package:mytutortime/screens/common-layouts/notice_detail_form.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
// import 'package:open_document/open_document.dart';
// import 'package:open_document/open_document_exception.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_linkify/flutter_linkify.dart';

class NoticeDetailScreen extends StatefulWidget {
  final Map<dynamic, dynamic> notice;
  const NoticeDetailScreen({required this.notice, Key? key}) : super(key: key);

  @override
  _NoticeDetailScreenState createState() => _NoticeDetailScreenState();
}

class _NoticeDetailScreenState extends State<NoticeDetailScreen> {
  // List<dynamic> attachments = [];
  ParentRepository _parentRepository = ParentRepository();
  TeacherRepository _teacherRepository = TeacherRepository();
  String _platformVersion = 'Unknown';
  dynamic desc = '';
  dynamic attachments = 'null';
  List<dynamic> photos = [];
  String notice_created_date = '';
  dynamic form;
  String filePath = '';
  String target = '';
  int? roleId;

  Future<dynamic> getRole() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      var userDataString = prefs.getString('user')!;
      var userData = json.decode(userDataString);
      roleId = userData['roleId'];
      return roleId;
    } else {
      // print('no local user data found!');
    }
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override 
  Widget build(BuildContext context) {
    setState(() {
      getRole();
    });
    // // print('reached notice detail page');
    // // print(widget.notice['translations'][0]['title']);

    // // print('attachement length');
    if (widget.notice['translations'][0]['title'] != null) {
      // // print("asasasa");
      // // print(widget.notice['attachment']);
      this.desc = widget.notice['translations'][0]['description'];
    } else {
      this.desc = widget.notice['description'];
      // // print(widget.notice);
    }

    if (widget.notice['form_id'] != null) {
      this.form = widget.notice['form_id'];
    } else {
      // // print("====================== ini kosong ======================");
      // // print("form not included");
    }

    if (widget.notice['attachment'] != null) {
      // // print("asasasa");
      // // print(widget.notice['attachment']);
      this.attachments = widget.notice['attachment'];
    }

    if (widget.notice['images'] != null) {
      // // print(widget.notice['images']);
      this.photos = widget.notice['images'].toList();
    }

    // // print(this.attachments.length);

    //classes
    if (widget.notice['class_name'] != null) {
      // // print('classes found');
      // // print(widget.notice['classes']);
      target = widget.notice['class_name'];
      // if (widget.notice['classes'].length > 0) {
      //   List<String> classCodes = [];
      //   for (final classItem in widget.notice['classes']) {
      //     classCodes.add(classItem['class_code']);
      //   }
      //   target = classCodes.join(', ');
      // } else {
      //   target = "School wide";
      // }
    } else {
      // print('classes exists');
    }

    var parseDate = new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
        .parse(this.widget.notice['created_at']);
    var inputDate = DateTime.parse(parseDate.toString());

    var outputFormat = DateFormat('d MMM y');
    var outputDate = outputFormat.format(inputDate);
    this.notice_created_date = outputDate;

    // print(outputDate);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ParentnoticeboardlisingBloc(parentRepository: _parentRepository)
                ..add(ParentnoticeboardlisingInitEvent()),
        ),
        BlocProvider(
            create: (context) => TeachernoticeboardlistingBloc(
                teacherRepository: _teacherRepository)
              ..add(TeachernoticeboardlistingInitialEvent())),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
          backgroundColor: Color(0XFFFFFFFF),
          leading: IconButton(
            icon: Icon(Icons.chevron_left_sharp),
            onPressed: () {
              // update the data
              // BlocProvider.of(context)
              // // print(roleId);
              if (roleId == 4) {
                Navigator.of(context).pop();
                // parent
                BlocProvider.of<ParentnoticeboardlisingBloc>(context)
                  ..add(ParentnoticeboardlisingInitEvent());
              } else {
                Navigator.of(context).pop();
                BlocProvider.of<TeachernoticeboardlistingBloc>(context)
                  ..add(
                    TeachernoticeboardlistingInitialEvent(),
                  );
              }
            },
          ),
          elevation: 0.0,
          centerTitle: true,
          title: Text(
            'noticeboard_detail_screen.page_title'.tr(),
            style: CustomTextStyle.appBarTitleBlack(context),
          ),
        ),
        body: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.all(22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      (widget.notice['translations'].toString() != '[]'
                          ? widget.notice['translations'][0]['title'].toString()
                          : "need to be translated"),
                      style: CustomTextStyle.pageTitle(context),
                    ),
                  ),
                  // Expanded(
                  //   flex: 1,
                  //   child: IconButton(alignment: Alignment.centerRight, onPressed: () {}, icon: Icon(Icons.flag_outlined)),
                  // )
                ],
              ),
              Container(
                margin: EdgeInsets.only(top: 7),
                child: Text(
                  // notice_created_date + '  |  All Classes (Alexandra, Alanis, Loren) |  by Admin ',
                  notice_created_date + ' | ' + target,
                  style: CustomTextStyle.silentTextDateMultiline(context),
                ),
              ),
              SizedBox(
                height: 2 * SizeConfig.heightMultiplier,
              ),
              Container(
                child: Linkify(
                    onOpen: (link) async {
                      if (await canLaunch(link.url)) {
                        await launch(link.url);
                      } else {
                        throw 'Could not launch //';
                      }
                    },
                    text: desc ?? "",
                    style: CustomTextStyle.bodyTextLight(context),
                    linkStyle: TextStyle(color: Colors.blue)),
              ),
              SizedBox(
                height: 2 * SizeConfig.heightMultiplier,
              ),
              this.photos.length > 0
                  ? Container(
                      child: this.photos.length > 1
                          ? Text(
                              this.photos.length.toString() +
                                  'noticeboard_detail_screen.photos_attached'
                                      .tr(),
                              style: CustomTextStyle.silentText(context),
                            )
                          : Text(
                              this.photos.length.toString() +
                                  'noticeboard_detail_screen.photo_attached'
                                      .tr(),
                              style: CustomTextStyle.silentText(context)),
                    )
                  : SizedBox(),
              this.photos.length > 0
                  ? Container(
                      height: 12 * SizeConfig.heightMultiplier,
                      // color: Colors.red,
                      child: Row(
                        children: [
                          Expanded(
                            child: ListView.builder(
                                itemCount: this.photos.length,
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                itemBuilder: (ctx, i) {
                                  // if(this.attachments[i].contains('.pdf')){
                                  return Container(
                                    padding: EdgeInsets.all(8.0),
                                    // color: Colors.red,
                                    child: GestureDetector(
                                      child: Container(
                                        // color: Colors.blue,
                                        // padding: EdgeInsets.all(10.0),
                                        width: 30 * SizeConfig.widthMultiplier,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10)),
                                          child: Image.network(
                                            this.photos[i]['image_url'],
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            height: double.infinity,
                                          ),
                                        ),
                                      ),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ImageDetailPage(
                                                      imageUrl: this
                                                          .photos[i]
                                                              ['image_url']
                                                          .toString())),
                                        );
                                      },
                                    ),
                                  );
                                }),
                          ),
                        ],
                      ),
                    )
                  : SizedBox(),
              SizedBox(
                height: 4 * SizeConfig.heightMultiplier,
              ),
              Text(
                (this.attachments != 'null')
                    ? 'noticeboard_detail_screen.attachments_attached'.tr()
                    : "",
                style: CustomTextStyle.silentText(context),
              ),
              IconButton(
                icon: (this.attachments != 'null')
                    ? this.attachments.contains('.pdf')
                        ? Icon(TutorTimeIcons.icons_invoice_pdf,
                            size: 7 * SizeConfig.textMultiplier,
                            color: Color.fromARGB(255, 218, 49, 49))
                        : Icon(TutorTimeIcons.noun_document_791786,
                            size: 7 * SizeConfig.textMultiplier,
                            color: Color(0XFF0071BB))
                    : SizedBox(),
                onPressed: () async {
                  if (this.attachments != 'null') {
                    // launch(this.attachments);

                    // var url = Uri.parse(this.attachments);
                    // print("file clicked");
                    // print(this.attachments);
                    if (this.attachments.contains('.doc') ||
                        this.attachments.contains('.docx')) {
                      // _pushScreen();
                      var url = Uri.parse(this.attachments);
                      _launchInBrowser(url);
                      // // print("this is doc");
                    } else if (this.attachments.contains('.pdf')) {
                      // print("this is pdf");
                      // print(this.attachments);
                      var url = Uri.parse(this.attachments);
                      _launchInBrowser(url);
                    }
                    // // print(this.attachments.hashCode == 1);
                    // OpenFilex.open(this.attachments);
                    // OpenFile.open("/sdcard/example.pdf");
                  } else {
                    // print("errorrrr");
                  }
                },
              ),
              SizedBox(
                height: 3 * SizeConfig.heightMultiplier,
              ),
              this.form != null
                  ? Center(
                      child: Container(
                          margin: EdgeInsets.only(
                              top: 1 * SizeConfig.heightMultiplier),
                          width: 70 * SizeConfig.widthMultiplier,
                          height: 5.5 * SizeConfig.heightMultiplier,
                          child: TextButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color(0xff0071BB))),
                            child: Text('noticeboard_detail_screen.form_btn',
                                    style: CustomTextStyle.buttonText(context))
                                .tr(),
                            onPressed: () {
                              //  Navigator.push(context, MaterialPageRoute(builder: builder))

                              if (roleId == 4) {
                                Navigator.of(context).push(MaterialPageRoute<
                                        NoticeDetailForm>(
                                    builder: (_) => BlocProvider.value(
                                        value: BlocProvider.of<
                                                ParentnoticeboardlisingBloc>(
                                            context),
                                        child: RepositoryProvider.value(
                                          // create: (context) => _teacherRepository,
                                          value: _parentRepository,
                                          child: NoticeDetailForm(
                                            noticeDetails:
                                                widget.notice['form_id'],
                                            titleForm: widget.notice['title'],
                                          ),
                                        ))));
                              } else {
                                Navigator.of(context).push(MaterialPageRoute<
                                        NoticeDetailForm>(
                                    builder: (_) => BlocProvider.value(
                                        value: BlocProvider.of<
                                                TeachernoticeboardlistingBloc>(
                                            context),
                                        child: RepositoryProvider.value(
                                          // create: (context) => _teacherRepository,
                                          value: _teacherRepository,
                                          child: NoticeDetailForm(
                                            noticeDetails:
                                                widget.notice['form_id'],
                                            titleForm: widget.notice['title'],
                                          ),
                                        ))));
                              }
                            },
                          )),
                    )
                  : SizedBox(),
              SizedBox(
                height: 3 * SizeConfig.heightMultiplier,
              ),
            ],
          ),
        )),
      ),
    );
  }
}
