import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentinvoicepayment_event.dart';
part 'parentinvoicepayment_state.dart';

class ParentinvoicepaymentBloc
    extends Bloc<ParentinvoicepaymentEvent, ParentinvoicepaymentState> {
  final ParentRepository _parentRepository;
  ParentinvoicepaymentBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentinvoicepaymentInitial()) {
    on<ParentinvoicepaymentEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ParentinvoicepaymentProcessPayment>((event, emit) =>
        _processPayment(emit, event.totalPrice, event.invoiceId, event.noRef));

    // on<ParentinvoicepaymentSuccessful>(
    //     (event, emit) => emit(ParentinvoicepaymentStripePaymentCompleted()));
    on<ParentinvoicepaymentSuccessful>((event, emit) =>
        _confirmPayment(emit, event.paymentIntentId, event.paymentMethod));
  }

  Future<void> _confirmPayment(Emitter<ParentinvoicepaymentState> emit,
      paymentIntentId, paymentMethod) async {
    emit(ParentinvoicepaymentStripePaymentCompleted());
    var response =
        await _parentRepository.confirmPayment(paymentIntentId, paymentMethod);

    print("========");
    print(response);
    if (response['status'] == "failed") {
      emit(ParentinvoicepaymentStripeIntentError(response['message']));
    } else {
      emit(ParentinvoicepaymentStripePaymentCompleted());
    }
  }

  Future<void> _processPayment(Emitter<ParentinvoicepaymentState> emit,
      totalPrice, invoiceId, noRef) async {
    emit(ParentinvoicepaymentIntentLoading());

    var response = await _parentRepository.getPaymentIntent(
        totalPrice, 'invoice', invoiceId, 1, noRef);

    // print("invoice bloc : " + response.toString());

    // double amount,String productType, int productId, int quantity

    if (response['status'] == "failed") {
      // emit(ParenteventlistingLoadingError(response['message']));
      // emit(ParenteventbookingStripeIntentError(response['message']));
      emit(ParentinvoicepaymentStripeIntentError(response['message']));
    } else {
      if (response['data']['intent'] != null) {
        // print('intent response is here');
        // print(response['data']['intent']['client_secret']);
        emit(ParentinvoicepaymentStripeIntentReceived(
            response['data']['intent']));
      } else {
        emit(ParentinvoicepaymentStripeIntentError(
            'Error getting Stripe Intent'));
      }

      // List<dynamic> eventList = [];
      // if(response['data']['event_list'] != null){
      //   eventList = response['data']['event_list'].toList();
      // }

      // emit(ParenteventlistingLoaded(eventList));
    }
  }
}
