import 'package:flutter/material.dart';

import '../services/device_info_service.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  Map<String, dynamic> deviceInfo = {};
  String batteryLevel = 'Unknown';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadDeviceInfo();
  }

  // Calls the native code through the MethodChannel.
  Future<void> loadDeviceInfo() async {
    setState(() {
      isLoading = true;
    });

    final info = await DeviceInfoService.getDeviceInfo();
    final battery = await DeviceInfoService.getBatteryLevel();

    if (!mounted) return;
    setState(() {
      deviceInfo = info;
      batteryLevel = battery;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Food House serves fresh burgers, pizza, drinks and desserts.",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const Text(
            "Device Information",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else ...[
            for (final entry in deviceInfo.entries)
              ListTile(
                dense: true,
                title: Text(entry.key),
                trailing: Text('${entry.value}'),
              ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.battery_std),
              title: const Text("battery"),
              trailing: Text(batteryLevel),
            ),
          ],
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: isLoading ? null : loadDeviceInfo,
            icon: const Icon(Icons.refresh),
            label: const Text("Refresh"),
          ),
        ],
      ),
    );
  }
}
