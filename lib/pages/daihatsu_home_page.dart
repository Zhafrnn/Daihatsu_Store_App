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
  bool _showFavoriteOnly = false;

  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Mode otomatis berdasarkan lebar layar
    final screenWidth = MediaQuery.of(context).size.width;
    _isGridMode = screenWidth > 700;

    // Filter data
    List<DaihatsuItem> filteredList = daihatsuList.where((item) {
      final matchSearch = item.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchFavorite =
          !_showFavoriteOnly || _favoriteList.contains(item.name);
      return matchSearch && matchFavorite;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset("assets/Logo.jpg", height: 32),
            const SizedBox(width: 10),
            const Text("Daihatsu Store"),
          ],
        ),

        // tombol filter favorit
        actions: [
          IconButton(
            icon: Icon(
              _showFavoriteOnly ? Icons.favorite : Icons.favorite_outline,
              color: _showFavoriteOnly ? Colors.red : null,
              size: 28, // bikin makin tebal kelihatannya
            ),
            onPressed: () {
              setState(() {
                _showFavoriteOnly = !_showFavoriteOnly;
              });
            },
          ),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            // SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9),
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

            Expanded(
              child: _isGridMode
                  ? _buildGrid(filteredList)
                  : _buildList(filteredList),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // GRID VIEW
  // =========================
  Widget _buildGrid(List<DaihatsuItem> list) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        final isFav = _favoriteList.contains(item.name);

        return DaihatsuCard(
          item: item,
          isFavorite: isFav,

          // FIX BUG → tombol favorit tidak ikut membuka detail
          onFavoriteTap: () {
            setState(() {
              if (isFav) {
                _favoriteList.remove(item.name);
              } else {
                _favoriteList.add(item.name);
              }
            });
          },

          onTap: () => _openDetail(item, isFav),
        );
      },
    );
  }

  // =========================
  // LIST VIEW
  // =========================
  Widget _buildList(List<DaihatsuItem> list) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        final isFav = _favoriteList.contains(item.name);

        return Card(
          color: Colors.white.withOpacity(0.9),
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: DaihatsuListTile(
            item: item,
            isFavorite: isFav,

            onFavoriteTap: () {
              setState(() {
                if (isFav) {
                  _favoriteList.remove(item.name);
                } else {
                  _favoriteList.add(item.name);
                }
              });
            },

            onTap: () => _openDetail(item, isFav),
          ),
        );
      },
    );
  }

  // =========================
  // NAVIGASI DETAIL PAGE
  // =========================
  void _openDetail(DaihatsuItem item, bool isFav) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DaihatsuDetailPage(item: item, isFavorite: isFav),
      ),
    );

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
