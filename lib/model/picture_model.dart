class PictureModel {
  final String id;
  final String author;
  final String imageUrl;

  PictureModel({
    required this.id,
    required this.author,
    required this.imageUrl,
  });

  factory PictureModel.fromJson(Map<String, dynamic> json) {
    return PictureModel(
      id: json['id'],
      author: json['author'],
      imageUrl: json['download_url'],
    );
  }
}
