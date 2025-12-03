import 'package:flutter/material.dart';
import '../data/daihatsu_data.dart';
import '../models/daihatsu_item.dart';
import '../widget/daihatsu_card.dart';
import '../widget/daihatsu_list_tile.dart';
import 'daihatsu_detail_page.dart';

class DaihatsuHomePage extends StatefulWidget {
  const DaihatsuHomePage({super.key});

  @override
  State<DaihatsuHomePage> createState() => _DaihatsuHomePageState();
}

class _DaihatsuHomePageState extends State<DaihatsuHomePage> {
  final Set<String> _favoriteList = {};

  bool _isGridMode = true;

  // -----------------------------
  // Search State
  // -----------------------------
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Filter data berdasarkan search
    final filteredList = daihatsuList.where((item) {
      return item.name.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daihatsu Store"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isGridMode = !_isGridMode;
              });
            },
            icon: Icon(_isGridMode ? Icons.list : Icons.grid_view),
          )
        ],
      ),

      // -----------------------------
      // BODY
      // -----------------------------
      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari mobil Daihatsu...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // LIST / GRID VIEW
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 700;

                // GRID MODE
                if (_isGridMode) {
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isWide ? 3 : 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      final isFav = _favoriteList.contains(item.name);

                      return DaihatsuCard(
                        item: item,
                        isFavorite: isFav,
                        onTap: () => _openDetail(item, isFav),
                      );
                    },
                  );
                }

                // LIST MODE
                return ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final item = filteredList[index];
                    final isFav = _favoriteList.contains(item.name);

                    return DaihatsuListTile(
                      item: item,
                      isFavorite: isFav,
                      onTap: () => _openDetail(item, isFav),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------------
  // NAVIGASI DETAIL PAGE
  // -----------------------------
  void _openDetail(DaihatsuItem item, bool isFav) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DaihatsuDetailPage(
          item: item,
          isFavorite: isFav,
        ),
      ),
    );

    // Update status favorit saat kembali
    if (result != null && result is bool) {
      setState(() {
        if (result) {
          _favoriteList.add(item.name);
        } else {
          _favoriteList.remove(item.name);
        }
      });
    }
  }
}
