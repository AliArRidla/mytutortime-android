import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_create_album_title.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_photo_album_detail.dart';
import 'package:mytutortime/screens/widgets/custom_loading.dart';
import 'package:mytutortime/size_config.dart';
import 'package:intl/intl.dart';

class TeacherPhotoAlbum extends StatefulWidget {
  final bool? triggerCreateAlbum;
  const TeacherPhotoAlbum({this.triggerCreateAlbum, Key? key})
      : super(key: key);

  @override
  _TeacherPhotoAlbumState createState() => _TeacherPhotoAlbumState();
}

class _TeacherPhotoAlbumState extends State<TeacherPhotoAlbum> {
  TeacherRepository _teacherRepository = TeacherRepository();

  List<dynamic> photoAlbums = [];

  AlbumlistingBloc? _albumListingBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // print('default value of triggerCreateAlbum is: ');
    // print(widget.triggerCreateAlbum);
    // if(widget.triggerCreateAlbum == true)

    _albumListingBloc = AlbumlistingBloc(teacherRepository: _teacherRepository);
  }

  @override
  Widget build(BuildContext context) {
    // return Container(

    // );

    return BlocProvider<AlbumlistingBloc>(
      create: (context) => _albumListingBloc!..add(AlbumlistingEventInit()),
      // create: (context) => AlbumlistingBloc(teacherRepository: _teacherRepository)..add(AlbumlistingEventInit()),
      // value: _albumListingBloc!,
      child: BlocListener<AlbumlistingBloc, AlbumlistingState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is AlbumlistingLoaded) {
            this.photoAlbums = state.photoAlbums;
            if (widget.triggerCreateAlbum == false) {
              Navigator.of(context).push(
                  MaterialPageRoute<TeacherCreateAlbumtitle>(
                      builder: (_) => BlocProvider.value(
                          value: BlocProvider.of<AlbumlistingBloc>(context),
                          child: TeacherCreateAlbumtitle())));
            }
          }
        },
        child: BlocBuilder<AlbumlistingBloc, AlbumlistingState>(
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
                  'teacher_photo_album_flow.page_title'.tr(),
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
              floatingActionButton: SizedBox(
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

                      Navigator.of(context).push(MaterialPageRoute<
                              TeacherCreateAlbumtitle>(
                          builder: (_) => BlocProvider.value(
                              value: BlocProvider.of<AlbumlistingBloc>(context),
                              child: TeacherCreateAlbumtitle())));
                    },
                    child: Text(
                      'teacher_photo_album_flow.create_album_btn'.tr(),
                      style: CustomTextStyle.floatingActionButtonText(context),
                    )),
              ),
              body: BlocBuilder<AlbumlistingBloc, AlbumlistingState>(
                builder: (context, state) {
                  // return Container();

                  if (state is AlbumlistingLoading) {
                    return customLoadingScreen();
                  }

                  if (this.photoAlbums.length > 0) {
                    return Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              // height: 100.0,
                              // width: 100.0,
                              child: Text(
                                'teacher_photo_album_flow.listing_title'.tr(),
                                style:
                                    CustomTextStyle.pageSectionTitle(context),
                              ),
                            ),
                            SizedBox(height: 1.5 * SizeConfig.heightMultiplier),
                            Expanded(
                              child: RefreshIndicator(
                                color: Color(0XFFEC1C24),
                                onRefresh: () async {
                                  // print('testing');
                                  // return null;
                                  BlocProvider.of<AlbumlistingBloc>(context)
                                    ..add(AlbumlistingEventInit());
                                },
                                child: GridView.builder(
                                    physics: const BouncingScrollPhysics(
                                        parent:
                                            AlwaysScrollableScrollPhysics()),
                                    shrinkWrap: false,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisSpacing:
                                          6 * SizeConfig.widthMultiplier,
                                      mainAxisSpacing:
                                          2 * SizeConfig.heightMultiplier,
                                      crossAxisCount: 2,
                                      childAspectRatio: MediaQuery.of(context)
                                              .size
                                              .width /
                                          (MediaQuery.of(context).size.height /
                                              1.6),
                                    ),
                                    // gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                                    //     maxCrossAxisExtent: 150,
                                    //     childAspectRatio: 2 / 2,
                                    //     crossAxisSpacing: 5,
                                    //     mainAxisSpacing: 5),
                                    itemCount: this.photoAlbums.length,
                                    itemBuilder: (BuildContext ctx, i) {
                                      var parseDate = new DateFormat(
                                              "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                          .parse(this.photoAlbums[i]
                                              ['created_at']);
                                      var inputDate =
                                          DateTime.parse(parseDate.toString());

                                      var outputFormat = DateFormat('d MMM y');
                                      var outputDate =
                                          outputFormat.format(inputDate);
                                      // print(outputDate)
                                      // print(this.photoAlbums[i]['classes']);
                                      String classesString =
                                          'teacher_photo_album_flow.class'.tr();
                                      if (this
                                              .photoAlbums[i]['classes']
                                              .length >
                                          0) {
                                        // this.photoAlbums[i]['classes']!.forEach((class))
                                        // print('more than one class');
                                        List<dynamic> classes = this
                                            .photoAlbums[i]['classes']
                                            .toList();
                                        classes
                                            .asMap()
                                            .forEach((key, theClass) {
                                          // print(theClass['class_code']);
                                          if (classes.length > key + 1) {
                                            classesString +=
                                                theClass['class_code'] + ', ';
                                          } else {
                                            classesString +=
                                                theClass['class_code'];
                                          }
                                        });
                                      }

                                      String dateAndClass =
                                          outputDate.toString() +
                                              " | " +
                                              classesString;

                                      return GestureDetector(
                                          onTap: () {
                                            // print('item selected');
                                            // Navigator.push(
                                            //   context,
                                            //   MaterialPageRoute(
                                            //       builder: (context) => TeacherPhotoAlbumDetail(album: this.photoAlbums[i],)),
                                            //   // builder: (context) => UpdateAccountSuccessful()),
                                            // );
                                            // print(
                                            //     'AlbumlistingBloc listing page hashcode: ');
                                            // print(identityHashCode(BlocProvider
                                            //     .of<AlbumlistingBloc>(
                                            //         context)));

                                            Navigator.of(context).push(MaterialPageRoute<
                                                    TeacherPhotoAlbumDetail>(
                                                builder: (_) => BlocProvider.value(
                                                    value: BlocProvider.of<
                                                            AlbumlistingBloc>(
                                                        context),
                                                    child:
                                                        TeacherPhotoAlbumDetail(
                                                            album:
                                                                this.photoAlbums[
                                                                    i]))));
                                          },
                                          child: Container(
                                            // color: Colors.amber,
                                            // height: 100.0,

                                            // height: 12 * SizeConfig.heightMultiplier,
                                            // width: 24 * SizeConfig.widthMultiplier,

                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 15 *
                                                      SizeConfig
                                                          .heightMultiplier,
                                                  //  width: double.infinity,
                                                  width: double.infinity,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    child: Image.network(
                                                      this.photoAlbums[i]
                                                          ['album_cover'],
                                                      fit: BoxFit.cover,
                                                      width:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .width,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 1.5 *
                                                      SizeConfig
                                                          .heightMultiplier,
                                                ),
                                                Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    this.photoAlbums[i]
                                                        ['title'],
                                                    style: CustomTextStyle
                                                        .titleOnelineEllipses(
                                                            context),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 1.5 *
                                                      SizeConfig
                                                          .heightMultiplier,
                                                ),
                                                Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    dateAndClass,
                                                    style: CustomTextStyle
                                                        .silentTextDate(
                                                            context),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ));
                                    }),
                              ),
                            ),
                          ]),
                    );
                  } else {
                    return RefreshIndicator(
                      onRefresh: () async {
                        // print('testing');
                        // return null;
                        BlocProvider.of<AlbumlistingBloc>(context)
                          ..add(AlbumlistingEventInit());
                      },
                      child: Container(
                        height: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(30.0),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(
                                parent: AlwaysScrollableScrollPhysics()),
                            child: Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 20 * SizeConfig.heightMultiplier,
                                  ),
                                  Container(
                                      child: Image.asset(
                                    'assets/images/album-image.png',
                                    fit: BoxFit.contain,
                                  )),
                                  SizedBox(
                                    height: 2 * SizeConfig.heightMultiplier,
                                  ),
                                  Container(
                                    // color: Colors.red,
                                    child: Text(
                                      'teacher_photo_album_flow.no_albums'.tr(),
                                      style:
                                          CustomTextStyle.mediumPlaceholderText(
                                              context),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            );
          },
        ),
      ),
    );
    // body: Column(
    //   children: [],
    //   // child: Text('Photo album listing page'),
    // ),
    // );
  }
}
