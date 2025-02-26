part of 'parentactivityfeed_bloc.dart';

abstract class ParentactivityfeedEvent extends Equatable {
  const ParentactivityfeedEvent();

  @override
  List<Object> get props => [];
}

class InitialEvent extends ParentactivityfeedEvent{}