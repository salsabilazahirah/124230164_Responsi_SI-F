class Restaurants {
  final int id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final double rating;

  Restaurants({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
  });

  factory Restaurants.fromJson(Map<String, dynamic> json) {
    return Restaurants(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'No Tittle',
      description: json['description'] ?? 'No Description',
      pictureId: json['pictureId'] ?? 'No Picture',
      city: json['city'] ?? 'Unknown',
      rating: json['rating'] ?? '',
    );
  }
}
