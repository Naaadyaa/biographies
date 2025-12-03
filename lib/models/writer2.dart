class Writer {
  final int id;
  final String name;
  final String image;
  bool isFavorite;

  Writer({
    required this.id,
    required this.name,
    required this.image,
    required this.isFavorite,
  });

  factory Writer.fromJson(Map<String, dynamic> json) {
    return Writer(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      isFavorite: json['isFavorite'],
    );
  }
}

class WriterDetail {
  final int id;
  final String name;
  final String lifespan;
  final String country;
  final String occupation;
  final String image;
  bool isFavorite;
  final String content;

  WriterDetail({
    required this.id,
    required this.name,
    required this.lifespan,
    required this.country,
    required this.occupation,
    required this.image,
    required this.isFavorite,
    required this.content,
  });

  factory WriterDetail.fromJson(Map<String, dynamic> json) {
    return WriterDetail(
      id: json['id'],
      name: json['name'],
      lifespan: json['lifespan'],
      country: json['country'],
      occupation: json['occupation'],
      image: json['image'],
      isFavorite: json['isFavorite'],
      content: json['content'],
    );
  }
}