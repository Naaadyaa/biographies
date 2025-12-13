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
      id: json['ID'],
      name: json['Name'],
      image: json['PortraitURL'],
      isFavorite: json['IsFavorite'],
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
  double progress;

  WriterDetail({
    required this.id,
    required this.name,
    required this.lifespan,
    required this.country,
    required this.occupation,
    required this.image,
    required this.isFavorite,
    required this.content,
    this.progress = 0.0, // по умолчанию не прочитан
  });

  factory WriterDetail.fromJson(Map<String, dynamic> json) {
    return WriterDetail(
      id: json['ID'],
      name: json['Name'],
      lifespan: json['Lifespan'],
      country: json['Country'],
      occupation: json['Occuptation'],
      image: json['PortraitURL'],
      isFavorite: json['IsFavorite'],
      content: json['Content'],
      //: json['progress'],
    );
  }
}