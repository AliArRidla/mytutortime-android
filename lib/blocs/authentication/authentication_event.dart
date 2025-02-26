// part of 'authentication_bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../models/user.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => [];
}

//when the app is launched
class AppLaunching extends AuthenticationEvent{}

//when app is loaded
class AppLoaded extends AuthenticationEvent{}

//when user is logged in 
class UserLoggedIn extends AuthenticationEvent{
  final User? user;

  UserLoggedIn({required this.user});

  @override 
  List<Object?> get props => [user];
}

//when user has logged out
class UserLoggedOut extends AuthenticationEvent{}