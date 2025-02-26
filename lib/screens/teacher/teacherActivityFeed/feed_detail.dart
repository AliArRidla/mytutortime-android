import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherActivityfeed/teacheractivityfeed_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/screens/common-layouts/image_detail_page.dart';
import 'package:mytutortime/screens/widgets/alert_dialogue.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class TeacherFeedDetail extends StatefulWidget {
  final int feedId;
  final String imageUrl;
  final String className;
  final String description;
  final List<dynamic>? tag;
  final List<dynamic>? childrenList;

  const TeacherFeedDetail(
      {required this.feedId,
      required this.className,
      required this.imageUrl,
      required this.description,
      this.tag,
      this.childrenList,
      Key? key})
      : super(key: key);

  @override
  _TeacherFeedDetailState createState() => _TeacherFeedDetailState();
}

class _TeacherFeedDetailState extends State<TeacherFeedDetail> {
  List<dynamic> tags = [];

  String childrenNames = '';

  showCustomAlertDialog(
      BuildContext context, TeacheractivityfeedBloc theBloc) async {
    // set up the buttons
    Widget cancelButton = TextButton(
      child: Text("teacher_activity_feed_page.cancel_btn".tr(),
          style: CustomTextStyle.bodyTextLight(context)),
      onPressed: () {
        // return null;
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: Text("teacher_activity_feed_page.confirm_delete_btn".tr(),
          style: CustomTextStyle.bodyTextLight(context)),
      onPressed: () {
        // return;
        print('confirm to delete');

        theBloc..add(TeacheractivityfeedDeleteFeed(widget.feedId));
        Navigator.of(context).pop();
      },
    );
    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(
        "teacher_activity_feed_page.delete_feed_confirmation".tr(),
        style: CustomTextStyle.bodyTextLight(context),
      ),
      // content: Text(""),
      actions: [
        cancelButton,
        continueButton,
      ],
    );
    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // print(' this imageUrl is');
    // print(widget.imageUrl);
    // print(widget.description);
    // print("""""object""""");
    // print(widget.tag![0]);

    // print(widget.childrenList.toString());

    if (widget.childrenList != null) {
      for (var i = 0; i < widget.childrenList!.length; i++) {
        String kidName = widget.childrenList![i]['first_name'] +
            ' ' +
            widget.childrenList![i]['last_name'];

        if (childrenNames != '') {
          childrenNames += ', ' + kidName;
        } else {
          childrenNames += kidName;
        }
      }
    }

    // if (widget.tag != null) {
    //   this.tags = jsonDecode(widget.tag);
    // }
    return BlocProvider.value(
      value: BlocProvider.of<TeacheractivityfeedBloc>(context),
      child: BlocListener<TeacheractivityfeedBloc, TeacheractivityfeedState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is TeacheractivityfeedDeleteSuccessful) {
            CustomSnackbarError.showErrorSnackbar(
                context, 'teacher_activity_feed_page.feed_deleted'.tr());
            BlocProvider.of<TeacheractivityfeedBloc>(context)
              ..add(TeacheractivityfeedEventInit());
            Navigator.of(context).pop();
          }

          if (state is TeacheractivityfeedDeleteFailed) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }
        },
        child: BlocBuilder<TeacheractivityfeedBloc, TeacheractivityfeedState>(
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(
                iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                backgroundColor: Color(0XFFFFFFFF),
                elevation: 0.5,
                centerTitle: true,
                title: Text(
                  'teacher_activity_feed_page.page_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.delete_outline),
                    onPressed: () async {
                      // print('deleting icon');
                      showCustomAlertDialog(context,
                          BlocProvider.of<TeacheractivityfeedBloc>(context));
                    },
                  )
                ],
              ),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => (ImageDetailPage(
                                  imageUrl: widget.imageUrl,
                                ))));
                      },
                      child: Container(
                        color: Colors.red,
                        height: 30 * SizeConfig.heightMultiplier,
                        width: MediaQuery.of(context).size.width,
                        child: Image.network(
                          widget.imageUrl,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 2 * SizeConfig.heightMultiplier,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          widget.tag != null &&
                                  widget.tag!.isNotEmpty &&
                                  widget.tag![0].length > 0
                              ? Container(
                                  alignment: Alignment.centerLeft,
                                  // padding: EdgeInsets.only(
                                  //   left: 5 *
                                  //       SizeConfig
                                  //           .widthMultiplier,
                                  // ),
                                  width: double.infinity,
                                  height: 2.5 * SizeConfig.heightMultiplier,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    shrinkWrap: true,
                                    itemCount: widget.tag!.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          right: 7,
                                        ),
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(2.0)),
                                          child: Container(
                                            color: Color(0xFFD69FD1),
                                            child: Padding(
                                                padding:
                                                    const EdgeInsets.all(3.0),
                                                child: Text(
                                                  widget.tag![index]
                                                      .toString()
                                                      .toUpperCase(),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Color(0xFFFFFFFF),
                                                      fontSize: 1.3 *
                                                          SizeConfig
                                                              .textMultiplier),
                                                )),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : SizedBox(),
                          SizedBox(
                            height: 2 * SizeConfig.heightMultiplier,
                          ),
                          Container(
                            child: Text(
                              widget.description,
                              style: CustomTextStyle.bodyTextLight(context),
                            ),
                          ),
                          SizedBox(
                            height: 6 * SizeConfig.heightMultiplier,
                          ),
                          Container(
                            child: Text(
                              childrenNames,
                              style: CustomTextStyle.bodyTextLight(context),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
