import 'package:flutter/material.dart';
import '../../core/ads/banner_ad_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Template")),
      body: const Center(
        child: Text("Your App Starts Here"),
      ),
      bottomNavigationBar: const BannerAdWidget(),
    );
  }
}