import 'package:atividade1/model/pokemon.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:atividade1/pokemon_home.dart';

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
  String id = "";
  bool isLoading = true;
  late bool? yesno;

  @override
  void initState() {
    _getpokemon();
    super.initState();
  }

  Future<void> _getpokemon() async {
    setState(() {
      isLoading = true;
    });
    var dio = Dio(
      BaseOptions(
        connectTimeout: Duration(seconds: 0),
        baseUrl: 'https://6912660c52a60f10c82189ce.mockapi.io/api/v1',
      ),
    );
    var response = await dio.get('/pokemon');
    await Future.delayed(Duration(seconds: 2));
    var listData = response.data;
    for (var data in listData) {
      ;
      var pokemon = Pokemon(
        name: data['name'],
        type: data['type'],
        type2: data['type2'],
        id: data['id'],
      );
      poke.add(pokemon);
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Expanded(
              child: ListView.builder(
                itemCount: poke.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    //"assets/vehicles.riv"
                    leading: Image.asset(
                      'assets/poke.ico',
                      width: 24,
                      height: 24,
                    ),

                    title: Text("#" + poke[index].id + " " + poke[index].name),
                    subtitle: Text(
                      poke[index].type + " / " + poke[index].type2,
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.arrow_forward_ios_outlined),

                      onPressed: () => {
                        id = poke[index].id,
                        _onPressedEditButton(id),
                      },
                    ),

                    // onLongPress: () => _marcar()
                    onLongPress: () => {
                      id = poke[index].id,
                      _onPressedDeleteButton(id),
                    },
                    onTap: () => {id = poke[index].id, _editar(id)},
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adsonarpokemon,
        tooltip: 'Adicionar Pokémon',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _adsonarpokemon() {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (context) {
              return PokemonHome();
            },
          ),
        )
        .then((_) {
          setState(() {
            poke.clear();
            _getpokemon();
          });
        });
  }

  void _onPressedDeleteButton(id) {
    if (id != null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Excluir Pokémon"),
            content: Text(
              "Deseja realmente excluir o Pokémon de id #" + id + "?",
            ),
            actions: [
              TextButton(
                child: Text("Não"),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
              ),
              TextButton(
                child: Text("Sim"),
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
              ),
            ],
          );
        },
      ).then((yesno) async {
        if (yesno == true) {
          var dio = Dio(
            BaseOptions(
              connectTimeout: Duration(seconds: 0),
              baseUrl: 'https://6912660c52a60f10c82189ce.mockapi.io/api/v1',
            ),
          );
          await dio.delete('/pokemon/$id');

          setState(() {
            poke.clear();
            _getpokemon();
          });
        }
      });
    }
  }

  void _onPressedEditButton(id) {
    if (id != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) {
            return PokemonHome();
          },
        ),
      );
    }
  }

  void _editar(String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) {
          return PokemonHome(id: id);
        },
      ),
    ).then((_) {
      poke.clear();
      _getpokemon();
    });
  }
}
