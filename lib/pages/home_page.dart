import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/amiibo.dart';
import '../services/amiibo_service.dart';
import '../providers/favorite_provider.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AmiiboService _amiiboService = AmiiboService();
  List<Amiibo> _amiibos = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadAmiibos();
  }

  Future<void> _loadAmiibos() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final amiibos = await _amiiboService.fetchAmiibos();

      setState(() {
        _amiibos = amiibos;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Collection'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error: $_errorMessage',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadAmiibos, child: const Text('Retry')),
          ],
        ),
      );
    }

    if (_amiibos.isEmpty) {
      return const Center(child: Text('No amiibos found'));
    }

    return RefreshIndicator(
      onRefresh: _loadAmiibos,
      child: ListView.builder(
        itemCount: _amiibos.length,
        itemBuilder: (context, index) {
          final amiibo = _amiibos[index];
          return _buildAmiiboCard(amiibo);
        },
      ),
    );
  }

  Widget _buildAmiiboCard(Amiibo amiibo) {
    return Consumer<FavoriteProvider>(
      builder: (context, favoriteProvider, child) {
        final isFavorite = favoriteProvider.isFavorite(amiibo);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                amiibo.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
              ),
            ),
            title: Text(
              amiibo.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(amiibo.gameSeries),
            trailing: IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : null,
              ),
              onPressed: () {
                favoriteProvider.toggleFavorite(amiibo);
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(amiibo: amiibo),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
