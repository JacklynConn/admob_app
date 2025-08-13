import 'dart:io';
import 'package:flutter/foundation.dart';

class AdHelper {
  static bool useTestAds = kDebugMode;
  static const String androidBannerTestId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String iosBannerTestId =
      'ca-app-pub-3940256099942544/2934735716';

  // ! Production IDs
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
