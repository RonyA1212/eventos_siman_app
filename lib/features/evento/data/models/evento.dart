class Evento {
  final int id;
  final String titulo;
  final String descripcion;
  final String? nombreCat;
  final String? fechaEvento;
  final String? horaInicio;
  final String lugar;
  final int categoriaId;
  final String? aficheRuta;
  final int? maxParticipantes;
  final bool esEventoDePaga;
  final double? costoEvento;
  final bool tieneKit;
  final bool kitObligatorio;
  final String? descripcionKit;
  final int estadoEventoId;
  final String? estadoEvento;
  final double? precioKit;
  final int usuarioCreadorId;
  final List<dynamic>? comentarios;
  final List<dynamic>? inscripciones;
  Evento({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.nombreCat,
    required this.fechaEvento,
    required this.horaInicio,
    required this.lugar,
    required this.categoriaId,
    required this.aficheRuta,
    required this.maxParticipantes,
    required this.esEventoDePaga,
    required this.costoEvento,
    required this.tieneKit,
    required this.kitObligatorio,
    required this.descripcionKit,
    required this.estadoEventoId,
    required this.estadoEvento,
    required this.precioKit,
    required this.usuarioCreadorId,
    required this.comentarios,
    required this.inscripciones,
  });

  factory Evento.fromJson(Map<String, dynamic> json){
    return Evento(
      id:json['id'],
      titulo:json['titulo'],
      descripcion:json['descripcion'],
      nombreCat:json['nombreCat'],
      fechaEvento:json['fechaEvento'],
      horaInicio:json['horaInicio'],
      lugar:json['lugar'],
      categoriaId:json['categoriaId'],
      aficheRuta:json['aficheRuta'],
      maxParticipantes:json['maxParticipantes'],
      esEventoDePaga:json['esEventoDePaga'],
      costoEvento:json['costoEvento'],
      tieneKit:json['tieneKit'],
      kitObligatorio:json['kitObligatorio'],
      descripcionKit:json['descripcionKit'],
      estadoEventoId:json['estadoEventoId'],
      estadoEvento:json['estadoEvento'],
      precioKit:json['precioKit'],
      usuarioCreadorId: json['usuarioCreadorId'],
      comentarios: json['comentarios'],
      inscripciones: json['inscripciones'],
    );
  }
}