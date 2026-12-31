class RickAndMortyDetailsResponse {
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String locationName;

  RickAndMortyDetailsResponse({
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.locationName,
  });

  factory RickAndMortyDetailsResponse.fromJson(Map<String, dynamic> json) {
    return RickAndMortyDetailsResponse(
      name: json["name"],
      status: json["status"],
      species: json["species"],
      type: json["type"],
      gender: json["gender"],
      locationName: json["location"]["name"],
    );
  }
}
