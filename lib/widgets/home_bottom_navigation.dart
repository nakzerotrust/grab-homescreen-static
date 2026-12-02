import 'package:flutter/material.dart';

class HomeBottomNavigation extends StatelessWidget {
  const HomeBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.home, label: 'Home', selected: true),
              _NavItem(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Payment',
              ),
              _NavItem(icon: Icons.receipt_long, label: 'Activity'),
              _NavItem(
                icon: Icons.chat_bubble_outline,
                label: 'Messages',
                notification: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final bool notification;

  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.notification = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF00A65A) : Colors.grey;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, size: 29, color: color),
            if (notification)
              const Positioned(
                right: -7,
                top: -6,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text(
                    '2',
                    style: TextStyle(color: Colors.white, fontSize: 9),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: color, fontSize: 12.5),
        ),
      ],
    );
  }
}
