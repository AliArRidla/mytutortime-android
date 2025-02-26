import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/login/login_bloc.dart';
import 'package:mytutortime/blocs/login/login_state.dart';
import 'package:mytutortime/blocs/login/login_event.dart';
import 'package:mytutortime/blocs/resetPassword/reset_password_bloc.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/screens/common-layouts/update_password_successful.dart';
import 'package:mytutortime/screens/parent/bottom_navigation.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import '../../blocs/login/login_bloc.dart';
import 'login_form.dart';
import 'package:mytutortime/custom_text_styles.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({Key? key}) : super(key: key);

  @override
  _ResetPasswordPageState createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  AuthenticationRepository _authenticationRepository =
      AuthenticationRepository();
  bool _isButtonEnabled = false;

  String _currentPassword = '';
  String _newPassword = '';
  String _newConfirmationPassword = '';
  String _errorMsg = '';

  void onChanged(resetBloc) {
    resetBloc.add(FieldsChangedEvent(
        _currentPassword, _newPassword, _newConfirmationPassword));
  }

  void submitForm(resetBloc) {
    resetBloc.add(UpdatePasswordEvent(
        _currentPassword, _newPassword, _newConfirmationPassword));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
          backgroundColor: Color(0XFFFFFFFF),
          elevation: 0.0,
          shadowColor: Color(0xFFE8E8E8),
          centerTitle: true,
          title: Text(
              // 'parent_home_page.title'.tr(),
              'account_reset_password_page.appbar_title'.tr(),
              style: CustomTextStyle.drawerMenuText(context)),
        ),
        backgroundColor: Color(0XFFFFFFFF),
        body: SingleChildScrollView(
          //  BlocProvider(
          //         create: (context) {
          //           return LoginBloc(
          //               authenticationRepository:
          //                   RepositoryProvider.of<AuthenticationRepository>(
          //                       context),
          //               authenticationBloc: context.read<AuthenticationBloc>());
          //         },
          //         child: LoginForm(),
          //       )
          // BlocProvider(
          //         create: (context) => PreferencesBloc(preferencesRepository: _preferencesRepository)..add(InitialEvent()))

          child: BlocProvider(
              create: (context) => ResetPasswordBloc(
                  authenticationRepository: _authenticationRepository),
              child: BlocListener<ResetPasswordBloc, ResetPasswordState>(
                listener: (context, state) {

                  if(state is ResetPasswordFailed) {
                    CustomSnackbarError.showErrorSnackbar(context, state.error);
                  }

                  if(state is ResetPasswordSuccessful){
                    _formKey.currentState?.reset();
                    _currentPassword = '';
                    _newPassword = '';
                    _newConfirmationPassword = '';
                    // CustomSnackbarError.showErrorSnackbar(context, state.message);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => UpdatePasswordSuccessful()),
                    );

                  }

                },
                child: BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
                    builder: (context, state) {
                  // if(state is ResetPasswordLoading){
                  //   return Text('loading...');
                  // }

                  if (state is EnableResetButton) {
                    _isButtonEnabled = true;
                    _errorMsg = '';
                  }

                  if (state is DisableResetButton) {
                    _isButtonEnabled = false;
                  }

                  if (state is InputError) {
                    _errorMsg = state.errorMsg;
                  }

                  if (state is ResetPasswordLoading) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: 30 * SizeConfig.heightMultiplier,
                            bottom: 10 * SizeConfig.heightMultiplier),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 80.0 * SizeConfig.widthMultiplier,
                              child: Form(
                                key: _formKey,
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      SizedBox(
                                          height: 8.0 *
                                              SizeConfig.heightMultiplier),
                                      TextFormField(
                                        initialValue: _currentPassword,
                                        obscureText: true,
                                        decoration: new InputDecoration(
                                            labelText: tr(
                                                'account_reset_password_page.current_password'),
                                            labelStyle: CustomTextStyle
                                                .formPlaceholderText(context),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.auto,
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFFCA34),
                                                  width: 1.5),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFC1C1C1),
                                                  width: 1.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFF0000),
                                                  width: 1.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFF0000),
                                                  width: 1.0),
                                            ),
                                            // hintText: 'Email address',
                                            // hintText: tr('account_reset_password_page.current_password'),
                                            // hintStyle: Theme.of(context).textTheme.caption
                                            hintStyle: CustomTextStyle
                                                .formPlaceholderText(context)),
                                        onChanged: (val) => {
                                          // BlocProvider.of<ResetPasswordBloc>(context).add()
                                          _currentPassword = val.trim(),
                                          onChanged(BlocProvider.of<
                                              ResetPasswordBloc>(context))
                                        },
                                      ),
                                      SizedBox(
                                          height: 3.0 *
                                              SizeConfig.heightMultiplier),
                                      TextFormField(
                                        initialValue: _newPassword,
                                        obscureText: true,
                                        decoration: new InputDecoration(
                                          labelText: tr(
                                              'account_reset_password_page.new_password'),
                                          labelStyle: CustomTextStyle
                                              .formPlaceholderText(context),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Color(0XFFFFCA34),
                                                width: 1.5),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Color(0XFFC1C1C1),
                                                width: 1.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Color(0XFFFF0000),
                                                width: 1.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Color(0XFFFF0000),
                                                width: 1.0),
                                          ),
                                          // hintText: 'Email address',
                                          // hintText: tr('account_reset_password_page.new_password'),
                                          // hintStyle: Theme.of(context).textTheme.caption
                                          hintStyle: CustomTextStyle
                                              .formPlaceholderText(context),
                                        ),
                                        onChanged: (val) => {
                                          _newPassword = val.trim(),
                                          onChanged(BlocProvider.of<
                                              ResetPasswordBloc>(context))
                                        },
                                      ),
                                      Text(
                                        tr('account_reset_password_page.minimum_8_characters'),
                                        style: CustomTextStyle
                                            .formInstructionHintText(context),
                                        textAlign: TextAlign.right,
                                      ),
                                      SizedBox(
                                          height: 3.0 *
                                              SizeConfig.heightMultiplier),
                                      TextFormField(
                                        initialValue: _newConfirmationPassword,
                                        obscureText: true,
                                        decoration: new InputDecoration(
                                            labelText: tr(
                                                'account_reset_password_page.confirm_new_password'),
                                            labelStyle: CustomTextStyle
                                                .formPlaceholderText(context),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFFCA34),
                                                  width: 1.5),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFC1C1C1),
                                                  width: 1.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFF0000),
                                                  width: 1.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0XFFFF0000),
                                                  width: 1.0),
                                            ),
                                            // hintText: 'Email address',
                                            // hintText: tr('account_reset_password_page.confirm_new_password'),
                                            // hintStyle: Theme.of(context).textTheme.caption
                                            hintStyle: CustomTextStyle
                                                .formPlaceholderText(context)),
                                        onChanged: (val) => {
                                          _newConfirmationPassword = val.trim(),
                                          onChanged(BlocProvider.of<
                                              ResetPasswordBloc>(context))
                                        },
                                      ),
                                      SizedBox(
                                        height:
                                            3.0 * SizeConfig.heightMultiplier,
                                      ),
                                      Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            _errorMsg,
                                            style:
                                                CustomTextStyle.formErrorText(
                                                    context),
                                          )),
                                      SizedBox(
                                          height: 4.0 *
                                              SizeConfig.heightMultiplier),
                                      Align(
                                        alignment: Alignment.center,
                                        child: SizedBox(
                                          height:
                                              6.0 * SizeConfig.heightMultiplier,
                                          // width: double.infinity,
                                          width:
                                              70 * SizeConfig.widthMultiplier,
                                          child: ElevatedButton(
                                              // disabledColor: Color(0XFFA6CEE7),
                                              style: ButtonStyle(
                                                  backgroundColor:
                                                      _isButtonEnabled
                                                          ? MaterialStateProperty
                                                              .all(Color(
                                                                  0XFF0071BB))
                                                          : MaterialStateProperty
                                                              .all(Color
                                                                  .fromRGBO(
                                                                      0,
                                                                      113,
                                                                      187,
                                                                      0.35)),
                                                  shape:
                                                      MaterialStateProperty.all<
                                                          RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3.0),
                                                      // side: BorderSide(color: Colors.red)
                                                    ),
                                                  )),
                                              onPressed: _isButtonEnabled
                                                  ? () => {
                                                        // if(_formKey.currentState!.validate()){
                                                        //   //all good to go
                                                        //   print('form can be submitted')
                                                        // }
                                                        submitForm(BlocProvider
                                                            .of<ResetPasswordBloc>(
                                                                context))
                                                      }
                                                  : null,
                                              // onPressed: () => {},
                                              // onPressed: () {
                                              //   // if (_formKey.currentState.validate()) {
                                              //   //   _saveForm();
                                              //   // } else {
                                              //   //   return null;
                                              //   // }
                                              // },
                                              child: Text(
                                                tr('account_reset_password_page.button_reset'),
                                                // style: TextStyle(color: Color(0XFFFFFFFF)),
                                                style:
                                                    CustomTextStyle.buttonText(
                                                        context),
                                              )),
                                        ),
                                      )
                                    ]),
                              ),
                            ),
                          ]),
                    ],
                  );
                }),
              )),
        ));
  }
}
