part of 'teacherbottomnavigation_bloc.dart';

abstract class TeacherbottomnavigationEvent extends Equatable {
  const TeacherbottomnavigationEvent();

  @override
  List<Object> get props => [];
}

// class TeacherbottomnavigationTriggerShortcut extends TeacherbottomnavigationEvent{}

class TeacherbottomnavigationTriggerShortcut extends TeacherbottomnavigationEvent {
  final String postType;

  TeacherbottomnavigationTriggerShortcut(this.postType);

  @override
  List<Object> get props => [postType];
}

class TeacherbottomnavigationUpdateNotificationCount extends TeacherbottomnavigationEvent {
  final int messengerCount;
  TeacherbottomnavigationUpdateNotificationCount(this.messengerCount);

  @override
  List<Object> get props => [messengerCount];
}
