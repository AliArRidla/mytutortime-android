part of 'parentinvoicepayment_bloc.dart';

abstract class ParentinvoicepaymentState extends Equatable {
  const ParentinvoicepaymentState();
  
  @override
  List<Object> get props => [];
}

class ParentinvoicepaymentInitial extends ParentinvoicepaymentState {}


class ParentinvoicepaymentIntentLoading extends ParentinvoicepaymentState{}

class ParentinvoicepaymentStripeIntentReceived extends ParentinvoicepaymentState{
  final Map<String,dynamic> stripeClientSecret;

  ParentinvoicepaymentStripeIntentReceived(this.stripeClientSecret);

  @override
  List<Object> get props => [stripeClientSecret];
}


class ParentinvoicepaymentStripeIntentError extends ParentinvoicepaymentState{
  final String errorMsg;

  ParentinvoicepaymentStripeIntentError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}


class ParentinvoicepaymentStripePaymentCompleted extends ParentinvoicepaymentState{}