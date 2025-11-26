import 'package:eventos_siman_app/features/categoria/presentation/cubit/categoria_state.dart';
import 'package:eventos_siman_app/services/categoria_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriaCubit extends Cubit<CategoriaState>{
  final CategoriaService _categoriaService;

  CategoriaCubit(this._categoriaService): super(CategoriaInitial());

  Future<void> getCategorias() async {
    emit(CategoriaLoading());

    try {
      final categorias = await _categoriaService.getCategorias();

      emit(CategoriaLoaded(categorias));
    }
    catch(e){
      emit(CategoriaError(e.toString()));
    }
  }

}

