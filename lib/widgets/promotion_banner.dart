import 'package:flutter/material.dart';

/// One promotion card (banner + caption). Used inside [PromotionCarousel].
class PromotionBanner extends StatelessWidget {
  final String label;
  final String amount;
  final String subtitle;
  final String description;
  final String caption;
  final String advertiser;
  final List<Color> gradient;
  final Color accent;
  final IconData icon;

  const PromotionBanner({
    super.key,
    this.label = 'GRAB FOOD & RIDES',
    this.amount = 'KHR 8,000',
    this.subtitle = 'SPECIAL DISCOUNT',
    this.description = 'Enjoy your favorite food and rides!',
    this.caption = 'Enjoy KHR 8,000 OFF on Grab Food & Rides',
    this.advertiser = 'Ad · Oriental Bank Plc',
    this.gradient = const [Color(0xFFE3F5E9), Color(0xFFFFE8EC)],
    this.accent = const Color(0xFF9D183B),
    this.icon = Icons.delivery_dining,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 205,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(colors: gradient),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 17,
                left: 17,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF00845B),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      amount,
                      style: TextStyle(
                        color: accent,
                        fontSize: 33,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 13,
                bottom: 10,
                child: Icon(icon, size: 62, color: const Color(0xFF00845B)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 13),
        Text(
          caption,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 5),
        Text(
          advertiser,
          style: const TextStyle(fontSize: 15),
        ),
      ],
    );
  }
}

/// Horizontally swipeable promotions: the next card peeks in from the right
/// and the list snaps card by card.
class PromotionCarousel extends StatelessWidget {
  const PromotionCarousel({super.key});

  static const List<PromotionBanner> _banners = [
    PromotionBanner(),
    PromotionBanner(
      label: 'GRAB MART',
      amount: '20% OFF',
      subtitle: 'GROCERY DEALS',
      description: 'Fresh groceries delivered to your door.',
      caption: 'Get 20% OFF your first Grab Mart order',
      advertiser: 'Ad · Grab Mart',
      gradient: [Color(0xFFE8F4FF), Color(0xFFE3F5E9)],
      accent: Color(0xFF0B6B8A),
      icon: Icons.shopping_basket,
    ),
    PromotionBanner(
      label: 'GRAB TRANSPORT',
      amount: 'KHR 5,000',
      subtitle: 'RIDE VOUCHER',
      description: 'Save on every ride across the city.',
      caption: 'KHR 5,000 OFF your next 3 rides',
      advertiser: 'Ad · Grab Transport',
      gradient: [Color(0xFFFFF4DC), Color(0xFFFFE8EC)],
      accent: Color(0xFFB45309),
      icon: Icons.electric_rickshaw,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: PageView.builder(
        padEnds: false,
        controller: PageController(viewportFraction: 0.88),
        physics: const BouncingScrollPhysics(),
        itemCount: _banners.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 20),
            child: _banners[index],
          );
        },
      ),
    );
  }
}
