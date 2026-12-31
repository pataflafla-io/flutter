import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:fetch_api/data/model/rick_and_morty_response.dart';
import 'package:fetch_api/data/model/rick_and_morty_details_response.dart';

class Repository {
  static const String _baseUrl = "rickandmortyapi.com";
  static const String _endpoint = "/api/character";
  static const String _filter = "name";

  Future<List?> _fetchApi(String query) async {
    // El parámetro query no es opcional, y tampoco puede venir
    // vacío. Si el usuario le da buscar sin especificar un
    // nombre; entonces, retorno una lista vacía.
    if (query.isEmpty) {
      return null;
    }

    final trimmedQuery = query.trim();
    final uri = Uri.https(Repository._baseUrl, Repository._endpoint, {
      Repository._filter: trimmedQuery,
    });

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> results = data['results'] ?? [];
      return results;
    }
    return null;
  }

  Future<List<RickAndMortyResponse>?>? fetchRickAndMortyCharacters(
    String query,
  ) async {
    final response = await _fetchApi(query);
    if (response != null) {
      return response
          .map((json) => RickAndMortyResponse.fromJson(json))
          .toList();
    }
    return null;
  }

  Future<RickAndMortyDetailsResponse?> fetchRickAndMortyDetailsResponse(
    String query,
  ) async {
    final response = await _fetchApi(query);
    if (response != null) {
      final result = RickAndMortyDetailsResponse.fromJson(
        response.first as Map<String, dynamic>,
      );

      return result;
    }
    return null;
  }
}
