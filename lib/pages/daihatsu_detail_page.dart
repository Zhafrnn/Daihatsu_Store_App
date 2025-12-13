import 'package:flutter/material.dart';
import '../models/daihatsu_item.dart';
import '../widget/daihatsu_type_chip.dart';

class DaihatsuDetailPage extends StatefulWidget {
  final DaihatsuItem item;
  final bool isFavorite;

  const DaihatsuDetailPage({
    super.key,
    required this.item,
    required this.isFavorite,
  });

  @override
  State<DaihatsuDetailPage> createState() => _DaihatsuDetailPageState();
}

class _DaihatsuDetailPageState extends State<DaihatsuDetailPage> {
  late bool _favorite;

  @override
  void initState() {
    _favorite = widget.isFavorite;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.item;

    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _favorite);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(car.name),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  _favorite = !_favorite;
                });
              },
              icon: Icon(
                _favorite ? Icons.favorite : Icons.favorite_border,
                color: _favorite ? Colors.red : Colors.grey.shade800,

              ),
            ),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/bg.jpg"), // ganti sesuai file kamu
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.2), // kasih efek gelap biar kontras
                BlendMode.darken,
              ),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 700;

              final imageBox = Hero(
                tag: car.name,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    car.image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              );

              final infoBox = Card(
                margin: const EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        car.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DaihatsuTypeChip(type: car.type),
                      const SizedBox(height: 12),
                      Text(
                        "Rp ${car.price}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Deskripsi",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(car.description, textAlign: TextAlign.justify),
                      const SizedBox(height: 20),
                      const Text(
                        "Fitur",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: car.features
                            .map((f) => Chip(label: Text(f)))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              );

              return wide
                  ? Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: imageBox,
                          ),
                        ),
                        Expanded(child: infoBox),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: imageBox,
                          ),
                          infoBox,
                        ],
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }
}
