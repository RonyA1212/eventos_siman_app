import 'package:eventos_siman_app/features/evento/data/models/evento.dart';

abstract class EventoState {}

class EventoInitial extends EventoState{}

class EventoLoading extends EventoState{}

class EventoLoaded extends EventoState{
  final List<Evento> eventos;

  EventoLoaded(this.eventos);
}

class EventoError extends EventoState{
  final String message;

  EventoError(this.message);
}

class EventoDetalleInitial extends EventoState{}

class EventoDetalleLoading extends EventoState{}

class EventoDetalleLoaded extends EventoState{
  final Evento eventoDetalle;

  EventoDetalleLoaded(this.eventoDetalle);
}

class EventoDetalleError extends EventoState{
  final String message;

  EventoDetalleError(this.message);
}
