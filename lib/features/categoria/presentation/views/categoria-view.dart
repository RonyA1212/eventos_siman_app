

import 'package:eventos_siman_app/features/categoria/presentation/cubit/categoria_cubit.dart';
import 'package:eventos_siman_app/features/categoria/presentation/cubit/categoria_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class CategoriaView extends StatelessWidget {
  const CategoriaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categorias de eventos"),
        centerTitle: true,
      ),
      body: BlocBuilder<CategoriaCubit, CategoriaState>(
        builder: (context, state){
           if (state is CategoriaInitial) {
            return const Center(child: Text('Presiona el botón para cargar.'));
          }

          if (state is CategoriaLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // 3. Manejo del estado de error
          if (state is CategoriaError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Error: ${state.message}',
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(color: Colors.red, fontSize: 16)),
                    const SizedBox(height: 20),
                    // ANOTACIÓN: Botón para reintentar la carga
                    ElevatedButton(
                      onPressed: () {
                        // Le pedimos al Cubit que re-ejecute su lógica
                        context.read<CategoriaCubit>().getCategorias();
                      },
                      child: const Text('Reintentar Carga'),
                    ),
                  ],
                ),
              ),
            );
          }

          // 4. Manejo del estado de éxito (datos cargados)
          if (state is CategoriaLoaded) {
            return ListView.builder(
              itemCount: state.categorias.length,
              itemBuilder: (context, index) {
                final character = state.categorias[index];
                return Card(
                  elevation: 2,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(character.nombre,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      character.descripcion.isNotEmpty
                          ? character.descripcion
                          : 'Sin descripción.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              },
            );
          }

          // Fallback, nunca debería pasar si todos los estados son manejados
          return const Center(child: Text('Estado Desconocido'));
        },
      ),
    );
  }
}