import 'package:flutter/material.dart';
import '../models/daihatsu_item.dart';

class DaihatsuListTile extends StatelessWidget {
  final DaihatsuItem item;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const DaihatsuListTile({
    super.key,
    required this.item,
    required this.isFavorite,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          item.image,
          width: 80,
          height: 60,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        item.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text("Rp ${item.price}"),
      trailing: GestureDetector(
        onTap: onFavoriteTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.favorite_border, size: 28, color: Colors.black87),
            Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              size: 22,
              color: isFavorite ? Colors.red : Colors.grey.shade800,
            ),
          ],
        ),
      ),
    );
  }
}
