part of 'teacheractivityfeed_bloc.dart';

abstract class TeacheractivityfeedEvent extends Equatable {
  const TeacheractivityfeedEvent();

  @override
  List<Object> get props => [];
}

class TeacheractivityfeedEventInit extends TeacheractivityfeedEvent {}

class CreateFeedImageReadyevent extends TeacheractivityfeedEvent {
  final List<String> images;
  final List<String> imagePaths;

  CreateFeedImageReadyevent(this.images, this.imagePaths);

  @override
  List<Object> get props => [images, imagePaths];
}

class TeacheractivityfeedDeleteFeed extends TeacheractivityfeedEvent {
  final int feedId;

  TeacheractivityfeedDeleteFeed(this.feedId);

  @override
  List<Object> get props => [feedId];
}

class SearchFeed extends TeacheractivityfeedEvent{
  final String searchKeywords;
  // final int classId;

  SearchFeed(this.searchKeywords);

  @override
  List<Object> get props => [searchKeywords];
}


