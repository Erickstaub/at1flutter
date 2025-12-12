class Pokemon {
  final String name;
  final String type;
  final String id;
  final String type2;

  Pokemon({
    required this.name,
    required this.type,
    required this.id,
    required this.type2,
  });

  @override
  String toString() {
    return 'Pokemon{name: $name, type: $type,type2 $type2, id: $id}';
  }
}
