import 'dart:async';

import 'package:codekameleon/extension/context_extension.dart';
import 'package:codekameleon/helper/ad_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class NativeAdWidget extends StatefulWidget {
  const NativeAdWidget({super.key});

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  Timer? _timer;
  NativeAd? _nativeAd;
  double aspectRatio = 1;

  Future<void> initTimer() async {
    final listener = NativeAdListener(
      onAdLoaded: (value) {
        setState(() => _nativeAd = value as NativeAd);
      },
      onAdFailedToLoad: (ad, err) {
        debugPrint('Failed to load a banner ad: ${err.message}');
        ad.dispose();
      },
    );

    NativeAd ad = AdHelper.getNativeAd(context, listener);

    await ad.load();

    _timer = Timer.periodic(const Duration(seconds: 30), (t) async {
      _nativeAd?.dispose();
      _nativeAd = null;
      setState(() {});
      await ad.load();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _nativeAd?.dispose();
    _timer?.cancel();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      initTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        width: double.maxFinite,
        color: context.colorScheme.surfaceContainerLowest,
        child: _nativeAd != null ? AdWidget(ad: _nativeAd!) : const SizedBox(),
      ),
    );
  }
}
