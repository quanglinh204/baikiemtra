import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/services.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService _newsService = NewsService();

  List<Article> _articles = [];
  final List<Article> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'Tất cả';

  List<Article> get articles {
    List<Article> result = _articles;

    if (_selectedCategory != 'Tất cả') {
      result = result
          .where((article) => article.vehicleType == _selectedCategory)
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((article) {
        return article.title.toLowerCase().contains(q) ||
            article.description.toLowerCase().contains(q) ||
            article.vehicleType.toLowerCase().contains(q);
      }).toList();
    }

    return result;
  }

  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _articles = await _newsService.fetchArticles();
    } catch (e) {
      _errorMessage = 'Không thể tải dữ liệu. Vui lòng kiểm tra kết nối mạng.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshArticles() async {
    await fetchArticles();
  }

  void searchArticles(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    final index = _favorites.indexWhere((item) => item.id == article.id);

    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(article);
    }

    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.any((item) => item.id == article.id);
  }
}