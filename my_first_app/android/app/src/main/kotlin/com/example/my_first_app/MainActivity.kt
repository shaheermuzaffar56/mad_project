package com.example.my_first_app

import android.content.Context
import android.os.BatteryManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    // Must be exactly the same name as the MethodChannel in Dart.
    private val channelName = "com.example.my_first_app/device_info"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // HOST side: listen for method calls coming from Flutter.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getDeviceInfo" -> {
                        // Send a Map back to Dart (it arrives as a Map<Object?, Object?>).
                        val info = mapOf(
                            "platform" to "Android",
                            "model" to Build.MODEL,
                            "manufacturer" to Build.MANUFACTURER,
                            "osVersion" to Build.VERSION.RELEASE,
                            "sdkInt" to Build.VERSION.SDK_INT
                        )
                        result.success(info)
                    }

                    "getBatteryLevel" -> {
                        val level = getBatteryLevel()
                        if (level != -1) {
                            result.success(level)
                        } else {
                            result.error("UNAVAILABLE", "Battery level not available.", null)
                        }
                    }

                    // Flutter asked for a method we don't have.
                    else -> result.notImplemented()
                }
            }
    }

    private fun getBatteryLevel(): Int {
        val batteryManager = getSystemService(Context.BATTERY_SERVICE) as BatteryManager
        return batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
    }
}
