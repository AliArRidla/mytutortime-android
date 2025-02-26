import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentAttendance/parentattendance_bloc.dart';
import 'package:mytutortime/blocs/parentAttendanceQr/parentattendanceqr_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/attendance_scanqr.dart';
import 'package:mytutortime/screens/parent/attendance_temperature.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';

class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  ParentRepository _parentRepository = ParentRepository();

  List<int> selectedChildren = [];
  List<String> selectedChildrenName = [];
  List<Child> children = [];
  String firstSelectionStatus = '';

  @override
  Widget build(BuildContext context) {
    // // print('// printing build functionnnnnn');
    // return Scaffold(
    //   backgroundColor: Color(0XFFFFFFFF),
    // appBar: AppBar(
    //   toolbarHeight: 20.0 * SizeConfig.heightMultiplier,
    //   backgroundColor: Color(0XFFEC1C24),
    //   elevation: 0,
    //   centerTitle: true,
    //   // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
    //   // shape: CustomShapeBorder(),
    //   // shape: RoundedRectangleBorder(
    //   //   borderRadius: BorderRadius.vertical(
    //   //     bottom: Radius.circular(30),
    //   //   ),
    //   // ),
    // // shape: ClipPath(clipper: ,)

    //   title: Text('parent_attendance_page.title'.tr(),style: TextStyle(
    //     color: Color(0XFFFFFFFF),
    //     fontSize: 2.0 * SizeConfig.textMultiplier,
    //     fontWeight: FontWeight.bold
    //   ),),
    //   flexibleSpace: Image(
    //     image: AssetImage('assets/images/TopBackgroundRed.png'),
    //     fit: BoxFit.cover,),
    // ),
    // appBar: AppBar(
    //   backgroundColor: Color(0XFFEC1C24),
    //   elevation: 0,
    // ),
    return BlocProvider(
      create: (context) =>
          ParentattendanceBloc(parentRepository: _parentRepository)
            ..add(Initial()),
      child: BlocListener<ParentattendanceBloc, ParentattendanceState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParentattendanceStudentsLoadError) {
            CustomSnackbarError.showErrorSnackbar(context, state.error);
          }
          if (state is ParentattendanceStudentSelectedUpdated) {
            selectedChildren = state.selectedChildren;
            if (selectedChildren.length == 1) {
              firstSelectionStatus = state.status;
              // print(firstSelectionStatus);
            }
            if (selectedChildren.length < 1) {
              firstSelectionStatus = "";
            }
          }

          if (state is ParentattendanceStudentsLoaded) {
            children = state.children;
            selectedChildren = [];
            firstSelectionStatus = '';
          }
        },
        child: BlocBuilder<PreferencesBloc, PreferencesState>(
          builder: (context, state) {
            return BlocBuilder<ParentattendanceBloc, ParentattendanceState>(
              builder: (context, state) {
                // if (state is ParentattendanceStudentsLoading){
                //   return Center(
                //     child: Padding(
                //       padding: EdgeInsets.only(),
                //       child: CircularProgressIndicator(
                //         color: Color(0XFFEC1C24),
                //       ),
                //     ),
                //   );
                // }

                // if(state is ParentattendanceStudentsLoaded){
                return Scaffold(
                    backgroundColor: Color(0XFFFFFFFF),
                    appBar: AppBar(
                      centerTitle: true,
                      toolbarHeight: 0,
                      shadowColor: Color(0XFFEC1C24),
                      backgroundColor: Color(0XFFEC1C24),
                    ),
                    floatingActionButtonLocation:
                        FloatingActionButtonLocation.centerFloat,
                    floatingActionButtonAnimator: null,
                    floatingActionButton: selectedChildren.length > 0
                        ? SizedBox(
                            height: 6 * SizeConfig.heightMultiplier,
                            width: 70 * SizeConfig.widthMultiplier,
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(
                                        Color(0XFF0071BB))),
                                onPressed: () {
                                  List<Child> finalList = [];
                                  children.forEach((studentTemp) {
                                    // // print('selected student id name is: ');
                                    // // print(studentTemp.firstName);
                                    if (selectedChildren
                                        .contains(studentTemp.id)) {
                                      finalList.add(studentTemp);
                                    }
                                  });
                                  // print(identityHashCode(
                                  // BlocProvider.of<ParentattendanceBloc>(
                                  //     context)));

                                  if (firstSelectionStatus == "out") {
                                    // print('proceed to checkin-flow');

                                    // // print('final selected students');
                                    // finalList.forEach((finalStudent) {
                                    //   // print(finalStudent.firstName);
                                    // });
                                    Navigator.of(context).push(
                                        MaterialPageRoute<ParentattendanceBloc>(
                                            builder: (_) => BlocProvider.value(
                                                value: BlocProvider.of<
                                                        ParentattendanceBloc>(
                                                    context),
                                                child:
                                                    AttendanceTemperaturePage(
                                                  childList: finalList,
                                                  attendanceType: "in",
                                                ))));
                                  } else {
                                    // // print('proceed to checkout');
                                    // ParentattendanceBloc(parentRepository: _parentRepository)..add(Initial());
                                    Navigator.of(context).push(
                                        // MaterialPageRoute<ParentattendanceBloc>(
                                        //     builder: (_) => BlocProvider.value(
                                        //         value: BlocProvider.of<
                                        //             ParentattendanceBloc>(context),
                                        //         child: AttendanceScanQrPage(
                                        //           childList: finalList,
                                        //           attendanceType: "out",
                                        //           temperatureList: [],
                                        //         ))));

                                        MaterialPageRoute<ParentattendanceBloc>(
                                            builder: (_) => MultiBlocProvider(
                                                    providers: [
                                                      BlocProvider.value(
                                                        value: BlocProvider.of<
                                                                ParentattendanceBloc>(
                                                            context),
                                                      ),
                                                      BlocProvider(
                                                          create: (context) =>
                                                              ParentattendanceqrBloc(
                                                                  parentRepository:
                                                                      _parentRepository)),
                                                    ],
                                                    child: AttendanceScanQrPage(
                                                      childList: finalList,
                                                      attendanceType: "out",
                                                      temperatureList: [],
                                                    ))));
                                  }
                                },
                                child: firstSelectionStatus == "in"
                                    ? Text('actions.check_out'.tr())
                                    : Text('actions.check_in'.tr())),
                          )
                        : null,
                    body: Column(
                        // physics: const AlwaysScrollableScrollPhysics()
                        children: [
                          Container(
                            child: ClipPath(
                              clipper: CustomShape(),
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/images/TopBackgroundRed.png"),
                                        fit: BoxFit.cover)),
                                width: double.infinity,
                                height: 30.0 * SizeConfig.heightMultiplier,
                                // color: Color(0XFFEC1C24),
                                child: Center(
                                  child: Container(
                                    width: 40.0 * SizeConfig.widthMultiplier,
                                    child: Text(
                                      'parent_attendance_page.title'.tr(),
                                      // 'Testing',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0XFFFFFFFF),
                                        fontSize:
                                            2.5 * SizeConfig.textMultiplier,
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
                                        BlocProvider.of<ParentattendanceBloc>(
                                                context)
                                            .add(Initial());
                                      },
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left:
                                                4 * SizeConfig.widthMultiplier,
                                            right:
                                                4 * SizeConfig.widthMultiplier),
                                        child: GridView.builder(
                                          physics:
                                              const AlwaysScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          // mainAxisSpacing: 5,
                                          // scrollDirection: Axis.vertical,
                                          // physics: ScrollPhysics(),
                                          // physics: NeverScrollableScrollPhysics(),
                                          // physics: BouncingScrollPhysics(),
                                          itemCount: children.length,
                                          // itemCount: 15,
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2),
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    // color: selectedChildren.contains(children[index].id) ? Colors.red : Colors.blue,
                                                    child: GestureDetector(
                                                      onTap: firstSelectionStatus ==
                                                                  "" ||
                                                              firstSelectionStatus ==
                                                                  children[
                                                                          index]
                                                                      .status
                                                          ? () {
                                                              // print(
                                                              //     'testing click event attendance');
                                                              HapticFeedback
                                                                  .lightImpact();
                                                              print(children[
                                                                      index]
                                                                  .id!);
                                                                  
                                                                  // UnSelectStudent(selectedChildren, selectedName, children[index].id!, children[index].firstName!, children[
                                                                  //             index]
                                                                  //         .status!);
                                                                      // print(selectedChildren);
                                                                      // print(selectedChildrenName);

                                                                  // SelectStudent(
                                                                  //     selectedChildren,
                                                                  //     selectedChildrenName,
                                                                  //         children[
                                                                  //             index]
                                                                  //         .id!,children[
                                                                  //             index].firstName!,
                                                                  //     children[
                                                                  //             index]
                                                                  //         .status!);

                                                              if (selectedChildren
                                                                  .contains(children[
                                                                          index]
                                                                      .id)) {
                                                                // print(
                                                                    // 'removing child from the selection');
                                                                BlocProvider.of<
                                                                        ParentattendanceBloc>(
                                                                    context)
                                                                  ..add(UnSelectStudent(
                                                                        selectedChildren,
                                                                        selectedChildrenName,   
                                                                        children[index]
                                                                            .id!,           
                                                                            children[index]
                                                                            .firstName!,
                                                                        children[index]
                                                                            .status!));
                                                              } else {
                                                                BlocProvider.of<
                                                                        ParentattendanceBloc>(
                                                                    context)
                                                                  ..add(SelectStudent(
                                                                        selectedChildren,
                                                                        selectedChildrenName,
                                                                        children[index]
                                                                            .id!,      
                                                                            children[index]
                                                                            .firstName!,     
                                                                        children[index]
                                                                            .status!));
                                                              }
                                                            }
                                                          : null,
                                                      // onTap: selectedChildren.contains(children[index].id) ? (){
                                                      //      BlocProvider.of<ParentattendanceBloc>(context)..add(UnSelectStudent (selectedChildren,children[index].id!,children[index].status!));

                                                      // } : null,
                                                      child: Container(
                                                        // color: Colors.blue,
                                                        // height: 14 * SizeConfig.heightMultiplier,
                                                        width: 28 *
                                                            SizeConfig
                                                                .widthMultiplier,
                                                        // color: Colors.blue,
                                                        child: Column(
                                                          children: [
                                                            Stack(
                                                              children: [
                                                                Container(
                                                                  margin: EdgeInsets.only(
                                                                      top: 1 *
                                                                          SizeConfig
                                                                              .widthMultiplier),
                                                                  width: 26 *
                                                                      SizeConfig
                                                                          .widthMultiplier,
                                                                  height: 10 *
                                                                      SizeConfig
                                                                          .heightMultiplier,
                                                                  child:
                                                                      ClipPath(
                                                                    clipper:
                                                                        CustomImageClipper(),
                                                                    // child: Image.network(
                                                                    //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                                    // ),
                                                                    child: children[index].gender ==
                                                                            "m"
                                                                        ? Image
                                                                            .asset(
                                                                            "assets/images/boy-avatar.png",
                                                                            fit:
                                                                                BoxFit.cover,
                                                                            alignment:
                                                                                Alignment.center,
                                                                          )
                                                                        : Image
                                                                            .asset(
                                                                            "assets/images/girl-avatar.png",
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            alignment:
                                                                                Alignment.center,
                                                                          ),
                                                                  ),
                                                                ),
                                                                selectedChildren
                                                                        .contains(
                                                                            children[index].id)
                                                                    ? Positioned(
                                                                        top: 0,
                                                                        left: 4 *
                                                                            SizeConfig.widthMultiplier,
                                                                        width: 20 *
                                                                            SizeConfig.widthMultiplier,
                                                                        height: 11 *
                                                                            SizeConfig.heightMultiplier,
                                                                        child:
                                                                            ClipPath(
                                                                          clipper:
                                                                              CustomImageClipper(),
                                                                          // child: Image.network(
                                                                          //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                                          // ),
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                MediaQuery.of(context).size.width,
                                                                            height:
                                                                                MediaQuery.of(context).size.height,
                                                                            color: Color.fromRGBO(
                                                                                0,
                                                                                0,
                                                                                0,
                                                                                0.5),
                                                                            child:
                                                                                Center(
                                                                              child: Icon(
                                                                                Icons.check,
                                                                                size: 10 * SizeConfig.widthMultiplier,
                                                                                color: Colors.white,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      )
                                                                    : SizedBox(
                                                                        height:
                                                                            0,
                                                                      ),
                                                                Positioned(
                                                                    top: 0,
                                                                    right: 3 *
                                                                        SizeConfig
                                                                            .widthMultiplier,
                                                                    child:
                                                                        Container(
                                                                      // color: Colors.white,
                                                                      width:
                                                                          SizeConfig.widthMultiplier *
                                                                              4,
                                                                      height:
                                                                          SizeConfig.heightMultiplier *
                                                                              4,
                                                                      decoration: children[index].status ==
                                                                              "in"
                                                                          ? BoxDecoration(
                                                                              color: Colors.green,
                                                                              shape: BoxShape.circle,
                                                                              border: Border.all(color: Colors.white, width: 2.0))
                                                                          : BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2.0)
                                                                              // borderRadius: BorderRadius.all(1.0)
                                                                              ),
                                                                    )),
                                                              ],
                                                            ),
                                                            Container(
                                                                child: Text(
                                                              '${children[index].firstName!}',
                                                              style: CustomTextStyle
                                                                  .boldSmallTitle(
                                                                      context),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                            )),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  selectedChildren.length > 0 &&
                                                          firstSelectionStatus !=
                                                              children[index]
                                                                  .status
                                                      ? Positioned(
                                                          left: 13 *
                                                              SizeConfig
                                                                  .widthMultiplier,
                                                          top: 1 *
                                                              SizeConfig
                                                                  .heightMultiplier,
                                                          child: Container(
                                                            color:
                                                                Color.fromRGBO(
                                                                    255,
                                                                    255,
                                                                    255,
                                                                    0.7),
                                                            height: 12 *
                                                                SizeConfig
                                                                    .heightMultiplier,
                                                            width: 20 *
                                                                SizeConfig
                                                                    .widthMultiplier,
                                                          ),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                        )
                                                ]);
                                          },
                                        ),
                                      )),
                                )
                        ]));
              },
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
