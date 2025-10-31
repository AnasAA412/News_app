import 'dart:convert';

import 'package:news_app/model/news_general.dart';
import 'package:news_app/model/news_slider.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/services/api_config.dart';
import 'package:news_app/services/endpoints.dart';

class ApiService {
  final http.Client _client = http.Client();

  Future<List<NewsSlider>> fetchTopNews() async {
    final url = Uri.parse(
      '${ApiConfig.baseUrl}${Endpoints.everything()}&apiKey=${ApiConfig.apiKey}',
    );

    final response = await _client.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List articles = data['articles'];

      return articles.map((json) => NewsSlider.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load news: ${response.statusCode}');
    }
  }

  //get all sources

  Future<List<NewsHeadline>> fetchSources() async {
    final url = Uri.parse(
      'https://newsapi.org/v2/top-headlines?sources=bbc-news&apiKey=${ApiConfig.apiKey}',
    );

    final response = await _client.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List sources = data['articles'];

      return sources.map((e) => NewsHeadline.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load sources');
    }
  }
}
