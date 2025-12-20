class Article {
  final int id;
  final String title;
  final String description;
  final String image;
  bool isFavorite;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.isFavorite,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['cover_url'],
      isFavorite: json['is_favorite'],
    );
  }
}

class ArticleDetail {
  final int id;
  final String title;
  final String description;
  final String image;
  bool isFavorite;
  final String content;
  double progress;

  ArticleDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.isFavorite,
    required this.content,
    this.progress = 0.0, // по умолчанию не прочитан
  });

  factory ArticleDetail.fromJson(Map<String, dynamic> json) {
    return ArticleDetail(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['cover_url'],
      isFavorite: json['is_favorite'],
      content: json['content'],
      //progress: json['progress'],
    );
  }
}