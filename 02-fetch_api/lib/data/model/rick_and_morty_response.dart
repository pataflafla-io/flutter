class RickAndMortyResponse {
  final int id;
  final String name;
  final String imageUrl;

  RickAndMortyResponse({required this.id, required this.name, required this.imageUrl});

  factory RickAndMortyResponse.fromJson(Map<String, dynamic> json) {
    return RickAndMortyResponse(id: json["id"] as int, name: json["name"], imageUrl: json["image"]);
  }
}
