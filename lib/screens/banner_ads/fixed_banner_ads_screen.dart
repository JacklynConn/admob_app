import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../services/ad_services/fixed_banner_ad_widget.dart';

class FixedBannerAdsScreen extends StatelessWidget {
  const FixedBannerAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Fixed Banner Ads',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Large Banner Ad (320x100)'),
                  FixedBannerAdWidget(
                    adSize: AdSize.banner,
                    loadingWidget: SizedBox(
                      height: 100,
                      child: Center(child: LinearProgressIndicator()),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Medium Rectangle Ad (300x250)'),
                  FixedBannerAdWidget(
                    adSize: AdSize.mediumRectangle,
                    loadingWidget: SizedBox(
                        height: 250,
                      child: Center(child: LinearProgressIndicator()),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Full Banner Ad (468x60)'),
                  FixedBannerAdWidget(
                    adSize: AdSize.fullBanner,
                    loadingWidget: SizedBox(
                      height: 80,
                      child: Center(child: LinearProgressIndicator()),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Leaderboard Ad (728x90)'),
                  FixedBannerAdWidget(
                    adSize: AdSize.leaderboard,
                    loadingWidget: SizedBox(
                      height: 90,
                      child: Center(child: LinearProgressIndicator()),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: FixedBannerAdWidget(
          loadingWidget: SizedBox(
            height: 50,
            child: Center(child: LinearProgressIndicator()),
          ),
          adSize: AdSize.banner,
        ),
      ),
    );
  }
}
