import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

final class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onCreate(BlocBase<void> bloc) {
    log('onCreate: $bloc', name: 'AppBlocObserver');
    super.onCreate(bloc);
  }

  @override
  void onClose(BlocBase<void> bloc) {
    log('onClose: $bloc', name: 'AppBlocObserver');
    super.onClose(bloc);
  }

  @override
  void onChange(BlocBase<void> bloc, Change<void> change) {
    log('onChange: BLoc=$bloc, Changes=$change', name: 'AppBlocObserver');
    super.onChange(bloc, change);
  }

  @override
  void onEvent(Bloc<void, void> bloc, Object? event) {
    log('onEvent: BLoc=$bloc, Event=$event', name: 'AppBlocObserver');
    super.onEvent(bloc, event);
  }

  @override
  void onError(BlocBase<void> bloc, Object error, StackTrace stackTrace) {
    log('onEvent: BLoc=$bloc, Error=$error, StackTrace=$stackTrace', name: 'AppBlocObserver');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onTransition(Bloc<void, void> bloc, Transition<void, void> transition) {
    log('onEvent: BLoc=$bloc, Transition=$transition', name: 'AppBlocObserver');
    super.onTransition(bloc, transition);
  }
}
