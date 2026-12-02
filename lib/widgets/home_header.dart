import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(context).padding.top + 18,
        16,
        22,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF00845B), Color(0xFF004C43)],
        ),
      ),
      child: Row(
        children: [
          _roundButton(
            const Icon(Icons.qr_code_scanner, color: Colors.white, size: 29),
            const Color(0xFF287C6A),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 58,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(21),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey, size: 29),
                  SizedBox(width: 10),
                  Text(
                    'Search places',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          _roundButton(
            const Text(
              'G',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Color(0xFFFFB52E),
          ),
          const SizedBox(width: 10),
          _roundButton(
            const Icon(Icons.person, color: Colors.white, size: 31),
            const Color(0xFF20AFA3),
          ),
        ],
      ),
    );
  }

  Widget _roundButton(Widget child, Color color) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: color,
      child: child,
    );
  }
}
