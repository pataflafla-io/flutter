import 'dart:async';

import 'package:fetch_api/core/init_config.dart';
import 'package:fetch_api/data/repository.dart';
import 'package:fetch_api/data/model/rick_and_morty_response.dart';
import 'package:fetch_api/screens/rick_and_morty_details.dart';
import 'package:material_ui/material_ui.dart';

class RickAndMortySearchScreenState extends StatefulWidget {
  const new({super.key});

  @override
  State<RickAndMortySearchScreenState> createState() =>
      __RickAndMortySearchScreenStateState();
}

class __RickAndMortySearchScreenStateState
    extends State<RickAndMortySearchScreenState> {
  Future<List<RickAndMortyResponse>?>? _response;
  Timer? _debounce;
  Repository repository = Repository();

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        _response = repository.fetchRickAndMortyCharacters(trimmedQuery);
      });
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(RAMConfig.appBarTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: RAMConfig.hintText,
                prefixIcon: RAMConfig.searchPrefixIcon,
                border: OutlineInputBorder(),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          _response == null
              ? const Center(child: Text("Search a character"))
              : futureBuilder(),
        ],
      ),
    );
  }

  FutureBuilder<List<RickAndMortyResponse>?> futureBuilder() {
    return FutureBuilder<List<RickAndMortyResponse>?>(
      future: _response,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Expanded(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [CircularProgressIndicator()],
              ),
            ),
          );
        }
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        }

        final characters = snapshot.data ?? [];
        if (characters.isEmpty) {
          return Text("Character not found!");
        } else {
          return Expanded(
            child: ListView.builder(
              itemCount: characters.length,
              itemBuilder: (context, index) {
                return characterView(characters[index]);
              },
            ),
          );
        }
      },
    );
  }

  GestureDetector characterView(RickAndMortyResponse character) =>
      GestureDetector(
        onTap: () => {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RickAndMortyDetails(character: character),
            ),
          ),
        },
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 8,
            bottom: 8,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.black,
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    character.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    character.name,
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
