
import 'package:flutter/material.dart';
import 'size_config.dart';

extension CustomButtonStyle on ButtonTheme {


  static ButtonStyle buttonOutlineStyle(BuildContext context){

    // return ButtonStyle(
    //   backgroundColor: MaterialStateProperty.all(Color(0XFF0071BB)),
    //   shape: MaterialStateProperty.all<RoundedRectangleBorder>(
    //         RoundedRectangleBorder(
    //           borderRadius: BorderRadius.circular(3.0),
    //           // side: BorderSide(color: Colors.red)
    //         ),
    //   )
    // );

    return ButtonStyle(
      backgroundColor: MaterialStateProperty.all(Color(0XFFFFFFFF)),
      // backgroundColor: MaterialStateProperty.all(Colors.red),
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3.0),
              // side: BorderSide(color: Colors.red)
            ),
      ),
      side: MaterialStateProperty.all<BorderSide>(
        BorderSide(
          width: 2.0,
          color: Color(0XFF0071BB),
        )
      ),
    );
  }




}