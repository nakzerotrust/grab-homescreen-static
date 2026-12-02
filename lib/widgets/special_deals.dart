import 'package:flutter/material.dart';

class SpecialDeals extends StatelessWidget {
  const SpecialDeals({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Text(
            'Get Special Deals',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 12),
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey,
            child: Icon(Icons.chevron_right, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
