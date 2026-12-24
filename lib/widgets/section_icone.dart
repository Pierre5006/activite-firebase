import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  final IconData icone;
  final String label;
  final VoidCallback? onTap;

  const SectionIcone({
    super.key,
    required this.icone,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}