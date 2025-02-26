part of 'parentactivityfeed_bloc.dart';

abstract class ParentactivityfeedState extends Equatable {
  const ParentactivityfeedState();
  
  @override
  List<Object> get props => [];
}

class ParentactivityfeedInitial extends ParentactivityfeedState {}

class ParentactivityfeedLoading extends ParentactivityfeedState {}

class ParentactivityfeedLoadingFailed extends ParentactivityfeedState {
  final String errorMsg;

  ParentactivityfeedLoadingFailed(this.errorMsg);

   @override
  List<Object> get props => [errorMsg];

}

class ParentactivityfeedLoaded extends ParentactivityfeedState{
  final List<dynamic> feedList;

  ParentactivityfeedLoaded(this.feedList);

  @override
  List<Object> get props => [feedList];
} 
