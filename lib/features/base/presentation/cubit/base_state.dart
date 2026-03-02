part of 'base_cubit.dart';

final class BaseState extends Equatable {
  const BaseState({
    this.tab = BottomBarItem.home,
  });

  final BottomBarItem tab;

  BaseState copyWith({
    BottomBarItem? tab,
  }) {
    return BaseState(
      tab: tab ?? this.tab,
    );
  }

  @override
  List<Object?> get props => [tab];
}
