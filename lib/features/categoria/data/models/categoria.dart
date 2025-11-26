class Categoria{
  final int id;
  final String nombre;
  final String descripcion;

  Categoria({
    required this.id,
    required this.nombre,
    required this.descripcion
  });

  factory Categoria.fromJson(Map<String, dynamic> json){
    // final imagePath = json['thumbnail']['path'];
    // final imageExtension = json['thumbnail']['path'];

    return Categoria(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'] ?? 'Mo hay descripcion'
      );
  }
}