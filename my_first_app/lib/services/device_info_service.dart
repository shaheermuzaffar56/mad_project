import 'package:flutter/services.dart';

// CLIENT side of the platform channel.
// Flutter sends messages on this channel; Android (MainActivity.kt) and
// iOS (AppDelegate.swift) listen on a channel with the SAME name.
class DeviceInfoService {
  static const MethodChannel _channel =
      MethodChannel('com.example.my_first_app/device_info');

  // Asks the native side for device details.
  static Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      final Map<Object?, Object?>? result =
          await _channel.invokeMethod<Map<Object?, Object?>>('getDeviceInfo');
      if (result == null) return {};
      return result.map((key, value) => MapEntry(key.toString(), value));
    } on PlatformException catch (e) {
      // Native side called result.error(...)
      return {'error': e.message ?? 'Unknown error'};
    } on MissingPluginException {
      // No native handler (e.g. running on web or desktop).
      return {'error': 'Not supported on this platform'};
    }
  }

  // Asks the native side for the battery percentage.
  static Future<String> getBatteryLevel() async {
    try {
      final int? level = await _channel.invokeMethod<int>('getBatteryLevel');
      return '$level%';
    } on PlatformException catch (e) {
      return 'Unavailable (${e.message})';
    } on MissingPluginException {
      return 'Not supported on this platform';
    }
  }
}
