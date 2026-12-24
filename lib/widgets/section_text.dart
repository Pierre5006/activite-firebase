import 'package:flutter/material.dart';

class SectionText extends StatelessWidget {
  final String texte;
  const SectionText({super.key, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Text(
        texte,
        style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
      ),
    );
  }
}