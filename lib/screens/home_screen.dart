import 'package:admob/screens/banner_ads/fixed_banner_ads_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Admob Ads',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Text("Banner Ads"),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => FixedBannerAdsScreen(),
                    ),
                  );
                },
                child: Text("Fixed Banner Ads"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
