import 'package:news_app/model/news_slider.dart';
import 'package:news_app/services/services.dart';

class NewsViewModel {
  final ApiService _apiService = ApiService();

  Future<List<NewsSlider>> getNews() async {
    try {
      return await _apiService.fetchTopNews();
    } catch (e) {
      print('Error fetching news: $e');
      return [];
    }
  }
}
