import 'package:flutter/material.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

Future<dynamic> customAlertDialogue(mainContext, String mainText) {
  return showDialog(
    context: mainContext,
    barrierDismissible : false,
    builder: (BuildContext dialogContext) {
      // return object of type Dialog
      return AlertDialog(
        title: Icon(TutorTimeIcons.icons_warning, size: 4 * SizeConfig.textMultiplier,color: Color(0xFFFFCA34)),
        content: new Text(mainText,textAlign: TextAlign.center, style: CustomTextStyle.instructionText(mainContext),),
        actionsAlignment:MainAxisAlignment.center,
        actions: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextButton(
                child: Text('continue', textAlign: TextAlign.center, style: CustomTextStyle.alertDialogContinueText(mainContext)),
                onPressed: (){
                  Navigator.of(dialogContext).pop();
                  Navigator.of(mainContext).pop();
                }
              ),
              TextButton(
                child: Text('Cancel',textAlign: TextAlign.center, style: CustomTextStyle.alertDialogCancelText(mainContext)),
                onPressed: (){ 
                  Navigator.of(dialogContext).pop();
                }
              ),
            ],
          )
          // usually buttons at the bottom of the dialog
        ],
      );
    });
}