import 'package:flutter/material.dart';
import '../models/daihatsu_item.dart';
import 'daihatsu_type_chip.dart';

class DaihatsuCard extends StatelessWidget {
  final DaihatsuItem item;
  final bool isFavorite;
  final VoidCallback onTap;

  const DaihatsuCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Hero(
              tag: item.name,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  item.image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            ListTile(
              title: Text(item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: DaihatsuTypeChip(type: item.type),
              trailing: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ),
            )
          ],
        ),
      ),
    );
  }
}
