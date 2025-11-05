class Pokemon {
  final String name;
  final String type;
  final int id;

  Pokemon({required this.name, required this.type, required this.id});

  @override
  String toString() {
    return 'Pokemon{name: $name, type: $type, level: $id}';
  }
}
