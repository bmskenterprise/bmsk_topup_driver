import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:flutter/material.dart';
import 'package:bmsk_driver/server.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await startServer(); // Start the local HTTP server
  ignoreBatteryOptimization(); // Ignore battery optimization
  runApp(MyApp());
}

void ignoreBatteryOptimization() {
  if (Platform.isAndroid) {
    AndroidIntent intent = AndroidIntent(
      action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
      flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
    );
    intent.launch();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SMS Gateway',
      home: Scaffold(
        appBar: AppBar(title: Text("Flutter USSD+SMS Gateway")),
        body: Center(
          child: Text(
            "✅ HTTP Server is running on port 8080",
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
