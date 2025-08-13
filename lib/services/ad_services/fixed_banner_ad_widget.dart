import 'package:admob/utils/ad_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class FixedBannerAdWidget extends StatefulWidget {
  final AdSize adSize;
  final Widget? loadingWidget;

  const FixedBannerAdWidget({
    super.key,
    required this.adSize,
    this.loadingWidget,
  });

  @override
  State<FixedBannerAdWidget> createState() => _FixedBannerAdWidgetState();
}

class _FixedBannerAdWidgetState extends State<FixedBannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _createAndLoadAd();
  }

  void _createAndLoadAd() {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.getBannerUnitId(),
      size: widget.adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          print('Banner Ad failed to load: $error');
          ad.dispose();
        },
      ),
    );
    _bannerAd?.load();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isAdLoaded && _bannerAd != null) {
      return SizedBox(
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      );
    }
    return widget.loadingWidget ??
        SizedBox(
          height: widget.adSize.height.toDouble(),
          child: Center(child: LinearProgressIndicator()),
        );
  }
}
