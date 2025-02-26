import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../models/user.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginWithEmailAndPassword extends LoginEvent {
  final String email;
  final String password;

  LoginWithEmailAndPassword({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

// //when page is loaded
// class LoginPageLoaded extends LoginEvent {}
// class LoginReset extends LoginEvent {}
