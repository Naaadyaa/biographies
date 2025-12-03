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
      image: json['image'],
      isFavorite: json['isFavorite'],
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

  ArticleDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.isFavorite,
    required this.content,
  });

  factory ArticleDetail.fromJson(Map<String, dynamic> json) {
    return ArticleDetail(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['image'],
      isFavorite: json['isFavorite'],
      content: json['content'],
    );
  }
}