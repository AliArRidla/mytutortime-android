part of 'parentinvoicelisting_bloc.dart';

abstract class ParentinvoicelistingEvent extends Equatable {
  const ParentinvoicelistingEvent();

  @override
  List<Object> get props => [];
}



class ParentinvoicelistingInitialEvent extends ParentinvoicelistingEvent{}