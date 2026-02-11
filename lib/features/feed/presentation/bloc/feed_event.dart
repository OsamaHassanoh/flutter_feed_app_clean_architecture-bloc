import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object> get props => [];
}

class LoadFeedsEvent extends FeedEvent {
  const LoadFeedsEvent();
}

class RefreshFeedsEvent extends FeedEvent {
  const RefreshFeedsEvent();
}

class SelectSectionEvent extends FeedEvent {
  final int sectionIndex;

  const SelectSectionEvent(this.sectionIndex);

  @override
  List<Object> get props => [sectionIndex];
}