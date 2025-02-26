// part of 'forgotpassword_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../models/user.dart';

abstract class ForgotpasswordEvent extends Equatable {
  const ForgotpasswordEvent();

  @override
  List<Object> get props => [];
}


class ForgotpasswordResetButton extends ForgotpasswordEvent{
  final String email;

  ForgotpasswordResetButton(this.email);

  @override
  List<Object> get props => [email];
}

