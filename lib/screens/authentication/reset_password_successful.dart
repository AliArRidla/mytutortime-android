import 'package:flutter/material.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_text_styles.dart';

class ResetPasswordSuccessful extends StatelessWidget {
  const ResetPasswordSuccessful({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {

          return Scaffold(
      // backgroundColor: Color(0XFFF0F3FA),
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      // ),
      
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background-pattern.png"),
            fit: BoxFit.cover,
          ),
        ),
        child:  Stack(
          
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Positioned(
              //   // alignment: Alignment.topLeft,
              //   top:30.0,
              //   left:5.0,
              //   child: IconButton(icon: Icon(Icons.arrow_back_ios_sharp), onPressed: (){
              //     // print('back button pressed!');
              //     Navigator.of(context).pop();
              //   })),
        
              Center(
                child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            // mainAxisSize: MainAxisSize.min,

                  children: [
                    Text(
                  'reset_password_page.title', //instructions
                  textAlign: TextAlign.center,
                  // style: TextStyle(
                  //   fontFamily: 'MuliBlack',
                  //   fontSize: 3.2 * SizeConfig.textMultiplier,
                  //   fontWeight: FontWeight.bold,
                  //   color: Color(0XFF303030),
                  // ),
                  // style: Theme.of(context).textTheme.headline1,
                  style: CustomTextStyle.pageTitle(context),
                ).tr(),
                Container(
                  padding: EdgeInsets.only(top: 2 * SizeConfig.heightMultiplier),
                  width: 65 * SizeConfig.widthMultiplier,
                  child: Text(
                    'reset_password_page.instructions', //instructions
                    textAlign: TextAlign.center,
                    // style: TextStyle(
                    //   fontFamily: 'MuliRegular',
                    //   fontSize: 1.8 * SizeConfig.textMultiplier,
                    //   height: 0.2 * SizeConfig.heightMultiplier,
                    //   fontWeight: FontWeight.normal,
                    //   color: Color(0XFF303030),
                    // ),
                    // style: Theme.of(context).textTheme.bodyText1,
                    style: CustomTextStyle.instructionText(context),
                  ).tr(),
                ),
                Container(
                  margin: EdgeInsets.only(top: 3 * SizeConfig.heightMultiplier),
                  width: 70 * SizeConfig.widthMultiplier,
                  height: 5.5 * SizeConfig.heightMultiplier,
                  child: TextButton(
                    style: ButtonStyle(backgroundColor:  MaterialStateProperty.all(Color(0xff0071BB))),
                    child:Text('reset_password_page.button', 
                    style: CustomTextStyle.buttonText(context)).tr(),
                    onPressed: () => {
                      Navigator.of(context).pop()
                    },
                  )
                )
                // BlocProvider(
                //   create: (context) {
                //     return ForgotpasswordBloc(
                //         authenticationRepository:
                //             RepositoryProvider.of<AuthenticationRepository>(
                //                 context),
                //         authenticationBloc: context.read<AuthenticationBloc>());
                //   },
                //   child: ForgotPasswordForm(),
                // )
                  ]
                ),
              )
              
            ],
          ),

      ),
    );
   
  }
}