import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article.dart';

class NewsService {
  // Base URL untuk Mock API
  static const String _baseUrl = 'https://my-json-server.typicode.com/nelynur/news-api-mock';

  // Singleton pattern
  static final NewsService _instance = NewsService._internal();
  factory NewsService() => _instance;
  NewsService._internal();

  // GET All Articles
  Future<NewsResponse> getTopHeadlines({
    String country = 'us',
    String? category,
  }) async {
    try {
      String endpoint = '$_baseUrl/articles';

      // Filter by category if provided
      if (category != null && category != 'general') {
        endpoint += '?category=$category';
      }

      final response = await http.get(Uri.parse(endpoint));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);

        // Convert to articles list
        final articles = jsonData
            .map((item) => NewsArticle.fromJson(item))
            .toList();

        // Sort by publishedAt (newest first)
        articles.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

        return NewsResponse(
          status: 'ok',
          totalResults: articles.length,
          articles: articles,
        );
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching top headlines: $e');
    }
  }

  // Search Articles
  Future<NewsResponse> searchNews({
    required String query,
    String? sortBy,
    int pageSize = 20,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/articles'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);

        // Convert to articles
        List<NewsArticle> articles = jsonData
            .map((item) => NewsArticle.fromJson(item))
            .toList();

        // Filter by search query
        final searchLower = query.toLowerCase();
        articles = articles.where((article) {
          return article.title.toLowerCase().contains(searchLower) ||
              (article.description?.toLowerCase().contains(searchLower) ?? false) ||
              (article.content?.toLowerCase().contains(searchLower) ?? false);
        }).toList();

        // Sort by publishedAt
        articles.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

        // Limit results
        if (articles.length > pageSize) {
          articles = articles.sublist(0, pageSize);
        }

        return NewsResponse(
          status: 'ok',
          totalResults: articles.length,
          articles: articles,
        );
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching news: $e');
    }
  }

  // GET News by Category
  Future<NewsResponse> getNewsByCategory({
    required String category,
    String country = 'us',
  }) async {
    return await getTopHeadlines(country: country, category: category);
  }

  // GET Available Categories
  List<String> getCategories() {
    return [
      'general',
      'business',
      'entertainment',
      'health',
      'science',
      'sports',
      'technology',
    ];
  }

  // GET Available Countries
  Map<String, String> getCountries() {
    return {
      'us': 'United States',
      'id': 'Indonesia',
      'gb': 'United Kingdom',
      'au': 'Australia',
      'ca': 'Canada',
      'jp': 'Japan',
      'kr': 'South Korea',
      'in': 'India',
    };
  }

  // Test Connection
  Future<bool> testConnection() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/articles'),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}