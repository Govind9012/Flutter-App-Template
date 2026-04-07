import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'features/home/home_screen.dart';

import 'core/ads/interstitial_ad_service.dart';
import 'core/ads/rewarded_ad_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();

   WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();

  InterstitialAdService.loadAd();
  RewardedAdService.loadAd();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}