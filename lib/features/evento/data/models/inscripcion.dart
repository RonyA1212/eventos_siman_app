
class Inscripcion {
  final int id;
  final int eventoId;
  final int clienteId;
  final String? nombreParticipante;
  final String? correo;
  final String? fechaInscripcion;
  final String codigoQR;
  final String telefono;
  final bool estadoInscripcion;



  Inscripcion({
    required this.id,
    required this.eventoId,
    required this.clienteId,
    required this.nombreParticipante,
    required this.correo,
    required this.fechaInscripcion,
    required this.codigoQR,
    required this.telefono,
    required this.estadoInscripcion,
  });

  factory Inscripcion.fromJson(Map<String, dynamic> json){
    return Inscripcion(
      id:json['id'],
      eventoId:json['eventoId'],
      clienteId:json['clienteId'],
      nombreParticipante:json['nombreParticipante'],
      correo:json['correo'],
      fechaInscripcion:json['fechaInscripcion'],
      codigoQR:json['codigoQR'],
      telefono:json['telefono'],
      estadoInscripcion:json['estadoInscripcion'],
    );
  }
}
     
