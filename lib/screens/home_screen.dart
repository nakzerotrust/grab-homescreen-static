import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import '../widgets/home_header.dart';
import '../widgets/service_grid.dart';
import '../widgets/aba_pay_card.dart';
import '../widgets/special_deals.dart';
import '../widgets/promotion_banner.dart';
import '../widgets/food_ads.dart';
import '../widgets/home_bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showBottomNav = true;

  bool _onScroll(UserScrollNotification notification) {
    // Only react to the vertical main scroll view (ignore horizontal lists).
    if (notification.metrics.axis != Axis.vertical) return false;

    if (notification.direction == ScrollDirection.reverse && _showBottomNav) {
      // Scrolling down -> hide
      setState(() => _showBottomNav = false);
    } else if (notification.direction == ScrollDirection.forward &&
        !_showBottomNav) {
      // Scrolling up -> show
      setState(() => _showBottomNav = true);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        // No SafeArea on top: the header gradient extends under the status bar
        // (HomeHeader adds the status bar padding itself).
        body: NotificationListener<UserScrollNotification>(
          onNotification: _onScroll,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                // Header + search bar now scroll together with the body.
                HomeHeader(),
                SizedBox(height: 22),
                ServiceGrid(),
                SizedBox(height: 26),
                AbaPayCard(),
                SizedBox(height: 58),
                SpecialDeals(),
                SizedBox(height: 22),
                PromotionCarousel(),
                SizedBox(height: 24),
                FoodAds(),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
        // Slides away (and gives its space back) when scrolling down.
        bottomNavigationBar: ClipRect(
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            heightFactor: _showBottomNav ? 1.0 : 0.0,
            child: const HomeBottomNavigation(),
          ),
        ),
      ),
    );
  }
}
