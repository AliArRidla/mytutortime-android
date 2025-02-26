part of 'form_bloc_bloc.dart';

abstract class FormBlocState extends Equatable {
  const FormBlocState();

  @override
  List<Object> get props => [];
}

class FormBlocInitial extends FormBlocState {}

class FormBlocLoading extends FormBlocState {}

class FormBlocError extends FormBlocState {
  final String errorMsg;

  FormBlocError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class FormBlocSuccess extends FormBlocState {
  final String successMsg;
  FormBlocSuccess(this.successMsg);

  @override
  List<Object> get props => [successMsg];
}
