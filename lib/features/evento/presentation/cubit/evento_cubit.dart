import 'package:eventos_siman_app/features/evento/presentation/cubit/evento_state.dart';
import 'package:eventos_siman_app/services/evento_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventoCubit extends Cubit<EventoState>{
  final EventoService _eventoService;

  EventoCubit(this._eventoService): super(EventoInitial());

  Future<void> getEventos() async {
    emit(EventoLoading());

    try {
      final eventos = await _eventoService.getEventos();

      emit(EventoLoaded(eventos));
    }
    catch(e){
      emit(EventoError(e.toString()));
    }
  }

    Future<void> getEventosById(int id) async {
    emit(EventoDetalleLoading());

    try {
      final eventos = await _eventoService.getEventosById(id);

      emit(EventoDetalleLoaded(eventos));
    }
    catch(e){
      emit(EventoDetalleError(e.toString()));
    }
  }

}
