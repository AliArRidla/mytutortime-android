part of 'parentinvoicepayment_bloc.dart';

abstract class ParentinvoicepaymentEvent extends Equatable {
  const ParentinvoicepaymentEvent();

  @override
  List<Object> get props => [];
}

class ParentinvoicepaymentProcessPayment extends ParentinvoicepaymentEvent {
  final double totalPrice;
  final int invoiceId;
  final String noRef;

  ParentinvoicepaymentProcessPayment(
      this.totalPrice, this.invoiceId, this.noRef);
}

class ParentinvoicepaymentSuccessful extends ParentinvoicepaymentEvent {
  final String paymentIntentId;
  final String paymentMethod;

  ParentinvoicepaymentSuccessful(this.paymentIntentId, this.paymentMethod);
}
