import 'package:flutter/material.dart';

class FoodAds extends StatelessWidget {
  const FoodAds({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 175,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        children: const [
          _FoodCard(emoji: '🍜', title: 'Delicious Noodles'),
          _FoodCard(emoji: '🍔', title: 'Special Burger'),
          _FoodCard(emoji: '🍕', title: 'Pizza Deals'),
        ],
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final String emoji;
  final String title;

  const _FoodCard({required this.emoji, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 58)),
          const SizedBox(height: 9),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
