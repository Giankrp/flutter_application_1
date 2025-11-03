import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MainApp());
}

class Persona {
  final String nombre;
  final String imgUrl;
  final String wikiUrl;
  Persona(this.nombre, this.imgUrl, this.wikiUrl);
}

List<Persona> _personas = [
  Persona(
    "Ada Lovelace",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0CDr-0m2BB48ZQeovE7VAoNY649oxDndKILyL6KIYFg0FRzhh72UFDVy2q3T3X1RlQlMKCGcN5U3ZtMOOuzrRAf5OKty7bg1IlEJZJuUL",
    "https://es.wikipedia.org/wiki/Ada_Lovelace",
  ),
  Persona(
    "Alan Turing",
    "https://transicionenergetica.ineel.mx/Images/General/P1n2v2img1.jpg",
    "https://es.wikipedia.org/wiki/Alan_Turing",
  ),
];

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Personas",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PersonasScreen(),
    );
  }
}

class AddPersonaScreen extends StatefulWidget {
  const AddPersonaScreen({super.key});

  @override
  State<AddPersonaScreen> createState() => _AddPersonaScreenState();
}

class _AddPersonaScreenState extends State<AddPersonaScreen> {
  final _nameController = TextEditingController();
  final _imgUrlController = TextEditingController();
  final _wikiUrlController = TextEditingController();

  void _crearPersona() {
    final person = Persona(
      _nameController.text,
      _imgUrlController.text,
      _wikiUrlController.text,
    );

    _personas.add(person);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Persona")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nombre de la persona",
              ),
            ),
            TextField(
              controller: _imgUrlController,
              decoration: const InputDecoration(labelText: "URL de la imagen"),
            ),
            TextField(
              controller: _wikiUrlController,
              decoration: const InputDecoration(
                labelText: "URL de la Wikipedia",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _crearPersona,
              child: const Text("Agregar Persona"),
            ),
          ],
        ),
      ),
    );
  }
}

class PersonasScreen extends StatelessWidget {
  const PersonasScreen({super.key});
  _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "No se pudo abrir la URL";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Personas")),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _personas.length,
        itemBuilder: (context, index) {
          final persona = _personas[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      persona.imgUrl,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,

                      loadingBuilder: (context, child, loingProggress) {
                        if (loingProggress == null) {
                          return child;
                        }
                        return Center(
                          child: CircularProgressIndicator(
                            value: loingProggress.expectedTotalBytes != null
                                ? loingProggress.cumulativeBytesLoaded /
                                      loingProggress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(
                            height: 200,
                            child: Center(child: Icon(Icons.error, size: 50)),
                          ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    persona.nombre,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.public),
                    label: const Text("Ver biografia"),
                    onPressed: () {
                      _launchUrl(persona.wikiUrl);
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 40),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(builder: (context) => const AddPersonaScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
