part of 'parenteventlisting_bloc.dart';

abstract class ParenteventlistingState extends Equatable {
  const ParenteventlistingState();
  
  @override
  List<Object> get props => [];
}

class ParenteventlistingInitial extends ParenteventlistingState {}

class ParenteventlistingLoading extends ParenteventlistingState {}

class ParenteventlistingLoadingError extends ParenteventlistingState {
  final String errorMsg;

  ParenteventlistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];  
}

class ParenteventlistingLoaded extends ParenteventlistingState {
  final List<dynamic> eventList;
  final List<dynamic> bookedEventList;

  ParenteventlistingLoaded(this.eventList, this.bookedEventList);

  @override
  List<Object> get props => [eventList, bookedEventList];  
} 