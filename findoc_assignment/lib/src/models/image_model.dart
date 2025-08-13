class ImageModel {
  final String author;
  final String downloadUrl;

  ImageModel({required this.author, required this.downloadUrl});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      author: json['author'],
      downloadUrl: json['download_url'],
    );
  }
}
