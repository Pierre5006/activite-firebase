import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  final String imagePath;
  final String titre;

  const SectionService({
    super.key,
    required this.imagePath,
    required this.titre,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 100,
                color: Colors.grey[200],
                child: const Icon(Icons.image_not_supported, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(titre, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}