# admob

A new Flutter project.

## Getting Started
Admob

1. first add dependency
   google_mobile_ads: ^6.0.0
   app_tracking_transparency: ^2.0.6+1

2. Create App android / IOS in Admob websit:
3. Go to android Manifest.xml add this

   android:

   	<!-- Add internet permission - essential for ad loading -->
   	<uses-permission android:name="android.permission.INTERNET" />
   	<!-- Add network state permission - helps with ad loading optimization -->
   	<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

   	- add below activity and copy APP ID in admob website to replace on android:value

   	<meta-data
        	android:name="com.google.android.gms.ads.APPLICATION_ID"
        	android:value="ca-app-pub-xxxxxxxxxxxxxxxx~yyyyyyyyyy"/>

   IOS
   - ios/Runner/Info.plist

   	<key>GADApplicationIdentifier</key>
   	<string>ca-app-pub-xxxxxxxxxxxxxxxx~yyyyyyyyyy</string>
   	<key>NSUserTrackingUsageDescription</key>
   	<string>This identifier will be used to deliver personalized ads to you and helps keep this app free.</string>

   ios/Podfile

   	platform :ios, '10.0'

4. main.dart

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
// get mobile device in pravicy -> ads copy id for test device
'4a5b686e-bb61-4c73-b1df-83e292be6986',
// Replace with your actual test device ID
'6015ec7d-5a1a-4f10-868b-94c7c33dd080',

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

5. home_screen.dart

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

6. lib/utils/ad_helper.dart

import 'dart:io';
import 'package:flutter/foundation.dart';

class AdHelper {
// get banner id test on website:
//https://developers.google.com/admob/android/test-ads#demo_ad_units
//https://developers.google.com/admob/ios/test-ads
static bool useTestAds = kDebugMode;
static const String androidBannerTestId =
'ca-app-pub-3940256099942544/6300978111';
static const String iosBannerTestId =
'ca-app-pub-3940256099942544/2934735716';

// ! Production IDs
//admob websit go to setting -> Test Devices -> add Test Device -> copy advertising ID from mobile device in ads: past advertising ID -> save & close
static const String androidBannerProdId =
'ca-app-pub-9554266242248262/6679429078';
static const String iosBannerProdId =
'ca-app-pub-9554266242248262/1064140318';

static String getBannerUnitId() {
if (Platform.isAndroid) {
return useTestAds ? androidBannerTestId : androidBannerProdId;
} else if (Platform.isIOS) {
return useTestAds ? iosBannerTestId : iosBannerProdId;
} else {
throw UnsupportedError('Unsupported platform');
}
}
}

7. lib/services/ad_services/fixed_banner_ad_widget.dart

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


8. lib/screens/banner_ads/fixed_banner_ads_screen.dart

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





	