import 'package:flutter/material.dart';

class AddPlaceCityWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const AddPlaceCityWidget({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: BorderSide(color: Colors.white.withOpacity(0.3)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      ),
      icon: const Icon(Icons.add_circle_outline),
      label: const Text('Add new'),
    );
  }
}
