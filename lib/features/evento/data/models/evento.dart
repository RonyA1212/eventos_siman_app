class Evento {
  final int id;
  final String titulo;
  final String descripcion;
  final String? nombreCat;
  final DateTime? fechaEvento;
  final Duration? horaInicio;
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
    required this.usuarioCreadorId
  });

  factory Evento.fromJson(Map<String, dynamic> json){
    return Evento(
      id,
      titulo,
      descripcion,
      nombreCat,
      fechaEvento,
      horaInicio,
      lugar,
      categoriaId,
      aficheRuta,
      maxParticipantes,
      esEventoDePaga,
      costoEvento,
      tieneKit,
      kitObligatorio,
      descripcionKit,
      estadoEventoId,
      estadoEvento,
      precioKit,
      usuarioCreadorId
    );
  }
}