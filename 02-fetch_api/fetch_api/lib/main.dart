import 'package:fetch_api/screens/rick_and_morty_search.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: RickAndMortySearchScreenState()
    );
  }
}
