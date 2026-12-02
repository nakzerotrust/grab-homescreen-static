import 'package:flutter/material.dart';
import '../models/service.dart';

class ServiceItem extends StatelessWidget {
  final Service service;

  const ServiceItem({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Image.asset(
              service.assetPath,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  service.fallbackIcon ?? Icons.image_not_supported_outlined,
                  size: 40,
                  color: const Color(0xFF00A65A),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 7),
        Text(
          service.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13.5, color: Colors.black87),
        ),
      ],
    );
  }
}
