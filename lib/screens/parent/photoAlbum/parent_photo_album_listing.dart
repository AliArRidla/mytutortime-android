import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/photoAlbumBlocs/photoAlbumListing/parentalbumlisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/photoAlbum/parent_photo_album_detail.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_photo_album_detail.dart';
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
  int totalPages = 1;
  int currentPageApi = 5;
  int pageNumber = 0;
  int currentPage = 1;

  @override
  Widget build(BuildContext context) {
    double platformSize = MediaQuery.of(context).size.width;
    var ukuran = 2;
    var tinggi = 25;

    if (platformSize > 700) {
      ukuran = 1;
      tinggi = 40;
    }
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
            this.totalPages = state.totalPages;
            this.currentPageApi = state.currentPageApi;

            // print('amount of:' + photoAlbums2.length.toString());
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
              body:
                  BlocBuilder<ParentalbumlistingBloc, ParentalbumlistingState>(
                builder: (context, state) {
                  // return Container();
                  if (state is ParentalbumlistingLoading) {
                    return customLoadingScreen();
                  }

                  if (this.photoAlbums1.length > 0) {
                    return RefreshIndicator(
                      onRefresh: () async {
                        // print('testing');
                        // return null;
                        BlocProvider.of<ParentalbumlistingBloc>(context)
                          ..add(ParentalbumlistingInit());
                      },
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 24.0, right: 24.0, top: 24.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                //big header
                                Container(
                                  child: Container(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Container(
                                          child: Text(
                                            'teacher_photo_album_flow.listing_title'
                                                .tr(),
                                            style: CustomTextStyle
                                                .pageSectionTitle(context),
                                          ),
                                        ),
                                        SizedBox(
                                          height:
                                              2 * SizeConfig.heightMultiplier,
                                        ),
                                        GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          ParentPhotoAlbumDetail(
                                                              album:
                                                                  this.photoAlbums1[
                                                                      0])));
                                            },
                                            child: Container(
                                              child: Column(
                                                children: [
                                                  Container(
                                                    height: tinggi *
                                                        SizeConfig
                                                            .heightMultiplier,
                                                    width: double.infinity,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      child: Image.network(
                                                        this.photoAlbums1[0]
                                                            ['album_cover'],
                                                        fit: BoxFit.cover,
                                                        width: MediaQuery.of(
                                                                context)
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
                                                   if (this.photoAlbums1[0]
                                                              ['students'] !=
                                                          null &&
                                                      (this.photoAlbums1[0]
                                                                  ['students']
                                                              as List)
                                                          .isNotEmpty)
                                                    Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: 25,
                                                      child: ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount:
                                                            (this.photoAlbums1[
                                                                            0][
                                                                        'students']
                                                                    as List)
                                                                .length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          return Container(
                                                            margin:
                                                                EdgeInsets.only(
                                                                    right: 4),
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        2),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Color(
                                                                  0xFFD69FD1),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12),
                                                            ),
                                                            child: Text(
                                                              this.photoAlbums1[
                                                                          0][
                                                                      'students']
                                                                  [index],
                                                              style: TextStyle(
                                                                fontSize: 1.4 *
                                                                    SizeConfig
                                                                        .textMultiplier,
                                                                color: Color(
                                                                    0xFF666666),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                     
                                                      Expanded(
                                                        flex: 4,
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Text(
                                                            this.photoAlbums1[0]
                                                                ['title'],
                                                            style: CustomTextStyle
                                                                .titleOnelineEllipses(
                                                                    context),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        //  flex: 1,
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          child: Text(
                                                            this.photoAlbums1[0]
                                                                ['newDate'],
                                                            style: CustomTextStyle
                                                                .silentTextDate(
                                                                    context),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            )),
                                        SizedBox(
                                          height:
                                              3 * SizeConfig.heightMultiplier,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                photoAlbums2.length > 0
                                    // child box
                                    ? Container(
                                        child: Container(
                                          child: GridView.builder(
                                              shrinkWrap: true,
                                              primary: true,
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisSpacing: 1,
                                                      mainAxisSpacing:
                                                          ukuran.toDouble(),
                                                      crossAxisCount: 2),
                                              // itemCount:
                                              //     this.photoAlbums2.length,
                                              itemCount:
                                                  this.photoAlbums2.length > 50
                                                      ? 50
                                                      : this
                                                          .photoAlbums2
                                                          .length,
                                              itemBuilder:
                                                  (BuildContext ctx, i) {
                                                return GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  ParentPhotoAlbumDetail(
                                                                      album: this
                                                                              .photoAlbums2[
                                                                          i])));
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.all(5.0),
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            height: (tinggi -
                                                                    5) /
                                                                1.7 *
                                                                SizeConfig
                                                                    .heightMultiplier,
                                                            width:
                                                                double.infinity,
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              // child: this.photoAlbums2[i]['imageLoadFailed'] == true || this.photoAlbums2[i]['statusCode'] == 500
                                                              //   ? Image.asset('assets/images/placeholder_image.png', fit: BoxFit.cover)
                                                              //   : FadeInImage.assetNetwork(
                                                              //       placeholder: 'assets/images/album-image.png',
                                                              //       image: this.photoAlbums2[i]['album_cover'],
                                                              //       imageErrorBuilder: (context, error, stackTrace) {
                                                              //         // Handle the image load error
                                                              //         this.photoAlbums2[i]['imageLoadFailed'] = true;
                                                              //         return Image.asset('assets/images/placeholder_image.png');
                                                              //       },
                                                              //       fit: BoxFit.cover,
                                                              //       width: MediaQuery.of(context).size.width,
                                                              //     ),
                                                              child:
                                                                  CachedNetworkImage(
                                                                imageUrl: this.photoAlbums2[i]['imageLoadFailed'] ==
                                                                            true ||
                                                                        this.photoAlbums2[i]['statusCode'] ==
                                                                            500
                                                                    ? 'assets/images/placeholder_image.png'
                                                                    : this.photoAlbums2[
                                                                            i][
                                                                        'album_cover'],
                                                                placeholder: (context,
                                                                        url) =>
                                                                    Image.asset(
                                                                        'assets/images/placeholder_image.png'),
                                                                errorWidget:
                                                                    (context,
                                                                        url,
                                                                        error) {
                                                                  this.photoAlbums2[
                                                                              i]
                                                                          [
                                                                          'imageLoadFailed'] =
                                                                      true;
                                                                  return Image
                                                                      .asset(
                                                                          'assets/images/placeholder_image.png');
                                                                },
                                                                fit: BoxFit
                                                                    .cover,
                                                                width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width,
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 1.0 *
                                                                SizeConfig
                                                                    .heightMultiplier,
                                                          ),
                                                          if (this.photoAlbums2[
                                                                          i][
                                                                      'students'] !=
                                                                  null &&
                                                              (this.photoAlbums2[
                                                                              i]
                                                                          [
                                                                          'students']
                                                                      as List)
                                                                  .isNotEmpty)
                                                            Container(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              height: 25,
                                                              child: ListView
                                                                  .builder(
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                itemCount: (this.photoAlbums2[i]
                                                                            [
                                                                            'students']
                                                                        as List)
                                                                    .length,
                                                                itemBuilder:
                                                                    (context,
                                                                        index) {
                                                                  return Container(
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            right:
                                                                                4),
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            8,
                                                                        vertical:
                                                                            2),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Color(
                                                                          0xFFD69FD1),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12),
                                                                    ),
                                                                    child: Text(
                                                                      this.photoAlbums2[i]
                                                                              [
                                                                              'students']
                                                                          [
                                                                          index],
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            1.4 *
                                                                                SizeConfig.textMultiplier,
                                                                        color: Color(
                                                                            0xFF666666),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          Container(
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: Text(
                                                              this.photoAlbums2[
                                                                  i]['title'],
                                                              style: CustomTextStyle
                                                                  .titleOnelineEllipses(
                                                                      context),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 0.5 *
                                                                SizeConfig
                                                                    .heightMultiplier,
                                                          ),
                                                          Container(
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: Text(
                                                              this.photoAlbums2[
                                                                  i]['newDate'],
                                                              style: CustomTextStyle
                                                                  .silentTextDate(
                                                                      context),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ));
                                              }),
                                        ),
                                      )
                                    : SizedBox(
                                        height: 0,
                                      ),

// Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//     // Tombol "prev" hanya aktif jika halaman saat ini bukan halaman pertama
//     if (currentPage > 1)
//       IconButton(
//         onPressed: () {
//           setState(() {
//             currentPage -= 1;
//             BlocProvider.of<ParentalbumlistingBloc>(context)
//               ..add(ParentalbumlistingFetchPage(page: currentPage));
//           });
//         },
//         icon: Icon(Icons.arrow_back),
//       ),
//     // Menampilkan grup halaman
//     ...List.generate(
//       totalPages > 5 ? 5 : totalPages, // Jumlah maksimal halaman dalam satu grup
//       (index) {
//         final pageNumber = index + 1;
//         final page = currentPage + index;
//         // Menampilkan nomor halaman hanya jika halaman tersebut ada
//         if (page <= totalPages) {
//           return IconButton(
//             onPressed: () {
//               setState(() {
//                 currentPage = page;
//                 BlocProvider.of<ParentalbumlistingBloc>(context)
//                   ..add(ParentalbumlistingFetchPage(page: currentPage));
//               });
//             },
//             icon: Text(
//               page.toString(),
//               style: TextStyle(
//                 color: currentPageApi == page ? Colors.red : Colors.black, // Merah jika halaman saat ini
//               ),
//             ),
//           );
//         } else {
//           return SizedBox(); // Jika halaman tidak ada, tidak ditampilkan
//         }
//       },
//     ),
//     // Tombol "next" hanya aktif jika halaman saat ini bukan halaman terakhir
// // Tombol "next" hanya aktif jika halaman saat ini bukan halaman terakhir
// if (currentPage < totalPages)
//   IconButton(
//     onPressed: () {
//       setState(() {
//         currentPage += 1;
//         if (currentPage > totalPages - 4) { // Jika halaman saat ini berada di ujung daftar halaman
//           currentPage = totalPages - 3; // Geser ke halaman awal dari 5 halaman terakhir
//         }
//         BlocProvider.of<ParentalbumlistingBloc>(context)
//           ..add(ParentalbumlistingFetchPage(page: currentPage));
//       });
//     },
//     icon: Icon(Icons.arrow_forward),
//   ),

//   ],
// ),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Tombol "prev" hanya aktif jika halaman saat ini bukan halaman pertama
                                    if (currentPage > 1)
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            currentPage -=
                                                5; // Kembali ke grup halaman sebelumnya
                                            BlocProvider.of<
                                                ParentalbumlistingBloc>(context)
                                              ..add(ParentalbumlistingFetchPage(
                                                  page: currentPage));
                                          });
                                        },
                                        icon: Icon(Icons.arrow_back),
                                      ),
                                    // Menampilkan grup halaman
                                    ...List.generate(
                                      totalPages > 5
                                          ? 5
                                          : totalPages, // Jumlah maksimal halaman dalam satu grup
                                      (index) {
                                        pageNumber =
                                            (currentPage - 1) + index + 1;
                                        // Menampilkan nomor halaman hanya jika halaman tersebut ada
                                        print('pafge number ' +
                                            pageNumber.toString());
                                        if (pageNumber <= totalPages) {
                                          return IconButton(
                                            onPressed: () {
                                              print('currentPage api angka ' +
                                                  currentPageApi.toString());
                                              final selectedPageNumber =
                                                  (currentPage - 1) * 5 +
                                                      index +
                                                      1;
                                              setState(() {
                                                final currentPageAngka =
                                                    selectedPageNumber;
                                                BlocProvider.of<
                                                        ParentalbumlistingBloc>(
                                                    context)
                                                  ..add(
                                                      ParentalbumlistingFetchPage(
                                                          page:
                                                              currentPageAngka));
                                              });
                                            },
                                            icon: Text(
                                              pageNumber.toString(),
                                              style: TextStyle(
                                                color: currentPageApi ==
                                                        pageNumber
                                                    ? Colors.red
                                                    : Colors
                                                        .black, // Merah jika halaman saat ini
                                              ),
                                            ),
                                          );
                                        } else {
                                          return SizedBox(); // Jika halaman tidak ada, tidak ditampilkan
                                        }
                                      },
                                    ),
                                    // Tombol "next" hanya aktif jika halaman saat ini bukan halaman terakhir
                                    if (currentPage + 5 <=
                                        totalPages) // Periksa apakah masih ada grup halaman berikutnya
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            currentPage +=
                                                5; // Pindah ke grup halaman berikutnya
                                            currentPageApi += 1;
                                            pageNumber += 1;
                                            BlocProvider.of<
                                                ParentalbumlistingBloc>(context)
                                              ..add(ParentalbumlistingFetchPage(
                                                  page: currentPage));
                                          });
                                          print('currentPage ' +
                                              currentPage.toString());
                                          print('currentPage api next ' +
                                              currentPageApi.toString());
                                        },
                                        icon: Icon(Icons.arrow_forward),
                                      ),
                                  ],
                                ),

                                SizedBox(height: 25.0)
                              ],
                            ),
                          ),
                        ),
                        // ),
                      ),
                    );
                  } else {
                    return RefreshIndicator(
                      onRefresh: () async {
                        // print('testing');
                        // return null;
                        BlocProvider.of<ParentalbumlistingBloc>(context)
                          ..add(ParentalbumlistingInit());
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
  }
}
