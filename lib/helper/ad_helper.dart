import 'package:codekameleon/extension/context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../constant/app_ads.dart';

class AdHelper {
  const AdHelper._();

  static const int maxFailedLoadAttempts = 3;

  /// Add your device ad ids here to register as testing devices for admob
  static const String _redmi12 = '78ab9fed-d842-45cf-b9f9-7b3f6572944b';
  static const String _oppoA38 = '3138a461-7b0f-478c-a2b4-379be53e7471';
  static const String _android10Emulator =
      "994f1f90-a2d6-47bd-942f-8060e48fd557";

  static const List<String> testDeviceIds = [
    _redmi12,
    _oppoA38,
    _android10Emulator,
  ];

  /// Initialize Google Mobile Ads SDK
  static Future<void> initGoogleMobileAds() async {
    await MobileAds.instance.initialize();
    if (kDebugMode) {
      MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(testDeviceIds: testDeviceIds),
      );
    }
  }

  /// Get [NativeTemplateStyle] configuration
  static NativeTemplateStyle nativeTemplateStyle(BuildContext context) {
    final scheme = context.colorScheme;

    final style = NativeTemplateStyle(
      templateType: TemplateType.medium,
      mainBackgroundColor: scheme.surfaceContainerLowest,
      primaryTextStyle: NativeTemplateTextStyle(
        size: 16,
        textColor: scheme.onSurface,
        backgroundColor: scheme.surfaceContainerLowest,
      ),
      secondaryTextStyle: NativeTemplateTextStyle(
        size: 14,
        textColor: scheme.onSurface,
        backgroundColor: scheme.surfaceContainerLowest,
      ),
      tertiaryTextStyle: NativeTemplateTextStyle(
        size: 12,
        style: NativeTemplateFontStyle.bold,
        textColor: scheme.onSurface,
        backgroundColor: scheme.surfaceContainerLowest,
      ),
    );

    return style;
  }

  static NativeAd getNativeAd(BuildContext context, NativeAdListener listener) {
    final style = AdHelper.nativeTemplateStyle(context);

    return NativeAd(
      adUnitId: AppAds.nativeAdUnitId,
      request: const AdRequest(),
      nativeTemplateStyle: style,
      listener: listener,
    );
  }
}
