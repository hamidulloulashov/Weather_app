import 'package:flutter/material.dart';

class DetailHeaderWidget extends StatelessWidget {
  final VoidCallback onBackPressed;
  final VoidCallback onSearchPressed;

  const DetailHeaderWidget({
    super.key,
    required this.onBackPressed,
    required this.onSearchPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onBackPressed,
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          ),
          const Text(
            'Saved Locations',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          IconButton(
            onPressed: onSearchPressed,
            icon: const Icon(Icons.search, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }
}