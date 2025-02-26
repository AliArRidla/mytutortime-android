part of 'form_bloc_bloc.dart';

abstract class FormBlocEvent extends Equatable {
  const FormBlocEvent();

  @override
  List<Object> get props => [];
}

class FormSendingEvent extends FormBlocEvent {
  final int formId;
  final Map data;

  // ParenteventbookingProcessFreeBooking(this.eventId, this.ticketQuantity);
  FormSendingEvent(this.formId, this.data);

  @override
  List<Object> get props => [formId, data];
}
