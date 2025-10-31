class NewsSlider {
  final String title;
  final String imageUrl;
  final String publishAt;

  NewsSlider({
    required this.title,
    required this.imageUrl,
    required this.publishAt,
  });

  factory NewsSlider.fromJson(Map<String, dynamic> json) {
    return NewsSlider(
      title: json['title'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      publishAt: json['publishedAt'] ?? '',
    );
  }
}
