import 'package:flutter/services.dart';

const kOptionAndroidScreenOrientation = 'android-screen-orientation';
const kScreenOrientationAuto = 'auto';
const kScreenOrientationLandscape = 'landscape';
const kScreenOrientationPortrait = 'portrait';

String normalizeScreenOrientationMode(String value) {
  switch (value) {
    case kScreenOrientationLandscape:
    case kScreenOrientationPortrait:
      return value;
    default:
      return kScreenOrientationAuto;
  }
}

List<DeviceOrientation> deviceOrientationsForMode(String mode) {
  switch (normalizeScreenOrientationMode(mode)) {
    case kScreenOrientationLandscape:
      return [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight];
    case kScreenOrientationPortrait:
      return [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown];
    default:
      return DeviceOrientation.values;
  }
}

Future<void> applyAndroidScreenOrientation(String mode) async {
  await SystemChrome.setPreferredOrientations(
      deviceOrientationsForMode(mode));
}
