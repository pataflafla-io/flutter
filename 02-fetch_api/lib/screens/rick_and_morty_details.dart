import 'package:fetch_api/data/model/rick_and_morty_details_response.dart';
import 'package:fetch_api/data/model/rick_and_morty_response.dart';
import 'package:fetch_api/data/repository.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class RickAndMortyDetails extends StatefulWidget {
  final RickAndMortyResponse character;
  const RickAndMortyDetails({super.key, required this.character});

  @override
  State<RickAndMortyDetails> createState() => _RickAndMortyDetailsState();
}

class _RickAndMortyDetailsState extends State<RickAndMortyDetails> {
  late final Future<RickAndMortyDetailsResponse?> _detailsFuture;
  @override
  void initState() {
    super.initState();
    _detailsFuture = Repository().fetchRickAndMortyDetailsResponse(
      widget.character.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Character: ${widget.character.name}")),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.character.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
              Expanded(child: futureBuilder(_detailsFuture)),
            ],
          ),
        ),
      ),
    );
  }
}

FutureBuilder<RickAndMortyDetailsResponse?> futureBuilder(details) {
  return FutureBuilder<RickAndMortyDetailsResponse?>(
    future: details,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [CircularProgressIndicator()],
        );
      }

      final data = snapshot.data;
      final species = data!.species.isEmpty ? "Unknown" : data.species;
      final gender = data!.gender.isEmpty ? "Unknown" : data.gender;
      final status = data!.status.isEmpty ? "Unknown" : data.status;
      final type = data!.type.isEmpty ? "Unknown" : data.type;

      return Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 24),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Location: ${data?.locationName}",
                style: TextStyle(fontSize: 24),
              ),
              Text("Specie: $species", style: TextStyle(fontSize: 24)),
              Text("Gender: $gender", style: TextStyle(fontSize: 24)),
              Text("Status: $status", style: TextStyle(fontSize: 24)),
              Text("Type: $type", style: TextStyle(fontSize: 24)),              
            ],
          ),
        ),
      );
    },
  );
}
