import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/tap_bounce_container.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:mytutortime/size_config.dart';



class CustomSnackbarError{
  // String errorMsg;
  CustomSnackbarError._();

  static showErrorSnackbar(BuildContext context, errorMsg){
    // Scaffold.of(context).showTopSnackBar()

    //   showTopSnackBar(
    //   context,
    //   Positioned(
    //     top:0.0,
    //     left: 0.0,
    //     width: double.infinity,
    //     child: Container(
    //       height: 30.0,
    //       // color: Color(0XFFFFCA34),
    //       decoration: BoxDecoration(
    //         borderRadius: BorderRadius.circular(10),
    //         color: Color(0XFFFFCA34),
    //       ),
    //       child: Center(
    //         child: Text(errorMsg, style: TextStyle(
    //           fontFamily: 'MuliLight',
    //           fontWeight: FontWeight.normal,
    //           fontSize: 1.8 * SizeConfig.textMultiplier,
    //           color: Color(0XFF303030),
    //           decoration: TextDecoration.none),
    //           textAlign: TextAlign.center,
    //           ),
    //       ))
    //   )
    // );


    showTopSnackBar(
      context,
      Container(

        width: double.infinity,
        child: Container(
          height: 30.0,
          // color: Color(0XFFFFCA34),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0XFFFFCA34),
          ),
          child: Center(
            child: Text(errorMsg, style: TextStyle(
              fontFamily: 'MuliLight',
              fontWeight: FontWeight.normal,
              fontSize: 1.8 * SizeConfig.textMultiplier,
              color: Color(0XFF303030),
              decoration: TextDecoration.none),
              textAlign: TextAlign.center,
              ),
          ))
      )
    );
  }

  static showDangerSnackbar(BuildContext context, errorMsg){
    // Scaffold.of(context).showTopSnackBar()

    //   showTopSnackBar(
    //   context,
    //   Positioned(
    //     top:0.0,
    //     left: 0.0,
    //     width: double.infinity,
    //     child: Container(
    //       height: 30.0,
    //       // color: Color(0XFFFFCA34),
    //       decoration: BoxDecoration(
    //         borderRadius: BorderRadius.circular(10),
    //         color: Color(0XFFFFCA34),
    //       ),
    //       child: Center(
    //         child: Text(errorMsg, style: TextStyle(
    //           fontFamily: 'MuliLight',
    //           fontWeight: FontWeight.normal,
    //           fontSize: 1.8 * SizeConfig.textMultiplier,
    //           color: Color(0XFF303030),
    //           decoration: TextDecoration.none),
    //           textAlign: TextAlign.center,
    //           ),
    //       ))
    //   )
    // );


    showTopSnackBar(
      context,
      Container(

        width: double.infinity,
        child: Container(
          height: 35.0,
          // color: Color(0XFFFFCA34),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color.fromARGB(255, 233, 92, 82),
          ),
          child: Center(
            child: Text(errorMsg, style: TextStyle(
              fontFamily: 'MuliLight',
              fontWeight: FontWeight.normal,
              fontSize: 1.8 * SizeConfig.textMultiplier,
              color: Color(0XFF303030),
              decoration: TextDecoration.none),
              textAlign: TextAlign.center,
              ),
          ))
      )
    );
  }


}
