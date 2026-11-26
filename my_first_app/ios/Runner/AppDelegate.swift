import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  // Must be exactly the same name as the MethodChannel in Dart.
  private let channelName = "com.example.my_first_app/device_info"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // HOST side: get the engine's messenger and create the channel.
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "DeviceInfoChannel") else {
      return
    }
    let channel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: registrar.messenger()
    )

    // Listen for method calls coming from Flutter.
    channel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
      switch call.method {
      case "getDeviceInfo":
        let device = UIDevice.current
        // Send a Dictionary back to Dart (it arrives as a Map).
        let info: [String: Any] = [
          "platform": "iOS",
          "model": device.model,
          "manufacturer": "Apple",
          "osVersion": device.systemVersion,
          "deviceName": device.name,
        ]
        result(info)

      case "getBatteryLevel":
        let device = UIDevice.current
        device.isBatteryMonitoringEnabled = true
        if device.batteryState == .unknown {
          // The simulator usually has no battery information.
          result(FlutterError(code: "UNAVAILABLE",
                              message: "Battery level not available.",
                              details: nil))
        } else {
          result(Int(device.batteryLevel * 100))
        }

      default:
        // Flutter asked for a method we don't have.
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
