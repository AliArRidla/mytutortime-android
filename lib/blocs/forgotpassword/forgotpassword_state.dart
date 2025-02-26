// part of 'forgotpassword_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../models/user.dart';

abstract class ForgotpasswordState extends Equatable {
  const ForgotpasswordState();
  
  @override
  List<Object?> get props => [];
}

class ForgotpasswordInitial extends ForgotpasswordState {}

class ForgotpasswordLoading extends ForgotpasswordState {}


class ForgotpasswordError extends ForgotpasswordState {
  final String? error;
  ForgotpasswordError({required this.error});

  @override
  List<Object?> get props => [error];

}

class ForgotpasswordSuccessful extends ForgotpasswordState {}
