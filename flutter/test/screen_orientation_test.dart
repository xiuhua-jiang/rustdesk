import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hbb/mobile/screen_orientation.dart';

void main() {
  test('automatic mode uses native sensor orientation', () {
    expect(deviceOrientationsForMode(kScreenOrientationAuto), isNull);
    expect(normalizeScreenOrientationMode(''), kScreenOrientationAuto);
  });

  test('locked modes permit both orientations in the selected axis', () {
    expect(deviceOrientationsForMode(kScreenOrientationLandscape), [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    expect(deviceOrientationsForMode(kScreenOrientationPortrait), [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  });

  test('screen orientation preference keys are peer-specific', () {
    expect(screenOrientationOptionKey('peer-a'),
        '$kOptionAndroidScreenOrientation-peer-a');
    expect(screenOrientationOptionKey('peer-a'),
        isNot(screenOrientationOptionKey('peer-b')));
  });
}
