
import 'package:flutter/material.dart';
import 'size_config.dart';

extension CustomTextStyle on TextTheme {
  // TextStyle get error {
  //   return TextStyle(
  //     fontSize: 18.0,
  //     color: Colors.red,
  //     fontWeight: FontWeight.bold,
  //   );
  // }

  // static TextStyle error(BuildContext context) {
  //   return Theme.of(context).textTheme.headline1.copyWith(fontSize: 192.0);
  // }

  static TextStyle pageTitle(BuildContext context){
    return TextStyle( 
      fontFamily: 'MuliBlack',
      fontSize: 3.3 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      // color: Colors.green,
    );
  }

  static TextStyle pageTitleWhite(BuildContext context){
    return TextStyle( 
      fontFamily: 'MuliBlack',
      fontSize: 3.3 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFFFFFFFF),
      // color: Colors.green,
    );
  }

  static TextStyle pageSubtitle(BuildContext context){
    return TextStyle( 
      fontFamily: 'MuliBlack',
      fontSize: 2.7 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      height: 0.17 * SizeConfig.heightMultiplier
      // color: Colors.green,
    );
  }

  static TextStyle bodyTextLight(BuildContext context){
    return TextStyle( //for form placeholders
      fontFamily: 'MuliRegular',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal ,
      color: Color(0XFF303030)
    );
  }

  static TextStyle bodyTextSmall(BuildContext context){
    return TextStyle( //for form placeholders
      fontFamily: 'MuliRegular',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal ,
      color: Color(0XFF303030)
    );
  }

  static TextStyle bodyTextBold(BuildContext context){
    return TextStyle( //for form placeholders
      fontFamily: 'MuliBlack',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold ,
      color: Color(0XFF303030)
    );
  }
  // color: #303030;
  //   font-family: Muli;
  //   font-size: 24px;
  //   font-weight: 900;
  //   letter-spacing: 0;
  //   line-height: 34px;

  static TextStyle inkwellText(BuildContext context){
    return TextStyle( 
      fontFamily: 'MuliBlack',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      height: 0.17 * SizeConfig.heightMultiplier
      // color: Colors.green,
    );
  }


  static TextStyle pageSectionTitle(BuildContext context){
    return TextStyle( 
      fontFamily: 'MuliBlack',
      fontSize: 2.7 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      height: 0.17 * SizeConfig.heightMultiplier
      // color: Colors.green,
    );
  }


  static TextStyle formPlaceholderText(BuildContext context){
    return TextStyle( //for form placeholders
      fontFamily: 'MuliRegular',
      fontSize: 1.7 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal ,
      color: Color(0XFFC1C1C1),
    );
  }

  static TextStyle formInput(BuildContext context){
    return TextStyle(
      color: Color(0xFF303030),
      fontFamily: 'Muli',
      fontSize: 1.7 * SizeConfig.textMultiplier,
    );
  }

  static TextStyle links(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliExtraBold',
      fontSize: 1.4 * SizeConfig.textMultiplier,
      letterSpacing:0.2 * SizeConfig.textMultiplier,
      color: Color(0xFF303030)
      // color: Colors.red
    );
  }

  static TextStyle buttonText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBold',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      letterSpacing: 0.3 * SizeConfig.widthMultiplier,
      // color: Colors.red
      fontWeight: FontWeight.normal,
      color:Color(0xFFFFFFFF),
    );
  }

  static TextStyle instructionText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      height: 1.8,
      fontWeight: FontWeight.normal,
      color: Color(0XFF303030),
      // color: Colors.red,
    );

  }

  static TextStyle drawerMenuText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 2.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      // color: Colors.red,
    );
  }

  static TextStyle formLabel(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.5 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      color: Color(0XFFC1C1C1),
      // color: Colors.red,
    );
  }

  static TextStyle formValue(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      color: Color(0XFF303030),
      height: 0.13 * SizeConfig.heightMultiplier

      // color: Colors.red,
    );
  }

  static TextStyle formValueDisabled(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.7 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      // color: Color(0XFF303030),
      color: Color(0XFFC1C1C1),
      // color: Colors.red,
    );
  }

  static TextStyle outlineButtonText(BuildContext content){
    return TextStyle(
      color: Color(0xFF0071BB),
      fontFamily: 'Muli',
      fontSize: 1.6 * SizeConfig.textMultiplier,
    );
  }

  static TextStyle formInstructionHintText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.2 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.normal,
      color: Color(0XFF303030),
      // color: Colors.red,
    );
  }

  static TextStyle formErrorText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.4 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.normal,
      color: Colors.red,
    );
  }


 static TextStyle silentText(BuildContext context){
    return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.4 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.normal,
      color: Color(0xFFC1C1C1),
    );
  }

   static TextStyle silentTextMedium(BuildContext context){
    return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.bold,
      color: Color(0xFFC1C1C1),
    );
  }

  static TextStyle silentTextLabel(BuildContext context){
    return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.7 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.normal,
      color: Color(0xFFC1C1C1),
    );
  }

  static TextStyle silentTinyText(BuildContext context){
    return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.0 * SizeConfig.textMultiplier,
      // height: 1.8,
      fontWeight: FontWeight.normal,
      color: Color(0xFFC1C1C1),
    );
  }


  static TextStyle listActionTest(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBold',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      letterSpacing: 0.2 * SizeConfig.widthMultiplier,
      // color: Colors.red
      fontWeight: FontWeight.normal,
      color:Color(0xFF303030),
    );
  }


  static TextStyle pincodeNumbers(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 2.5 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030)
    );
  }

// .ruby-herrera {
//   height: 17px;
//   width: 94px;
//   color: #FFFFFF;
//   font-family: Muli;
//   font-size: 14px;
//   font-weight: 900;
//   letter-spacing: 0;
//   line-height: 17px;
// }
  static TextStyle titleSmallWhite(BuildContext context){
    return TextStyle(
      color: Color(0xFFFFFFFF),
      fontFamily: 'Muli',
      fontWeight: FontWeight.w900,
      fontSize: 1.8 * SizeConfig.textMultiplier,
    );
  }

  static TextStyle subtitleSmallWhite(BuildContext context){
    return TextStyle(
      color: Color(0xFFFFFFFF),
      fontFamily: 'Muli',
      // fontWeight: FontWeight.w900,
      fontSize: 1.6 * SizeConfig.textMultiplier,
    );
  }


  //children name
// height: 28px;
//   width: 41px;
//   color: #303030;
//   font-family: Muli;
//   font-size: 16px;
//   font-weight: 900;
//   letter-spacing: 0;
//   line-height: 28px;
//   text-align: center;
static TextStyle boldSmallTitle(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 2.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030)
    );
}

static TextStyle boldLittleTitle(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030)
    );
}

static TextStyle appBarTitle(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFFFFFFFF)
    );
}

static TextStyle appBarTitleBlack(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      letterSpacing: 0,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030)
    );
}

static TextStyle appBarTitleBlackThin(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.7 * SizeConfig.textMultiplier,
      letterSpacing: 0,
      fontWeight: FontWeight.normal,
      color: Color(0XFF303030),
      
    );
}
static TextStyle redShortTitle(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFFEC1C24)
    );
}

static TextStyle redShortTitleLight(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliRegular',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: Color(0XFFEC1C24)
    );
}


static TextStyle floatingActionButtonText(BuildContext context){
    return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFFFFFFFF)
    );
}

static TextStyle bottomActionsheetOptionsText(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBold',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      // letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030)
    );
}

static TextStyle alertDialogContinueText(BuildContext context){
  return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030)
    );
}

static TextStyle alertDialogCancelText(BuildContext context){
  return TextStyle(
      fontFamily: 'Muli',
      fontSize: 1.6 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF0071BB),
    );
}

static TextStyle  mediumPlaceholderText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliBlack',
      // height: 0.6 * SizeConfig.heightMultiplier,
      fontSize: 2.5 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFFC1C1C1),
      // height: 2.0,
    );
}

static TextStyle largePlaceholderText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliBlack',
      // height: 0.6 * SizeConfig.heightMultiplier,
      fontSize: 4.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFFC1C1C1),
      // height: 2.0,
    );
}

static TextStyle regularPlaceholderText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliRegular',
      // height: 0.6 * SizeConfig.heightMultiplier,
      fontSize: 2.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      // letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFFC1C1C1),
      // height: 2.0,
    );
}
static TextStyle largeInputText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliBlack',
      // height: 0.3 * SizeConfig.heightMultiplier,
      fontSize: 3.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030),
    );
}

static TextStyle mediumInputText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliBlack',
      // height: 0.15 * SizeConfig.heightMultiplier,
      fontSize: 2.5 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030),
    );
}

static TextStyle titleOnelineEllipses(BuildContext context){
    return TextStyle(
      fontFamily: 'MuliBlack',
      fontSize: 1.8 * SizeConfig.textMultiplier,
      letterSpacing: 0,
      fontWeight: FontWeight.bold,
      color: Color(0XFF303030),
      overflow: TextOverflow.ellipsis,
    );
}

static TextStyle silentTextDate(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliRegular',
      // height: 0.3 * SizeConfig.heightMultiplier,
      fontSize: 1.2 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      // letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030),
      overflow: TextOverflow.ellipsis,
    );
}

static TextStyle silentTextDateMultiline(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliRegular',
      // height: 0.3 * SizeConfig.heightMultiplier,
      fontSize: 1.5 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.normal,
      // letterSpacing: 0.2 * SizeConfig.textMultiplier,
      color: Color(0XFF303030),
      // overflow: TextOverflow.ellipsis,
    );
}


static TextStyle alertButtonText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliExtraBold',
      fontSize: 1.4 * SizeConfig.textMultiplier,
      letterSpacing:0.2 * SizeConfig.textMultiplier,
      color: Color(0xFF303030)
    );
}

static TextStyle alertCancelButtonText(BuildContext context){
  return TextStyle(
      fontFamily: 'MuliExtraBold',
      fontSize: 1.4 * SizeConfig.textMultiplier,
      letterSpacing:0.2 * SizeConfig.textMultiplier,
      color: Color(0xFF0071BB)
    );
}


}

