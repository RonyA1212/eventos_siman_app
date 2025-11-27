import 'package:eventos_siman_app/features/evento/presentation/views/detalle_evento_view.dart';
import 'package:eventos_siman_app/features/evento/presentation/views/evento_view.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/', // Ruta inicial al arrancar la app
  routes: [
    GoRoute(
      path: '/', // Define la ruta raíz
      name:
          'home', // Asignamos un nombre para navegación futura (opcional, pero útil)
      builder: (context, state) => const EventoView(),
      routes: [
        // Ruta anidada para el detalle del personaje
        GoRoute(
          path: 'detail/:eventoId',
          name: 'detail',
          builder: (context, state) {
            final eventoId = state.pathParameters['eventoId']!;
            return DetalleEventoPage(id: int.parse(eventoId));
          },
        ),
        // // Ruta anidada para la configuración
        // GoRoute(
        //   path: 'settings',
        //   name: 'settings',
        //   builder: (context, state) => const SettingsPage(),
        // ),
      ],
    ),
  ],
);