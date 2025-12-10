import 'package:flutter/foundation.dart';
import '../models/news_article.dart';
import '../services/news_service.dart';

enum NewsState { initial, loading, success, error, empty }

class NewsProvider extends ChangeNotifier {
  final NewsService _newsService = NewsService();

  // State
  NewsState _state = NewsState.initial;
  List<NewsArticle> _articles = [];
  String _errorMessage = '';
  String _currentCategory = 'general';
  String _currentCountry = 'us';

  // Getters
  NewsState get state => _state;
  List<NewsArticle> get articles => _articles;
  String get errorMessage => _errorMessage;
  String get currentCategory => _currentCategory;
  String get currentCountry => _currentCountry;
  List<String> get categories => _newsService.getCategories();
  Map<String, String> get countries => _newsService.getCountries();

  // Load Top Headlines
  Future<void> loadTopHeadlines({String? category, String? country}) async {
    _state = NewsState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      if (category != null) _currentCategory = category;
      if (country != null) _currentCountry = country;

      final response = await _newsService.getTopHeadlines(
        country: _currentCountry,
        category: _currentCategory,
      );

      _articles = response.articles;

      if (_articles.isEmpty) {
        _state = NewsState.empty;
      } else {
        _state = NewsState.success;
      }
    } catch (e) {
      _state = NewsState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  // Search News
  Future<void> searchNews(String query) async {
    if (query.trim().isEmpty) {
      await loadTopHeadlines();
      return;
    }

    _state = NewsState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await _newsService.searchNews(query: query);
      _articles = response.articles;

      if (_articles.isEmpty) {
        _state = NewsState.empty;
      } else {
        _state = NewsState.success;
      }
    } catch (e) {
      _state = NewsState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  // Change Category
  Future<void> changeCategory(String category) async {
    if (_currentCategory != category) {
      await loadTopHeadlines(category: category);
    }
  }

  // Change Country
  Future<void> changeCountry(String country) async {
    if (_currentCountry != country) {
      await loadTopHeadlines(country: country);
    }
  }

  // Refresh
  Future<void> refresh() async {
    await loadTopHeadlines();
  }

  // Reset
  void reset() {
    _state = NewsState.initial;
    _articles = [];
    _errorMessage = '';
    _currentCategory = 'general';
    _currentCountry = 'us';
    notifyListeners();
  }
}