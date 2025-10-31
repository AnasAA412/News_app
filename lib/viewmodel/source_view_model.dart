import 'package:news_app/model/news_general.dart';
import 'package:news_app/services/services.dart';

class SourceViewModel {
  final ApiService _apiService = ApiService();

  Future<List<NewsHeadline>> getSource() async {
    try {
      return await _apiService.fetchSources();
    } catch (e) {
      print('Error fetching sources: $e');
      return [];
    }
  }
}
