part of 'parentinvoicelisting_bloc.dart';

abstract class ParentinvoicelistingState extends Equatable {
  const ParentinvoicelistingState();
  
  @override
  List<Object> get props => [];
}

class ParentinvoicelistingInitial extends ParentinvoicelistingState {}

class ParentinvoicelistingLoading extends ParentinvoicelistingState{}

class ParentinvoicelistingLoadingError extends ParentinvoicelistingState{
  final String errorMsg;

  ParentinvoicelistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}


class ParentinvoicelistingLoaded extends ParentinvoicelistingState{
  final List<dynamic> invoiceList;

  ParentinvoicelistingLoaded(this.invoiceList);

  @override
  List<Object> get props => [invoiceList];
}