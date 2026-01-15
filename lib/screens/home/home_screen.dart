import 'package:flutter/material.dart';
import '../../config/theme_config.dart';
import '../../providers/app_state.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;

  const HomeScreen({
    super.key,
    required this.appState,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: _buildAppBar(theme),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 20),

            _buildPromoBanner(),
            const SizedBox(height: 24),

            _buildSectionTitle('Catégories'),
            const SizedBox(height: 12),
            _buildCategories(),

            const SizedBox(height: 24),
            _buildSectionTitle('Boutiques populaires'),
            const SizedBox(height: 12),
            _buildStoresList(),
          ],
        ),
      ),
    );
  }

  // ================= UI COMPONENTS =================

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Livraison à',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          Row(
            children: const [
              Icon(Icons.location_on, size: 16, color: Color(0xFF2563EB)),
              SizedBox(width: 4),
              Text(
                'Lomé, Agoè',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Rechercher un restaurant ou un produit',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Livraison gratuite',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Sur votre première commande',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.delivery_dining,
            color: Colors.white,
            size: 60,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.local_pizza, 'label': 'Pizza'},
      {'icon': Icons.lunch_dining, 'label': 'Burger'},
      {'icon': Icons.rice_bowl, 'label': 'Africain'},
      {'icon': Icons.local_cafe, 'label': 'Café'},
      {'icon': Icons.cake, 'label': 'Dessert'},
    ];

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = categories[index];
          return Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(item['icon'] as IconData, size: 30),
              ),
              const SizedBox(height: 6),
              Text(item['label'] as String),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStoresList() {
    final stores = [
      {'name': 'Pizza Palace', 'time': '20-30 min', 'rating': '4.6'},
      {'name': 'Burger House', 'time': '25-35 min', 'rating': '4.4'},
      {'name': 'Saveurs Africaines', 'time': '30-40 min', 'rating': '4.8'},
    ];

    return Column(
      children: stores.map((store) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(20),
                  ),
                ),
                child: const Icon(Icons.store, size: 40),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              color: Colors.orange, size: 16),
                          const SizedBox(width: 4),
                          Text(store['rating']!),
                          const SizedBox(width: 12),
                          const Icon(Icons.schedule,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(store['time']!),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
