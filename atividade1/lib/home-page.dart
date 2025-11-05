import 'package:atividade1/model/pokemon.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Pokemon> poke = [];

  late TextEditingController controllerNome;
  late TextEditingController controllerTipo;
  late TextEditingController controllerid;

  @override
  void initState() {
    controllerNome = TextEditingController();
    controllerTipo = TextEditingController();
    controllerid = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    controllerNome.dispose();
    controllerTipo.dispose();
    controllerid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Bem-vindo à lista de Pokémon!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerNome,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Digite o nome do Pokémon',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerTipo,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Digite o tipo do Pokémon',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerid,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Digite o id do Pokémon',
              ),
              keyboardType: TextInputType.number,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: poke.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.catching_pokemon),
                  title: Text('${poke[index].name} #${poke[index].id}'),
                  subtitle: Text('Tipo: ${poke[index].type}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adsonarpokemon,
        tooltip: 'Adicionar Pokémon',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _adsonarpokemon() {
    String nomePokemon = controllerNome.text.trim();
    if (nomePokemon.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, insira o nome do Pokémon.')),
      );
      return;
    }
    String tipoPokemon = controllerTipo.text.trim();
    if (tipoPokemon.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, insira o tipo do Pokémon.')),
      );
      return;
    }
    int? idPokemon = int.tryParse(controllerid.text.trim());
    if (idPokemon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, insira um id válido para o Pokémon.'),
        ),
      );
      return;
    }
    var pokemon = Pokemon(name: nomePokemon, type: tipoPokemon, id: idPokemon);
    setState(() {
      poke.add(pokemon);
      controllerNome.clear();
      controllerTipo.clear();
      controllerid.clear();
    });
  }
}
