import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentAttendance/parentattendance_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/attendance_temperature.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';

class AttendanceSuccessPage extends StatefulWidget {
  final List<Child>? childrenList;
  final String? operation;

  const AttendanceSuccessPage({this.childrenList, this.operation, Key? key}) : super(key: key);

  @override
  _AttendanceSuccessPageState createState() => _AttendanceSuccessPageState();
}

class _AttendanceSuccessPageState extends State<AttendanceSuccessPage> {
  // ParentRepository _parentRepository = ParentRepository();

  // List<int> selectedChildren = [];
  List<Child>? children = [];
  // String firstSelectionStatus = '';

  @override
  Widget build(BuildContext context) {
    // print('printing build functionnnnnn');

    children = widget.childrenList;

    return BlocProvider.value(
      value: BlocProvider.of<ParentattendanceBloc>(context),
      child: BlocListener<ParentattendanceBloc, ParentattendanceState>(
        listener: (context, state) {},
        child: BlocBuilder<ParentattendanceBloc, ParentattendanceState>(
          builder: (context, state) {
            return WillPopScope(
              onWillPop: () async => false,
              child: Scaffold(
                  backgroundColor: Color(0XFFFFFFFF),
                  appBar: AppBar(
                    centerTitle: true,
                    toolbarHeight: 0,
                    shadowColor: Color(0XFF94DB79),
                    backgroundColor: Color(0XFF94DB79),
                  ),
                  floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
                  floatingActionButtonAnimator: null,
                  floatingActionButton: SizedBox(
                    height: 6 * SizeConfig.heightMultiplier,
                    width: 70 * SizeConfig.widthMultiplier,
                    child: ElevatedButton(
                        style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Color(0XFF0071BB))),
                        onPressed: () {
                          // Navigator.popUntil(context,
                          //     ModalRoute.withName("teacherAttendanceClassList"));
                          BlocProvider.of<ParentattendanceBloc>(context).add(Initial());
                          int count = 0;

                          if (widget.operation == "checkin") {
                            Navigator.popUntil(context, (route) {
                              return count++ == 3;
                            });
                          } else {
                            //checkout
                            // Navigator.popUntil(context, (route) {
                            //   return count++ == 3;
                            // });
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        },
                        child: Text('parent_attendance_success_page.btn_home'.tr())),
                  ),
                  body: Column(
                      // physics: const AlwaysScrollableScrollPhysics()
                      children: [
                        Container(
                          child: ClipPath(
                            clipper: CustomShape(),
                            child: Container(
                              decoration:
                                  BoxDecoration(image: DecorationImage(image: AssetImage("assets/images/TopBackgroundGreen.png"), fit: BoxFit.cover)),
                              width: double.infinity,
                              height: 30.0 * SizeConfig.heightMultiplier,
                              // color: Color(0XFFEC1C24),
                              child: Center(
                                child: Container(
                                  width: 40.0 * SizeConfig.widthMultiplier,
                                  child: Text(
                                    widget.operation == "checkin"
                                        ? 'parent_attendance_success_page.checked_in_successful'.tr()
                                        : 'parent_attendance_success_page.checked_out_successful'.tr(),
                                    // 'Testing',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0XFFFFFFFF),
                                      fontSize: 2.5 * SizeConfig.textMultiplier,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        state is ParentattendanceStudentsLoading
                            ? Center(
                                child: Padding(
                                  padding: EdgeInsets.only(),
                                  child: CircularProgressIndicator(
                                    color: Color(0XFFEC1C24),
                                  ),
                                ),
                              )
                            : Expanded(
                                // height: MediaQuery.of(context).size.height,

                                child: RefreshIndicator(
                                    color: Color(0XFFEC1C24),
                                    onRefresh: () async {
                                      Future.delayed(Duration(seconds: 2));
                                      BlocProvider.of<ParentattendanceBloc>(context).add(Initial());
                                    },
                                    child: Container(
                                      padding: EdgeInsets.only(left: 4 * SizeConfig.widthMultiplier, right: 4 * SizeConfig.widthMultiplier),
                                      child: GridView.builder(
                                        physics: const AlwaysScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        // mainAxisSpacing: 5,
                                        // scrollDirection: Axis.vertical,
                                        // physics: ScrollPhysics(),
                                        // physics: NeverScrollableScrollPhysics(),
                                        // physics: BouncingScrollPhysics(),
                                        itemCount: children!.length,
                                        // itemCount: 15,
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                                        itemBuilder: (BuildContext context, int index) {
                                          return Stack(alignment: Alignment.center, children: [
                                            Container(
                                              // color: selectedChildren.contains(children[index].id) ? Colors.red : Colors.blue,
                                              child: Container(
                                                // color: Colors.blue,
                                                // height: 14 * SizeConfig.heightMultiplier,
                                                width: 28 * SizeConfig.widthMultiplier,
                                                // color: Colors.blue,
                                                child: Column(
                                                  children: [
                                                    Stack(
                                                      children: [
                                                        Container(
                                                          margin: EdgeInsets.only(top: 1 * SizeConfig.widthMultiplier),
                                                          width: 26 * SizeConfig.widthMultiplier,
                                                          height: 10 * SizeConfig.heightMultiplier,
                                                          child: ClipPath(
                                                            clipper: CustomImageClipper(),
                                                            // child: Image.network(
                                                            //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                            // ),
                                                            child: children![index].gender == "m"
                                                                ? Image.asset(
                                                                    "assets/images/boy-avatar.png",
                                                                    fit: BoxFit.cover,
                                                                    alignment: Alignment.center,
                                                                  )
                                                                : Image.asset(
                                                                    "assets/images/girl-avatar.png",
                                                                    fit: BoxFit.contain,
                                                                    alignment: Alignment.center,
                                                                  ),
                                                          ),
                                                        ),
                                                        Positioned(
                                                            top: 0,
                                                            right: 3 * SizeConfig.widthMultiplier,
                                                            child: Container(
                                                              // color: Colors.white,
                                                              width: SizeConfig.widthMultiplier * 4,
                                                              height: SizeConfig.heightMultiplier * 4,
                                                              decoration: children![index].status == "in"
                                                                  ? BoxDecoration(
                                                                      color: Colors.green,
                                                                      shape: BoxShape.circle,
                                                                      border: Border.all(color: Colors.white, width: 2.0))
                                                                  : BoxDecoration(
                                                                      color: Colors.red,
                                                                      shape: BoxShape.circle,
                                                                      border: Border.all(color: Colors.white, width: 2.0)
                                                                      // borderRadius: BorderRadius.all(1.0)
                                                                      ),
                                                            )),
                                                      ],
                                                    ),
                                                    Container(
                                                        child: Text(
                                                      '${children![index].firstName!}',
                                                      style: CustomTextStyle.boldSmallTitle(context),
                                                      textAlign: TextAlign.center,
                                                    )),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ]);
                                        },
                                      ),
                                    )),
                              )
                      ])),
            );
          },
        ),
      ),
    );
    // );
  }
}

class CustomShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width / 2, height, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5, size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9, size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5, size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01, size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}
