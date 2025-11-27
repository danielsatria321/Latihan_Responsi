import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/amiibo.dart';
import '../providers/favorite_provider.dart';

class DetailPage extends StatelessWidget {
  final Amiibo amiibo;

  const DetailPage({super.key, required this.amiibo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(amiibo.name),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Consumer<FavoriteProvider>(
            builder: (context, favoriteProvider, child) {
              final isFavorite = favoriteProvider.isFavorite(amiibo);

              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  favoriteProvider.toggleFavorite(amiibo);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite
                            ? 'Removed from favorites'
                            : 'Added to favorites',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Hero(
              tag: amiibo.id,
              child: Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey[100],
                child: Image.network(
                  amiibo.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: 100,
                        color: Colors.grey,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ),

            // Details Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    amiibo.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildDetailRow(
                    icon: Icons.videogame_asset,
                    label: 'Game Series',
                    value: amiibo.gameSeries,
                  ),
                  const Divider(height: 32),

                  _buildDetailRow(
                    icon: Icons.person,
                    label: 'Character',
                    value: amiibo.character,
                  ),
                  const Divider(height: 32),

                  _buildDetailRow(
                    icon: Icons.category,
                    label: 'Type',
                    value: amiibo.type,
                  ),
                  const Divider(height: 32),

                  _buildDetailRow(
                    icon: Icons.collections,
                    label: 'Amiibo Series',
                    value: amiibo.amiiboSeries,
                  ),
                  const Divider(height: 32),

                  _buildDetailRow(
                    icon: Icons.label,
                    label: 'Head Code',
                    value: amiibo.head,
                  ),
                  const Divider(height: 32),

                  _buildDetailRow(
                    icon: Icons.label_outline,
                    label: 'Tail Code',
                    value: amiibo.tail,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 24, color: Colors.deepPurple),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
