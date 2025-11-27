import 'package:eventos_siman_app/features/evento/data/models/evento.dart';
import 'package:eventos_siman_app/features/evento/presentation/cubit/evento_cubit.dart';
import 'package:eventos_siman_app/features/evento/presentation/cubit/evento_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:provider/provider.dart';

class DetalleEventoPage extends StatefulWidget {
  // final Evento evento;
  final int id;
  const DetalleEventoPage({super.key, required this.id});

  @override
  State<DetalleEventoPage> createState() => _DetalleEventoPageState();
}

class _DetalleEventoPageState extends State<DetalleEventoPage>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<EventoCubit>(context);

     cubit.getEventosById(widget.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalles del Evento"),
        elevation: 0,
        backgroundColor: Colors.indigo,
      ),

      body: BlocBuilder<EventoCubit,EventoState>(
        builder: (context,state) {

            if(state is EventoDetalleInitial){
              return const Center(child: Text('Presiona para cargar'));
            }
            
            if(state is EventoDetalleLoading){
              return const Center(child: CircularProgressIndicator(),);
            }

            if(state is EventoDetalleError){
              return Center(child: Text('Error: ${state.message}'));
            }
            if(state is EventoDetalleLoaded){

              Evento evento = state.eventoDetalle;
              return SingleChildScrollView(
        child: Column(
          children: [
            if (evento.aficheRuta != null)
              Container(
                padding: const EdgeInsets.all(16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    evento.aficheRuta!,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 260,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image, size: 60),
                    ),
                  ),
                ),
              ),

            // Pestañas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TabBar(
                controller: _tabController,
                labelColor: Colors.indigo,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.indigo,
                tabs: const [
                  Tab(icon: Icon(Icons.info), text: "Información"),
                  Tab(icon: Icon(Icons.chat_bubble_outline), text: "Comentarios"),
                  Tab(icon: Icon(Icons.people), text: "Inscripciones"),
                ],
              ),
            ),

            SizedBox(
              height: 800, // Para scroll dentro del contenido
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildInfoTab(evento),
                  _buildComentariosTab(),
                  _buildInscripcionesTab(),
                ],
              ),
            )
          ],
        ),
      );
            }

           return const Center(child: Text('Estado Desconocido'));
        }
      )
    );
  }

  // TAB 1 — Información
  Widget _buildInfoTab(Evento evento) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(evento.titulo,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Categoría: ${evento.nombreCat ?? '--'}"),
              Text("Lugar: ${evento.lugar}"),
            ],
          ),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Fecha: ${evento.fechaEvento ?? '--'}"),
              Text("Hora: ${evento.horaInicio ?? '--'}"),
            ],
          ),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Estado: ${evento.estadoEvento ?? '--'}"),
              Text("Máx: ${evento.maxParticipantes ?? '-'} participantes"),
            ],
          ),

          const SizedBox(height: 12),
          Divider(),

          const Text("Descripción:",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),

          Text(evento.descripcion),

          const SizedBox(height: 20),

          if (evento.tieneKit)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Kit del Evento",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 8),

                  Text("Obligatorio: ${evento.kitObligatorio ? 'Sí' : 'No'}"),
                  Text("Descripción: ${evento.descripcionKit ?? '--'}"),
                  Text("Precio Kit: L ${evento.precioKit ?? '0.00'}"),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildComentariosTab() {
    return const Center(
      child: Text("Aquí irán los comentarios "),
    );
  }

  Widget _buildInscripcionesTab() {
    return const Center(
      child: Text("Aquí irán las inscripciones "),
    );
  }
}
