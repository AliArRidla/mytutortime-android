part of 'parenteventbooking_bloc.dart';

abstract class ParenteventbookingState extends Equatable {
  const ParenteventbookingState();

  @override
  List<Object> get props => [];
}

class ParenteventbookingInitial extends ParenteventbookingState {}

class ParenteventbookingTicketSelectionUpdated extends ParenteventbookingState {
  final int selectedTickets;
  final double totalPrice;

  ParenteventbookingTicketSelectionUpdated(this.selectedTickets, this.totalPrice);

  @override
  List<Object> get props => [selectedTickets, totalPrice];
}

class ParenteventbookingStripeIntentError extends ParenteventbookingState {
  final String errorMsg;

  ParenteventbookingStripeIntentError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class ParenteventbookingStripeIntentReceived extends ParenteventbookingState {
  final Map<String, dynamic> stripeClientSecret;

  ParenteventbookingStripeIntentReceived(this.stripeClientSecret);

  @override
  List<Object> get props => [stripeClientSecret];
}

class ParenteventbookingPaymentIntentLoading extends ParenteventbookingState {}

class ParenteventbookingPaymentCompleted extends ParenteventbookingState {}

//free booking error

class ParenteventbookingError extends ParenteventbookingState {
  final String errorMsg;

  ParenteventbookingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}
