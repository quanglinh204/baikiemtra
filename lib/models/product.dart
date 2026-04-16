class Article {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final DateTime publishedAt;
  final String vehicleType;
  final String carDetail;
  final double price;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
    required this.vehicleType,
    required this.carDetail,
    required this.price,
  });
}