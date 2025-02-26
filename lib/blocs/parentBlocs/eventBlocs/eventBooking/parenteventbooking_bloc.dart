import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parenteventbooking_event.dart';
part 'parenteventbooking_state.dart';

class ParenteventbookingBloc
    extends Bloc<ParenteventbookingEvent, ParenteventbookingState> {
  final ParentRepository _parentRepository;

  ParenteventbookingBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParenteventbookingInitial()) {
    on<ParenteventbookingEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ParenteventbookingInitEvent>(
        (event, emit) => _verfiyEventticketAvilability(emit));

    on<ParenteventbookingTicketNoUpdated>((event, emit) =>
        _calculateTotal(emit, event.noOftickets, event.pricePerTicket));

    on<ParenteventbookingProcessPayment>((event, emit) => _processPayment(
        emit, event.totalPrice, event.eventId, event.ticketQuantity, event.nameEvent));

    on<ParenteventbookingProcessFreeBooking>(((event, emit) =>
        _bookFreeEvent(emit, event.eventId, event.ticketQuantity)));

    on<ParenteventbookingPaymentSuccessful>(
        (event, emit) => emit(ParenteventbookingPaymentCompleted()));
  }

  Future<void> _verfiyEventticketAvilability(
    Emitter<ParenteventbookingState> emit,
  ) async {
    // // print('_verfiyEventticketAvilability function is called');
  }

  Future<void> _calculateTotal(Emitter<ParenteventbookingState> emit,
      totalTickets, pricePerTicket) async {
    // print('ticket number updated, calculating the final price now');
    // print('no of tickets : ');
    // print(totalTickets);

    // print('ticket price');
    // print(pricePerTicket);

    double totalPrice = pricePerTicket * totalTickets;

    emit(ParenteventbookingTicketSelectionUpdated(totalTickets, totalPrice));
  }

  Future<void> _processPayment(Emitter<ParenteventbookingState> emit,
      totalPrice, eventId, quantity, noRef) async {
    emit(ParenteventbookingPaymentIntentLoading());
    var response = await _parentRepository.getPaymentIntent(
        totalPrice, 'event', eventId, quantity, noRef);

    // double amount,String productType, int productId, int quantity

    if (response['status'] == "failed") {
      // emit(ParenteventlistingLoadingError(response['message']));
      emit(ParenteventbookingStripeIntentError(response['message']));
    } else {
      if (response['data']['intent'] != null) {
        // // print('intent response is here');
        // // print(response['data']['intent']['client_secret']);
        emit(
            ParenteventbookingStripeIntentReceived(response['data']['intent']));
        // // print("======================================");
        // // print("object");
        // // print("======================================");
      } else {
        emit(
            ParenteventbookingStripeIntentError('Error getting Stripe Intent'));
      }
    }
  }

  Future<void> _bookFreeEvent(
      Emitter<ParenteventbookingState> emit, eventId, quantity) async {
    // // print('reached bloc _bookFreeEvent...');
    emit(ParenteventbookingPaymentIntentLoading());

    var response = await _parentRepository.bookFreeEvent(eventId, quantity);
    // var response = await _parentRepository.
    if (response['status'] == "failed") {
      emit(ParenteventbookingError(response['message']));
    } else {  
      emit(ParenteventbookingPaymentCompleted());
    }
  }
}
