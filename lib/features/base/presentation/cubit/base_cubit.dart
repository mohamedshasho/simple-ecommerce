import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../enum/bottom_bar_item.dart';

part 'base_state.dart';

class BaseCubit extends Cubit<BaseState> {
  BaseCubit() : super(const BaseState());

  void onTabChanged(BottomBarItem tab) {
    emit(state.copyWith(tab: tab));
  }
}
