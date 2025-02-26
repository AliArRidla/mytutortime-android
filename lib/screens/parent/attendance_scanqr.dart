import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentAttendanceQr/parentattendanceqr_bloc.dart';
import 'package:mytutortime/blocs/parentAttendance/parentattendance_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/screens/parent/attendance_success.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class AttendanceScanQrPage extends StatefulWidget {
  final List<Child>? childList;
  final String? attendanceType;
  final List<dynamic>? temperatureList;

  const AttendanceScanQrPage(
      {this.childList, this.attendanceType, this.temperatureList, Key? key})
      : super(key: key);

  @override
  _AttendanceScanQrPageState createState() => _AttendanceScanQrPageState();
}

class _AttendanceScanQrPageState extends State<AttendanceScanQrPage> {
  Barcode? result;
  String? scannedData = '';
  bool? reScan = false;
  QRViewController? qrController;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  void _onQRViewCreated(QRViewController controller) {
    this.qrController = controller;
    // print('testing');

    controller.scannedDataStream.listen((scanData) async {
      HapticFeedback.lightImpact();
      controller.pauseCamera();
      // print('the scanned data from the barcode is : ');
      // print(scanData.code);

      if(widget.attendanceType == "in"){
        BlocProvider.of<ParentattendanceqrBloc>(context).add(QrcodeScannedForCheckin(
          scanData.code!, widget.childList!, widget.temperatureList!));
      }else{
        //checkout
         BlocProvider.of<ParentattendanceqrBloc>(context).add(QrcodeScannedForCheckout(scanData.code!,widget.childList!));
      }
      
    });
  }

  void _resumeCamera() async {
    await this.qrController!.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    // print('reached scan qr page');
    // print('the children list is: ');
    // // print(widget.childList)
    widget.childList!.forEach((kid) {
      // print('${kid.firstName}');
    });
    // print('the temperature list');

    // print(widget.temperatureList);

    // print(BlocProvider.of<ParentattendanceBloc>(context));
    // print(identityHashCode(BlocProvider.of<ParentattendanceBloc>(context)));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<ParentattendanceBloc>(context),
        ),
        BlocProvider.value(
          value: BlocProvider.of<ParentattendanceqrBloc>(context),
          // create: (context) => ParentattendanceqrBloc(),
        ),
      ],
      child: BlocListener<ParentattendanceqrBloc, ParentattendanceqrState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParentattendanceqrScanned) {
            // print('the state has changed in the listener');
            scannedData = state.data;
            // reScan = true;
          }

          if (state is ParentattendanceqrRescan) {
            // print('initial state is triggered already!');
            // reScan = false;
            _resumeCamera();
          }

          if (state is ParentattendanceqrError) {
            CustomSnackbarError.showErrorSnackbar(context, '${state.error}');
            reScan = true;
          }

          if (state is ParentattendanceqrSuccessful) {
            // CustomSnackbarError.showErrorSnackbar(context, 'all went well!');

            Navigator.of(context).push(MaterialPageRoute<ParentattendanceBloc>(
                builder: (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(
                            value:
                                BlocProvider.of<ParentattendanceBloc>(context),
                          ),
                          BlocProvider.value(
                            value:
                                BlocProvider.of<ParentattendanceBloc>(context),
                          ),
                        ],
                        child: AttendanceSuccessPage(
                          childrenList: state.childrenList,
                          operation: state.operation,
                        ))));
          }
        },
        child: BlocBuilder<ParentattendanceqrBloc, ParentattendanceqrState>(
            builder: (context, state) {
          return Builder(
            builder: (context) {
              return Scaffold(
                appBar: AppBar(
                  title: widget.attendanceType == "in"
                      ? Text('parent_attendance_qr_page.title_check_in'.tr(),
                          style: CustomTextStyle.appBarTitle(context))
                      : Text(
                          'parent_attendance_qr_page.title_check_out'.tr(),
                          style: CustomTextStyle.appBarTitle(context),
                        ),
                  centerTitle: true,
                  backgroundColor: Color(0XFFEC1C24),
                ),
                body: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Container(
                          width: 60 * SizeConfig.widthMultiplier,
                          height: 30 * SizeConfig.heightMultiplier,
                          child: Stack(
                            children: [
                              //   Center(
                              //   child:
                              //   Container(
                              //     decoration: BoxDecoration(
                              //       color: Colors.white,
                              //       shape: BoxShape.rectangle,
                              //       borderRadius: BorderRadius.only(topLeft: Radius.circular(0.0),),
                              //       // border: Border
                              //       // border: Border.fromBorderSide(side: BorderSide(left:))
                              //       boxShadow: [
                              //         BoxShadow(color: Colors.green, spreadRadius: 3),
                              //       ]
                              //     ),
                              //     // color: Colors.amber,
                              //     width: 80 * SizeConfig.widthMultiplier,
                              //     height: 30 * SizeConfig.heightMultiplier,
                              //   ),
                              // ),
                              Center(
                                child: Container(
                                    width: 60 * SizeConfig.widthMultiplier,
                                    height: 30 * SizeConfig.heightMultiplier,
                                    color: Colors.red,
                                    child: QRView(
                                        key: qrKey,
                                        onQRViewCreated: _onQRViewCreated)),
                                // child: QRView(key: qrKey, onQRViewCreated: _customQr(this.qrController,"tr"))),
                              ),
                              Positioned(
                                  top: 0,
                                  left: 0,
                                  child: Container(
                                      width: 22 * SizeConfig.widthMultiplier,
                                      height: 10 * SizeConfig.heightMultiplier,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                          left: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                        ),
                                      ))),

                              Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                      width: 22 * SizeConfig.widthMultiplier,
                                      height: 10 * SizeConfig.heightMultiplier,
                                      // color: Colors.red,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                          right: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                        ),
                                      ))),
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                      width: 22 * SizeConfig.widthMultiplier,
                                      height: 10 * SizeConfig.heightMultiplier,
                                      // color: Colors.red,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        border: Border(
                                          right: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                          bottom: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                        ),
                                      ))),
                              Positioned(
                                  bottom: 0,
                                  left: 0,
                                  child: Container(
                                      width: 22 * SizeConfig.widthMultiplier,
                                      height: 10 * SizeConfig.heightMultiplier,
                                      // color: Colors.red,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          left: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                          bottom: BorderSide(
                                              width: 2.0,
                                              color: Color(0XFFEC1C24)),
                                        ),
                                      ))),
                            ],
                          ),
                        ),
                      ),
                      // Container(
                      //   child: Text(scannedData.toString()),
                      // ),
                      reScan == true
                          ? ElevatedButton(
                              // disabledColor: Color(0XFFA6CEE7),
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Color(0XFF0071BB)),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3.0),
                                      // side: BorderSide(color: Colors.red)
                                    ),
                                  )),
                              onPressed: () => {
                                    // BlocProvider.of<ParentattendanceqrBloc>(context)..add(Initial())
                                    BlocProvider.of<ParentattendanceqrBloc>(
                                        context)
                                      ..add(ParentattendanceQrcodeRescan()),
                                  },
                              child: Text(
                                'parent_attendance_qr_page.btn_re_scan',
                                // style: TextStyle(color: Color(0XFFFFFFFF)),
                                style: CustomTextStyle.buttonText(context),
                              ).tr())
                          : SizedBox(
                              height: 0,
                            )
                    ]),
              );
            },
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    qrController?.dispose();
    super.dispose();
  }
}
