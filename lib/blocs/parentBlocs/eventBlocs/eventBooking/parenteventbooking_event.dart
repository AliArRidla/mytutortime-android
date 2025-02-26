part of 'parenteventbooking_bloc.dart';

abstract class ParenteventbookingEvent extends Equatable {
  const ParenteventbookingEvent();

  @override
  List<Object> get props => [];
}

class ParenteventbookingInitEvent extends ParenteventbookingEvent {}

class ParenteventbookingTicketNoUpdated extends ParenteventbookingEvent {
  final int noOftickets;
  final double pricePerTicket;

  ParenteventbookingTicketNoUpdated(this.noOftickets, this.pricePerTicket);

  @override
  List<Object> get props => [noOftickets, pricePerTicket];
}

class ParenteventbookingProcessPayment extends ParenteventbookingEvent {
  final double totalPrice;
  final int eventId;
  final int ticketQuantity;
  final String nameEvent;

  ParenteventbookingProcessPayment(this.totalPrice, this.eventId, this.ticketQuantity, this.nameEvent);

  @override
  List<Object> get props => [totalPrice, eventId, ticketQuantity];
}

class ParenteventbookingProcessFreeBooking extends ParenteventbookingEvent {
  final int eventId;
  final int ticketQuantity;

  ParenteventbookingProcessFreeBooking(this.eventId, this.ticketQuantity);

  @override
  List<Object> get props => [eventId, ticketQuantity];
}

class ParenteventbookingPaymentSuccessful extends ParenteventbookingEvent {}
