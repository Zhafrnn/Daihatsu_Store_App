import 'package:flutter/material.dart';
import '../models/daihatsu_item.dart';
import 'daihatsu_type_chip.dart';

class DaihatsuListTile extends StatelessWidget {
  final DaihatsuItem item;
  final bool isFavorite;
  final VoidCallback onTap;

  const DaihatsuListTile({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Hero(
        tag: item.name,
        child: Image.asset(item.image, width: 55, height: 55),
      ),
      title: Text(item.name),
      subtitle: DaihatsuTypeChip(type: item.type),
      trailing: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? Colors.red : Colors.grey,
      ),
    );
  }
}
