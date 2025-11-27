import 'package:flutter/foundation.dart';
import '../models/amiibo.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Amiibo> _favorites = [];

  List<Amiibo> get favorites => _favorites;

  bool isFavorite(Amiibo amiibo) {
    return _favorites.any((fav) => fav.id == amiibo.id);
  }

  void toggleFavorite(Amiibo amiibo) {
    if (isFavorite(amiibo)) {
      _favorites.removeWhere((fav) => fav.id == amiibo.id);
    } else {
      _favorites.add(amiibo);
    }
    notifyListeners();
  }

  void addFavorite(Amiibo amiibo) {
    if (!isFavorite(amiibo)) {
      _favorites.add(amiibo);
      notifyListeners();
    }
  }

  void removeFavorite(Amiibo amiibo) {
    _favorites.removeWhere((fav) => fav.id == amiibo.id);
    notifyListeners();
  }
}
