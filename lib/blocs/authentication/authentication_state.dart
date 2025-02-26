// part of 'authentication_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../models/user.dart';

abstract class AuthenticationState extends Equatable {
  const AuthenticationState();

  @override
  List<Object> get props => [];
}

class AuthenticationInitial extends AuthenticationState {}

class AuthenticationLoading extends AuthenticationState {}

class AuthenticationNotAuthenticated extends AuthenticationState {}

//when user is logged in successfully
class AuthenticationAuthenticated extends AuthenticationState {
  final User user;
  AuthenticationAuthenticated({required this.user});
}

//when user is logged in successfully as a Teacher
class AuthenticationAuthenticatedTeacher extends AuthenticationState {
  final User? user;
  AuthenticationAuthenticatedTeacher({required this.user});
}

//when user is logged in successfully as a PArent
class AuthenticationAuthenticatedParent extends AuthenticationState {
  final User? user;
  AuthenticationAuthenticatedParent({required this.user});
}

//when user is logged in successfully as an Admin
class AuthenticationAuthenticatedAdmin extends AuthenticationState {
  final User? user;
  AuthenticationAuthenticatedAdmin({required this.user});
}

class AuthenticationFailure extends AuthenticationState {
  final String message;
  AuthenticationFailure({required this.message});

  @override
  List<Object> get props => [message];
}
