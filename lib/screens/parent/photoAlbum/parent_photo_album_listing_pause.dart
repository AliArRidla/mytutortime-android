import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/photoAlbumBlocs/photoAlbumListing/parentalbumlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';

class ParentPhotoAlbumListing extends StatefulWidget {
  const ParentPhotoAlbumListing({Key? key}) : super(key: key);

  @override
  _ParentPhotoAlbumListingState createState() =>
      _ParentPhotoAlbumListingState();
}

class _ParentPhotoAlbumListingState extends State<ParentPhotoAlbumListing> {
  ParentRepository _parentRepository = ParentRepository();
  List<dynamic> photoAlbums1 = [];
  List<dynamic> photoAlbums2 = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ParentalbumlistingBloc(parentRepository: _parentRepository)
            ..add(ParentalbumlistingInit()),
      child: BlocListener<ParentalbumlistingBloc, ParentalbumlistingState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is ParentalbumlistingLoadingError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }

          if (state is ParentalbumlistingLoaded) {
            // CustomSnackbarError.showErrorSnackbar(context, 'all good!');
            this.photoAlbums1 = state.albumList1;
            this.photoAlbums2 = state.albumList2;
          }
        },
        child: BlocBuilder<ParentalbumlistingBloc, ParentalbumlistingState>(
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
                  'parent_photo_album_flow.page_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
              ),
              body: BlocBuilder<ParentalbumlistingBloc, ParentalbumlistingState>(
                builder: (context, state) {
                  // return Container();
                  if (state is ParentalbumlistingLoading){
                    return customLoadingScreen();
                  }

                  if(this.photoAlbums1.length > 0){
                
                       return RefreshIndicator(
                         onRefresh: () async{
                          // print('testing');
                          // return null;
                          BlocProvider.of<ParentalbumlistingBloc>(context)..add(ParentalbumlistingInit());
                        },
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics()),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height - AppBar().preferredSize.height),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                //  flex: 1,
                                  child: Container(
                                  color: Colors.amber,
                                  // height: 20 * SizeConfig.heightMultiplier,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                      Container(
                                      // height: 100.0,
                                      // width: 100.0,
                                        child: Text('teacher_photo_album_flow.listing_title'.tr(), style: CustomTextStyle.pageSectionTitle(context),),
                                      ),
                                      SizedBox(
                                        height: 2 * SizeConfig.heightMultiplier,
                                      ),
                                      GestureDetector(
                                            onTap: (){
                                  
                                            },
                                            child: Container(
                                              child: Column(children: [
                                                Container(
                                                    height: 25 * SizeConfig.heightMultiplier,
                                                  //  width: double.infinity,
                                                    width: double.infinity,
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(8.0),
                                                      child: Image.network(this.photoAlbums1[0]['album_cover'],
                                                      fit: BoxFit.cover,
                                                      width: MediaQuery.of(context).size.width,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 1.5 * SizeConfig.heightMultiplier,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        flex: 4,
                                                        child: 
                                                          Container(
                                                          alignment: Alignment.centerLeft,
                                                          child: Text(this.photoAlbums1[0]['title'], style: CustomTextStyle.titleOnelineEllipses(context),),
                                                        ),
                                                      ),
                                                      Expanded(
                                                      //  flex: 1,
                                                        child: 
                                                        Container(
                                                          alignment: Alignment.centerRight,
                                                          child: Text(this.photoAlbums1[0]['newDate'], style: CustomTextStyle.silentTextDate(context),),
                                                        )
                                                      ,),
                                                    ],
                                                  ),
                                              ],),
                                            )
                                          ),
                                          SizedBox(
                                            height: 3 * SizeConfig.heightMultiplier,
                                          ),
                                  ],
                                  ),
                                  ),
                                ),
                              photoAlbums2.length > 0 ? Expanded(
                                // flex: 2,
                                child: Container(
                                child: Column(
                                  children: [ 
                                    Expanded(
                                      // flex: 2,
                                    child: GridView.builder(
                                      shrinkWrap: true,
                                      primary: true,
                                      physics: NeverScrollableScrollPhysics(),
                                            gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisSpacing: 1,
                                            mainAxisSpacing: 1,
                                            crossAxisCount: 2),
                                            itemCount: this.photoAlbums2.length,
                                            itemBuilder: (BuildContext ctx, i) {
                                  
                                              return 
                                              GestureDetector(
                                              onTap: (){

                                              },
                                              child: Container(

                                                child: Column(children: [
                                                Container(
                                                    height: 15 * SizeConfig.heightMultiplier,
                                                    //  width: double.infinity,
                                                      width: double.infinity,
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(8.0),
                                                      child: Image.network(this.photoAlbums2[i]['album_cover'],
                                                      fit: BoxFit.cover,
                                                      width: MediaQuery.of(context).size.width,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 1.0 * SizeConfig.heightMultiplier,
                                                  ),
                                                  Container(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(this.photoAlbums2[i]['title'], style: CustomTextStyle.titleOnelineEllipses(context),),
                                                  ),
                                                  SizedBox(
                                                    height: 0.5 * SizeConfig.heightMultiplier,
                                                  ),
                                                  Container(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(this.photoAlbums2[i]['newDate'], style: CustomTextStyle.silentTextDate(context),),
                                                  ),
                                                ],),
                                              )
                                            );
                                  
                                            }
                                            
                                            ),
                                  ),]
                                ),
                                ),
                              ) : SizedBox(height: 0,)
                              ],),
                                              ),
                        ),
                      ),
                    );

                  }else{
                     return RefreshIndicator(
                    onRefresh: () async{
                      // print('testing');
                      // return null;
                      BlocProvider.of<ParentalbumlistingBloc>(context)..add(ParentalbumlistingInit());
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
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 20 * SizeConfig.heightMultiplier,
                                ),
                                Container(
                                  child: Image.asset('assets/images/album-image.png', fit: BoxFit.contain,)
                                ),
                                SizedBox(
                                  height: 2 * SizeConfig.heightMultiplier,
                                ),
                                Container(
                                  // color: Colors.red,
                                  child: Text('teacher_photo_album_flow.no_albums'.tr(), style: CustomTextStyle.mediumPlaceholderText(context),),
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
  }
}
