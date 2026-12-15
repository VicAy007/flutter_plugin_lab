import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController _controller = TextEditingController();
  String _storedValue = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laboratoire de Plugins Flutter',
      home: Scaffold(
        appBar: AppBar(title: const Text('Explorer les Plugins dans Flutter')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: const InputDecoration(labelText: 'Entrez du texte'),
              ),
              const SizedBox(height: 16), // Ajoute de l'espace entre le TextField et le bouton Sauvegarder
              ElevatedButton(
                onPressed: _saveData,
                child: const Text('Sauvegarder les données'),
              ),
              const SizedBox(height: 16), // Ajoute de l'espace entre le bouton Sauvegarder et le bouton Charger
              ElevatedButton(
                onPressed: _loadData,
                child: const Text('Charger les données'),
              ),
              const SizedBox(
                height: 16,
              ), // Ajoute de l'espace entre le bouton Charger et le texte
              Text('Valeur stockée : $_storedValue'),
            ],
          ),
        ),
      ),
    );
  }

  void _saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('myKey', _controller.text);
  }

  void _loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _storedValue = prefs.getString('myKey') ?? 'Aucune donnée';
    });
  }
}
