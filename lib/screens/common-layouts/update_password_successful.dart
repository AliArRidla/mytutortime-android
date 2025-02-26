import 'package:flutter/material.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class UpdatePasswordSuccessful extends StatefulWidget {
  const UpdatePasswordSuccessful({ Key? key }) : super(key: key);

  @override
  _UpdatePasswordSuccessfulState createState() => _UpdatePasswordSuccessfulState();
}

class _UpdatePasswordSuccessfulState extends State<UpdatePasswordSuccessful> with TickerProviderStateMixin {

  bool _playAnimation = false;

  AnimationController? _animationController;

  double _iconWidth = 11 * SizeConfig.widthMultiplier;
  double _iconHeight = 11 * SizeConfig.heightMultiplier;
  int _popCount = 0;


  @override
  void initState() {
    // TODO: implement initState

    // await Future.delayed(duration: Duration(seconds: 2.0));
    waitForAnimation();
    //   _animationController = AnimationController(
    //   vsync: this,
    //   duration: Duration(seconds: 1),
    // )..forward();


    super.initState();

   
  }




  void waitForAnimation() async {
     await Future.delayed(Duration(milliseconds: 500));

     setState(() {
      _iconWidth = 15 * SizeConfig.widthMultiplier;
      _iconHeight = 15 * SizeConfig.heightMultiplier;
     });
      await Future.delayed(Duration(milliseconds: 500));

     setState(() {
      _iconWidth = 11 * SizeConfig.widthMultiplier;
      _iconHeight = 11 * SizeConfig.heightMultiplier;
     });
    //  await Future.delayed(Duration(seconds: 1));


  }

  @override
  Widget build(BuildContext context) {




    return Scaffold(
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
                    // Container(
                    //   child: Icon(TutorTimeIcons.icons_tick1),
                    // ),
                    Container(
                      width: 11 * SizeConfig.widthMultiplier,
                      height: 11 * SizeConfig.heightMultiplier,
                      margin: EdgeInsets.all(0.0),
                      child: Icon(TutorTimeIcons.icons_tick1, color: Color(0XFF94DB79),),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 0.8 * SizeConfig.widthMultiplier,
                          color: Color(0xFF94DB79),
                        )
                      ),
                    ),

                    // AnimatedContainer(
                    //   duration: const Duration(seconds: 1),
                    //   // transform: Matrix4.rotationX(10.0),
                    //   // curve: Curves.easeInBack,
                    //   width: _iconWidth,
                    //   height: _iconHeight,
                    //   margin: EdgeInsets.all(0.0),
                    //   child: Icon(TutorTimeIcons.icons_tick1, color: Color(0XFF94DB79),),
                    //   // child: AnimatedIcon(icon: AnimatedIcons.arrow_menu , progress: _animationController!),
                    //   decoration: BoxDecoration(
                    //     color: Colors.transparent,
                    //     shape: BoxShape.circle,
                    //     border: Border.all(
                    //       width: 0.8 * SizeConfig.widthMultiplier,
                    //       color: Color(0xFF94DB79),
                    //     )
                    //   ),
                    // ),
                    Container(
                      width: 60 * SizeConfig.widthMultiplier,
                      child: Text(
                      'password_updated_successful_page.title', //instructions
                      textAlign: TextAlign.center,
                      style: CustomTextStyle.pageSubtitle(context),
                    ).tr(),
                  ),
                // Container(
                //   padding: EdgeInsets.only(top: 2 * SizeConfig.heightMultiplier),
                //   width: 65 * SizeConfig.widthMultiplier,
                //   child: Text(
                //     'reset_password_page.instructions', //instructions
                //     textAlign: TextAlign.center,
                //     // style: TextStyle(
                //     //   fontFamily: 'MuliRegular',
                //     //   fontSize: 1.8 * SizeConfig.textMultiplier,
                //     //   height: 0.2 * SizeConfig.heightMultiplier,
                //     //   fontWeight: FontWeight.normal,
                //     //   color: Color(0XFF303030),
                //     // ),
                //     // style: Theme.of(context).textTheme.bodyText1,
                //     style: CustomTextStyle.instructionText(context),
                //   ).tr(),
                // ),
                Container(
                  margin: EdgeInsets.only(top: 6 * SizeConfig.heightMultiplier),
                  width: 70 * SizeConfig.widthMultiplier,
                  height: 5.5 * SizeConfig.heightMultiplier,
                  child: TextButton(
                    style: ButtonStyle(backgroundColor:  MaterialStateProperty.all(Color(0xff0071BB))),
                    child:Text('password_updated_successful_page.action_button', 
                    style: CustomTextStyle.buttonText(context)).tr(),
                    onPressed: () => {
                      // Navigator.of(context).pop(),
                      Navigator.popUntil(context, (route) {
                          return _popCount++ == 2;
                      }),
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