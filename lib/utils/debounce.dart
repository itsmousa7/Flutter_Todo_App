import 'dart:async';

import 'package:flutter/animation.dart';

class Debounce {
  final int milliseconds;
  Timer? _timer;

  Debounce({this.milliseconds = 500});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(
      Duration(milliseconds: milliseconds),
      action,
    );
  }

  void dispose() {
    if (_timer != null) {
      _timer?.cancel();
    }
  }
}
