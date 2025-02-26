import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/checkinCheckoutHistory/checkincheckouthistory_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class CheckinCheckoutHistoryDetail extends StatefulWidget {
  final Child? student;

  const CheckinCheckoutHistoryDetail({this.student, Key? key})
      : super(key: key);

  @override
  _CheckinCheckoutHistoryDetailState createState() =>
      _CheckinCheckoutHistoryDetailState();
}

class _CheckinCheckoutHistoryDetailState extends State<CheckinCheckoutHistoryDetail> {

   
  List<dynamic> checkinList = [];
  List<dynamic> checkoutList = [];

  @override
  Widget build(BuildContext context) {

    String appBarTitle = widget.student!.firstName.toString() + "parent_checkin_checkout_history_listing_detail_page.page_title".tr();

    // print('reached checkin_checkout_detail page');
    // print('student id is : ${widget.student!.firstName}');
    return BlocProvider.value(
      value: BlocProvider.of<CheckincheckouthistoryBloc>(context)..add(CheckincheckouthistoryGetDetails(widget.student!.id!)),
      child:
          BlocListener<CheckincheckouthistoryBloc, CheckincheckouthistoryState>(
        listener: (context, state) {
          // TODO: implement listener
          if(state is CheckincheckouthistoryDetailsLoaded){
            checkinList = state.attendancesCheckinList;
            checkoutList = state.attendancesCheckoutList;                        
          }
          
        },
        child: BlocBuilder<CheckincheckouthistoryBloc, CheckincheckouthistoryState>(
          builder: (context, state) {

            // if(state is CheckincheckouthistoryDetailsLoading){

            // }
            return DefaultTabController(
              length: 2,
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  elevation: 0,
                  iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                  leading: IconButton(
                  icon: Icon(Icons.chevron_left_sharp),
                  onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  title: Text(appBarTitle,
                          style: CustomTextStyle.appBarTitleBlack(context)),
                  centerTitle: true,
                  backgroundColor: Color(0XFFFFFFFF),
                  bottom: TabBar(tabs: [
                    Text('parent_checkin_checkout_history_listing_detail_page.tab_checkin'.tr(), style: CustomTextStyle.redShortTitle(context),),
                    Text('parent_checkin_checkout_history_listing_detail_page.tab_checkout'.tr(), style: CustomTextStyle.redShortTitle(context),)
                  ],),
                ),
                body: state is CheckincheckouthistoryDetailsLoading ? 
                
                 Center(
                        child: Padding(
                          padding: EdgeInsets.only(),
                          child: CircularProgressIndicator(
                            color: Color(0XFFEC1C24),
                          ),
                        ),
                  ) :
                
                 TabBarView(
                  children: [
                    ListView.builder(
                      padding: EdgeInsets.only(bottom: 15.0),
                      shrinkWrap: true,
                        itemCount: checkinList.length,
                        itemBuilder: (context,i){

                          // DateTime dateTime = dateFormat.parse(checkinList[i]['attendance_datetime']);

                          DateTime dt = DateTime.parse(checkinList[i]['attendance_datetime']);
                          String thedate = dt.day.toString() +'/'+ dt.month.toString() + '/' + dt.year.toString();
                          String thetime = dt.hour.toString() + ':' + dt.minute.toString();

                          return Container(
                            margin: EdgeInsets.only(top: 3 * SizeConfig.heightMultiplier),
                            // height: 5 * SizeConfig.heightMultiplier,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      // padding: EdgeInsets.only(left: 4 * SizeConfig.widthMultiplier),
                                      child: Text(thedate))
                                  ], 
                                ),
                                Column(
                                  children: [
                                    Container(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          Column(
                                            children: [
                                              Icon(TutorTimeIcons.noun_thermometer_791644, color: Color(0XFFD69FD1),),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                                Text("${checkinList[i]['temperature']}°C")
                                            ],
                                          )

                                        ],
                                      ),
                                    )
                                  ], 
                                ),
                                Column(
                                  children: [
                                    Container(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Column(
                                            children: [
                                              Icon(Icons.av_timer_sharp, color: Color(0XFF94DB79),),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                                Text(thetime)
                                            ],
                                          )

                                        ],
                                      ),
                                    )
                                  ], 
                                ),
                              ]
                            ),
                          );
                        }
                    ),
                    Column(
                      children: [
                        ListView.builder(
                          shrinkWrap: true,
                            itemCount: checkoutList.length,
                            itemBuilder: (context,i){

                              // DateTime dateTime = dateFormat.parse(checkinList[i]['attendance_datetime']);

                              DateTime dt = DateTime.parse(checkoutList[i]['attendance_datetime']);
                              String thedate = dt.day.toString() +'/'+ dt.month.toString() + '/' + dt.year.toString();
                              String thetime = dt.hour.toString() + ':' + dt.minute.toString();

                              return Container(
                                margin: EdgeInsets.only(top: 3 * SizeConfig.heightMultiplier),
                                // height: 5 * SizeConfig.heightMultiplier,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          // padding: EdgeInsets.only(left: 4 * SizeConfig.widthMultiplier),
                                          child: Text(thedate))
                                      ], 
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Icon(TutorTimeIcons.noun_thermometer_791644, color: Color(0XFFD69FD1),),
                                                ],
                                              ),
                                              Column(
                                                children: [
                                                    Text("${checkoutList[i]['temperature']}°C")
                                                ],
                                              )

                                            ],
                                          ),
                                        )
                                      ], 
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Column(
                                                children: [
                                                  Icon(Icons.av_timer_sharp, color: Color(0XFF94DB79),),
                                                ],
                                              ),
                                              Column(
                                                children: [
                                                    Text(thetime)
                                                ],
                                              )

                                            ],
                                          ),
                                        )
                                      ], 
                                    ),
                                  ]
                                ),
                              );
                            }
                        )
                      ]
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
