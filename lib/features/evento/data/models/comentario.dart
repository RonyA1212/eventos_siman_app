class Comentario {
  final int id;
  final int eventoId;
  final int clienteId;
  final String? comentario;
  final String? fechaComentario;
  final String? calificacion;
  final bool activo;


  Comentario({
    required this.id,
    required this.eventoId,
    required this.clienteId,
    required this.comentario,
    required this.fechaComentario,
    required this.calificacion,
    required this.activo,
  });

  factory Comentario.fromJson(Map<String, dynamic> json){
    return Comentario(
      id:json['id'],
      eventoId:json['eventoId'],
      clienteId:json['clienteId'],
      comentario:json['comentario'],
      fechaComentario:json['fechaComentario'],
      calificacion:json['calificacion'],
      activo:json['activo'],
    );
  }
}
     