import 'dart:async';

import 'package:pmusic/shared/widgets/main_button/enums/main_button_action_state.dart';

final class MainButtonController {
  MainButtonController() {
    _emit(MainButtonActionState.pure);
  }

  final _controller = StreamController<MainButtonActionState>.broadcast();

  MainButtonActionState _current = MainButtonActionState.pure;

  MainButtonActionState get current => _current;

  void setLoading() => _emit(MainButtonActionState.loading);

  void setDisabled() => _emit(MainButtonActionState.disabled);

  void setDefault() => _emit(MainButtonActionState.pure);

  Stream<MainButtonActionState> get state async* {
    yield _current;

    yield* _controller.stream;
  }

  void _emit(MainButtonActionState state) {
    _current = state;

    _controller.add(state);
  }

  void dispose() => _controller.close();
}
