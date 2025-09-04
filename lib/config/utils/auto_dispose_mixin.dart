import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin AutoDisposeMixin on GetxController {
  // ignore: prefer_final_fields
  List<VoidCallback> _disposeCallbackPool = [];

  /// Wrap instance that require manual dispose inside this function.<br>
  /// It will store all [dispose] method inside private [List] and run when [GetxController.onClose]
  /// called, therefore no more tedious manual [dispose] on every instance.<br>
  /// Instead of
  /// ```dart
  /// class ControllerA extends GetxController {
  ///   final field1 = TextEditingController();
  ///
  ///   void onClose() {
  ///     field1.dispose();
  ///     super.onClose();
  ///   }
  /// ...
  /// ```
  /// declare your GetxController `with` this [AutoDisposeMixin]
  /// ``` dart
  /// class ControllerA extends GetxController with AutoDisposeMixin {
  ///   late final field1 = autoDispose(TextEditingController());
  /// ```
  /// dispose method handled for you
  T autoDispose<T>(T instance) {
    final disposeCallback = switch (instance) {
      TextEditingController(dispose: final dispose) => dispose,
      AnimationController(dispose: final dispose) => dispose,
      PageController(dispose: final dispose) => dispose,
      ScrollController(dispose: final dispose) => dispose,
      TabController(dispose: final dispose) => dispose,
      FocusNode(dispose: final dispose) => dispose,
      Worker(dispose: final dispose) => dispose,
      _ => null
    };
    if (disposeCallback != null) _disposeCallbackPool.add(disposeCallback);
    return instance;
  }

  void _disposeControllers() {
    for (final disposeCallback in _disposeCallbackPool) {
      disposeCallback();
    }
    _disposeCallbackPool.clear();
  }

  @override
  void onClose() {
    _disposeControllers();
    super.onClose();
  }
}
