import 'package:atividade1/model/pokemon.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class PokemonHome extends StatefulWidget {
  const PokemonHome({super.key, this.id});
  final String? id;

  @override
  State<PokemonHome> createState() => _PokemonHome();
}

class _PokemonHome extends State<PokemonHome> {
  late TextEditingController controllerNome;
  late TextEditingController controllerType;
  late TextEditingController controllerType2;
  late TextEditingController controllerId;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = true;
  @override
  void initState() {
    controllerNome = TextEditingController();
    controllerType = TextEditingController();
    controllerType2 = TextEditingController();
    controllerId = TextEditingController();
    _iniciaForm();
    super.initState();
  }

  Future<void> _iniciaForm() async {
    if (widget.id != null) {
      var dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 30),
          baseUrl: 'https://6912660c52a60f10c82189ce.mockapi.io/api/v1',
        ),
      );

      var response = await dio.get('/pokemon/${widget.id}');

      controllerNome.text = response.data['name'];

      controllerType.text = response.data['type'];
      controllerType2.text = response.data['type2'];
      controllerId.text = response.data['id'];
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    controllerNome.dispose();
    controllerType.dispose();
    controllerType2.dispose();
    controllerId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controllerNome,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite um Nome para o Pokemon',
                ),
                validator: (value) => _validaCampoNome(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controllerType,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite um Tipo para o Pokemon',
                ),
                validator: (value) => _validaCampotype(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controllerType2,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite um segundo Tipo para o Pokemon',
                ),
                validator: (value) => _validaCampotype2(),
              ),
            ),
            ElevatedButton.icon(
              onPressed: _salvarTarefa,
              label: Text("Salvar tarefa"),
              icon: Icon(Icons.save_alt_outlined),
            ),
          ],
        ),
      ),
    );
  }

  String? _validaCampotype() {
    var typetarefa = controllerType.text;
    if (typetarefa.trim().isEmpty) {
      return 'Voce precisa digitar um Tipo!';
    }
    return null;
  }

  String? _validaCampotype2() {
    var type2tarefa = controllerType2.text;
    if (type2tarefa.trim().isEmpty) {
      return 'Voce precisa digitar um Tipo!';
    }
    return null;
  }

  String? _validaCampoNome() {
    var nometarefa = controllerNome.text;
    if (nometarefa.trim().isEmpty) {
      return 'Voce precisa digitar um Nome!';
    }
    return null;
  }

  Future<void> _salvarTarefa() async {
    var nomePokemon = controllerNome.text;
    var tipotarefa = controllerType.text;
    var tipo2 = controllerType2.text;
    if (formKey.currentState?.validate() == true) {
      //salva
      var dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 0),
          baseUrl: 'https://6912660c52a60f10c82189ce.mockapi.io/api/v1',
        ),
      );
      var data = {'name': nomePokemon, 'type': tipotarefa, 'type2': tipo2};
      if (widget.id != null) {
        await dio.put('/pokemon/${widget.id}', data: data);
      } else {
        await dio.post('/pokemon', data: data);
      }

      if (context.mounted) {
        Navigator.pop(context);
      }
    }
  }
}
