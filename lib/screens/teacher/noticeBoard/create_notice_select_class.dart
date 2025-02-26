import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/createNoticeSelectClass/teachercreatenoticeselectclass_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/noticeBoardBlocs/noticeboardListing/teachernoticeboardlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/noticeBoard/create_notice_form.dart';
import 'package:mytutortime/size_config.dart';

class TeacherCreateNoticeSelectClass extends StatefulWidget {
  const TeacherCreateNoticeSelectClass({Key? key}) : super(key: key);

  @override
  _TeacherCreateNoticeSelectClassState createState() =>
      _TeacherCreateNoticeSelectClassState();
}

class _TeacherCreateNoticeSelectClassState
    extends State<TeacherCreateNoticeSelectClass> {
  List<dynamic> classList = [];
  List<int> selectedClassList = [];

  @override
  Widget build(BuildContext context) {
    String nameClass;
    // print('testing if the same instance of the bloc and repositoy is provided on the select class page');

    // print('the bloc object number is: ');
    // print(identityHashCode(BlocProvider.of<TeachernoticeboardlistingBloc>(context)));

    // print('the repository object number is: ');
    // print(identityHashCode(RepositoryProvider.of<TeacherRepository>(context)));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: BlocProvider.of<TeachernoticeboardlistingBloc>(context)),
        BlocProvider(
          create: (context) => TeachercreatenoticeselectclassBloc(
              teacherRepository:
                  RepositoryProvider.of<TeacherRepository>(context))
            ..add(TeachercreatenoticeselectclassInit()),
        ),
      ],
      child: BlocListener<TeachercreatenoticeselectclassBloc,
          TeachercreatenoticeselectclassState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is TeachercreatenoticeselectclassSelectionUpdated) {
            // print('select class list updated');
            // print(state.selectedClassList);
            this.selectedClassList = state.selectedClassList;
          }

          if (state is TeachercreatenoticeselectclassLoaded) {
            this.classList = state.classList;
          }
        },
        child: BlocBuilder<TeachercreatenoticeselectclassBloc,
            TeachercreatenoticeselectclassState>(
          builder: (context, state) {
            return Scaffold(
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
                  'teacher_noticeboard_flow.select_class_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButtonAnimator: null,
              floatingActionButton: this.selectedClassList.length > 0
                  ? SizedBox(
                      height: 5.5 * SizeConfig.heightMultiplier,
                      width: 70 * SizeConfig.widthMultiplier,
                      child: ElevatedButton(
                          style: ButtonStyle(
                              backgroundColor:
                                  MaterialStateProperty.all(Color(0XFF0071BB))),
                          onPressed: () {
                            // bottomActionSheet(
                            //     BlocProvider.of<TeacheractivityfeedBloc>(
                            //         context));
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //       builder: (context) => TeacherCreateAlbumtitle()),
                            //   // builder: (context) => UpdateAccountSuccessful()),
                            // );

                            // print('testing if the same instance of the bloc and repositoy is provided on the listing page');

                            // print('the bloc object number is: ');
                            // print(identityHashCode(BlocProvider.of<TeachernoticeboardlistingBloc>(context)));

                            // print('the repository object number is: ');
                            // print(identityHashCode(_teacherRepository));

                            // Navigator.of(context).push(MaterialPageRoute<
                            //         TeacherCreateNoticeSelectClass>(
                            //     builder: (_) => BlocProvider.value(
                            //         value: BlocProvider.of<
                            //             TeachernoticeboardlistingBloc>(context),
                            //         child: RepositoryProvider.value(
                            //           // create: (context) => _teacherRepository,
                            //           value: _teacherRepository,
                            //           child: TeacherCreateNoticeSelectClass(),
                            //         ))));
                            List<dynamic> selectedClassDataList = [];

                            this.classList.forEach((theClass) {
                              // print(theClass['id']);
                              // print(theClass.id);
                              if (this
                                  .selectedClassList
                                  .contains(theClass.id)) {
                                selectedClassDataList.add(theClass);
                              }
                            });

                            // print('final class data list');
                            // print(selectedClassDataList);
                            selectedClassDataList.forEach((classData) {
                              // print(classData.id);
                            });

                            Navigator.of(context).push(
                                MaterialPageRoute<TeacherCreateNoticeForm>(
                                    builder: (_) => BlocProvider.value(
                                        value: BlocProvider.of<
                                                TeachernoticeboardlistingBloc>(
                                            context),
                                        child: RepositoryProvider.value(
                                          value: RepositoryProvider.of<
                                              TeacherRepository>(context),
                                          child: TeacherCreateNoticeForm(
                                            selectedClassList:
                                                this.selectedClassList,
                                            selectedClassDataList:
                                                selectedClassDataList,
                                          ),
                                        ))));
                          },
                          child: Text(
                            'teacher_noticeboard_flow.create_notice_btn'.tr(),
                            style: CustomTextStyle.floatingActionButtonText(
                                context),
                          )),
                    )
                  : null,
              body: BlocBuilder<TeachercreatenoticeselectclassBloc,
                  TeachercreatenoticeselectclassState>(
                builder: (context, state) {
                  // return Container();
                  if (state is TeachercreatenoticeselectclassLoading) {
                    return customLoadingScreen();
                  }

                  return ListView.separated(
                      shrinkWrap: false,
                      padding: EdgeInsets.only(top: 0.0),
                      physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics()),
                      // itemCount: 15,
                      itemCount: this.classList.length,
                      separatorBuilder: (BuildContext context, int index) {
                        // print("object");
                        // print(this.classList);
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              border: Border(
                                  top: BorderSide(
                                      width: 1.0, color: Color(0XFFE8E8E8)))),
                        );
                      },
                      itemBuilder: (context, i) {
                        // print("coba");
                        // print(this.classList[i].className);
                        if (this.classList[i].className != null) {
                              nameClass = this.classList[i].className.className;
                              // print(nameClass);
                            } else {
                              nameClass = "need to be translated";
                            }
                        Color color =
                            Color(0XFFEC1C24); //red (when no one is checked in)

                        return ListTile(
                          title: Text(
                            // this.classList[i].className,
                            // "k",
                            nameClass,
                            style: CustomTextStyle.bodyTextLight(context),
                          ),
                          trailing: this
                                  .selectedClassList
                                  .contains(this.classList[i].id)
                              ? Icon(
                                  Icons.check,
                                  size: 3.5 * SizeConfig.textMultiplier,
                                  color: color,
                                )
                              : null,
                          onTap: () {
                            // print('class item is pressed');
                            List<int> newSelectedClass = this.selectedClassList;

                            if (this
                                .selectedClassList
                                .contains(this.classList[i].id)) {
                              newSelectedClass.remove(this.classList[i].id);
                            } else {
                              newSelectedClass.add(this.classList[i].id);
                            }
                            BlocProvider.of<TeachercreatenoticeselectclassBloc>(
                                    context)
                                .add(
                                    TeachercreatenoticeselectclassUpdateSelection(
                                        newSelectedClass));
                          },
                        );
                      });
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
