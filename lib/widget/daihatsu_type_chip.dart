import 'package:flutter/material.dart';

class DaihatsuTypeChip extends StatelessWidget {
  final String type;

  const DaihatsuTypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(type),
      avatar: const Icon(Icons.directions_car),
    );
  }
}
