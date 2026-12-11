import 'package:flutter/services.dart';

const _androidMethodChannel = MethodChannel('mChannel');
const kOptionAndroidScreenOrientation = 'android-screen-orientation';
const kScreenOrientationAuto = 'auto';
const kScreenOrientationLandscape = 'landscape';
const kScreenOrientationPortrait = 'portrait';

String screenOrientationOptionKey(String peerId) =>
    '$kOptionAndroidScreenOrientation-$peerId';

String normalizeScreenOrientationMode(String value) {
  switch (value) {
    case kScreenOrientationLandscape:
    case kScreenOrientationPortrait:
      return value;
    default:
      return kScreenOrientationAuto;
  }
}

List<DeviceOrientation>? deviceOrientationsForMode(String mode) {
  switch (normalizeScreenOrientationMode(mode)) {
    case kScreenOrientationLandscape:
      return [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ];
    case kScreenOrientationPortrait:
      return [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown];
    default:
      return null;
  }
}

Future<void> applyAndroidScreenOrientation(String mode) async {
  final orientations = deviceOrientationsForMode(mode);
  if (orientations == null) {
    await _androidMethodChannel.invokeMethod(
        'set_session_screen_orientation', 'auto');
  } else {
    await SystemChrome.setPreferredOrientations(orientations);
  }
}

Future<void> restoreAndroidScreenOrientation() async {
  await _androidMethodChannel.invokeMethod(
      'set_session_screen_orientation', 'restore');
}
