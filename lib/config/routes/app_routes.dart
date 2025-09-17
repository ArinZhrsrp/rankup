part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const rSPLASH = _Paths.rSPLASH;
  static const rMAINBOARD = _Paths.rMAINBOARD;
}

abstract class _Paths {
  _Paths._();
  static const rSPLASH = '/';
  static const rMAINBOARD = '/MAINBOARD';
}
