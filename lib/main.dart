import 'package:admob/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize the Mobile Ads SDK.
  MobileAds.instance.initialize();

  // Optionally, you can set the test device IDs for debugging purposes.
  MobileAds.instance.updateRequestConfiguration(
    RequestConfiguration(
      testDeviceIds: [
        '4a5b686e-bb61-4c73-b1df-83e292be6986',
        // Replace with your actual test device ID
        '6015ec7d-5a1a-4f10-868b-94c7c33dd080',
        // Replace with your actual test device ID
      ],
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
