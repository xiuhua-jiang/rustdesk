import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hbb/mobile/screen_orientation.dart';

void main() {
  test('automatic mode permits every device orientation', () {
    expect(deviceOrientationsForMode(kScreenOrientationAuto),
        DeviceOrientation.values);
    expect(normalizeScreenOrientationMode(''), kScreenOrientationAuto);
    expect(deviceOrientationsForMode(''), DeviceOrientation.values);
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
}
