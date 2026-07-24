class SevenWonder {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final String image;
  final String description;

  SevenWonder({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.image,
    required this.description,
  });

  factory SevenWonder.fromJson(Map<String, dynamic> json) {
    return SevenWonder(
      id: json['id'],
      name: json['name'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      image: json['image'],
      description: json['description'],
    );
  }
}