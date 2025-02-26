part of 'teacherbottomnavigation_bloc.dart';

abstract class TeacherbottomnavigationState extends Equatable {
  const TeacherbottomnavigationState();

  @override
  List<Object> get props => [];
}

class TeacherbottomnavigationInitial extends TeacherbottomnavigationState {}

class TeacherbottomnavigationShortcutRefresh extends TeacherbottomnavigationState {}

class TeacherbottomnavigationCreateFeedTriggered extends TeacherbottomnavigationState {}

class TeacherbottomnavigationCreateAlbumTriggered extends TeacherbottomnavigationState {}

class TeacherbottomnavigationCreateNoticeTriggered extends TeacherbottomnavigationState {}

class TeacherbottomnavigationUpdateNotificationsCount extends TeacherbottomnavigationState {
  final int messengerCount;
  TeacherbottomnavigationUpdateNotificationsCount(this.messengerCount);

  @override
  List<Object> get props => [messengerCount];
}

class TeacherbottomnavigationRefreshState extends TeacherbottomnavigationState {}
