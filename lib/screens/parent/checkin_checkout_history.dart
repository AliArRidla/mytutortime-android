import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/checkinCheckoutHistory/checkincheckouthistory_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/checkin_checkout_detail.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';

class CheckinCheckoutHistoryPage extends StatefulWidget {
  const CheckinCheckoutHistoryPage({Key? key}) : super(key: key);

  @override
  _CheckinCheckoutHistoryPageState createState() =>
      _CheckinCheckoutHistoryPageState();
}

class _CheckinCheckoutHistoryPageState extends State<CheckinCheckoutHistoryPage> {
  ParentRepository _parentRepository = ParentRepository();

  List<Child> children = [];


  @override
  Widget build(BuildContext context) {


    // print('build function of the checkin - checkout page ');
    return BlocProvider(
      create: (context) => CheckincheckouthistoryBloc(parentRepository: _parentRepository)..add(CheckincheckouthistoryInitialEvent()),
      child: BlocListener<CheckincheckouthistoryBloc, CheckincheckouthistoryState>(
        listener: (context, state) {
          // TODO: implement listener
          if(state is CheckincheckouthistoryStudentLoaded){
            children = state.children;
            // print('reached listener CheckincheckouthistoryStudentLoaded');

            // print(children);
          }

          // // print('the current state is : ');
          // // print(state);
        },
        child: BlocBuilder<CheckincheckouthistoryBloc, CheckincheckouthistoryState>(
          builder: (context, state) {

            return Scaffold(
                      appBar: AppBar(
                        elevation: 0,
                        iconTheme: IconThemeData(color: Colors.white),
                        title: Text('parent_checkin_checkout_history_listing_page.page_title'.tr(),
                                style: CustomTextStyle.appBarTitle(context)),
                        centerTitle: true,
                        backgroundColor: Color(0XFFEC1C24),
                      ),
                      body: state is CheckincheckouthistoryLoading ? 
                      Center(
                        child: Padding(
                          padding: EdgeInsets.only(),
                          child: CircularProgressIndicator(
                            color: Color(0XFFEC1C24),
                          ),
                        ),
                      ) :
                      // Column(
                      //   children: [
                      //     Container(
                      //     child: Text('testing'),
                      //   )],
                      // ));
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ListView.builder(
                          shrinkWrap: true,
                            itemCount: children.length,
                            itemBuilder: (context,i){
                              return InkWell(
                                onTap: (){
                                  // print('on tap is pressed');

                                  Navigator.of(context).push(
                                    MaterialPageRoute<CheckinCheckoutHistoryDetail>(
                                        builder: (_) => BlocProvider.value(
                                            value: BlocProvider.of<CheckincheckouthistoryBloc>(context),
                                            child: CheckinCheckoutHistoryDetail(
                                              student: children[i],
                                            ))));
                                },
                                child: Container(
                                  child: Row(children: [
                                    Column(
                                      children: [
                                        Container(
                                            // color: Colors.red,
                                            // color: childrenSelectedList![i-1] == true
                                            //     ? Colors.blue
                                            //     : Colors.white,
                                            // decoration: BoxDecoration(
                                            //   border: Border.all(color: Colors.red),
                                            // ),
                                            margin: EdgeInsets.all(
                                                1 * SizeConfig.widthMultiplier),
                                            width:
                                                18 * SizeConfig.widthMultiplier,
                                            height:
                                                8 * SizeConfig.heightMultiplier,
                                            child: ClipPath(
                                              clipper: CustomImageClipper(),
                                              // child: Image.network(
                                              //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                              // ),
                                              child: Image.asset(
                                                "assets/images/boy-avatar.png",
                                                fit: BoxFit.contain,
                                                alignment: Alignment.center,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                              left:
                                                  5 * SizeConfig.widthMultiplier),
                                          child: Text(
                                            '${children[i].firstName} ${children[i].lastName}',
                                            style: CustomTextStyle.boldSmallTitle(
                                                context),
                                          ),
                                        )
                                      ],
                                    )
                                  ],)
                                  ),
                              );
                              // return SizedBox(
                              //   height: 20.0,
                              //   child: ListTile(
                              //     onTap: (){
                              //       // print('testing');
                              //     },
                              //     leading: Container(),
                              //     title: Text("${children[i].firstName} ${children[i].lastName}"),
                              //   ),
                              // );
                          })
                        ],
                      ),
                    );
          },
        ),
      ),
    );
  }
}


class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5,
        size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9,
        size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5,
        size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01,
        size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}