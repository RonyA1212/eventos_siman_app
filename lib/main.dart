// import 'package:eventos_siman_app/features/categoria/presentation/cubit/categoria_cubit.dart';
// import 'package:eventos_siman_app/features/categoria/presentation/views/categoria-view.dart';
import 'dart:io';

import 'package:eventos_siman_app/features/evento/presentation/cubit/evento_cubit.dart';
import 'package:eventos_siman_app/features/evento/presentation/views/evento_view.dart';
import 'package:eventos_siman_app/features/evento/presentation/views/helper_evento.dart';
import 'package:eventos_siman_app/services/categoria_service.dart';
import 'package:eventos_siman_app/services/evento_service.dart';
import 'package:flutter/material.dart';
// import 'package:eventos_siman_app/views/login/login_page.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void main() {
    HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(

   providers:[
    Provider<http.Client>(
      create: (_) => http.Client(),
    ),

    Provider<CategoriaService>(
      create: (context) => CategoriaService(context.read<http.Client>()),
    ),
      Provider<EventoService>(
      create: (context) => EventoService(context.read<http.Client>()),
    ),


 BlocProvider(
  create: (context) => EventoCubit(
    context.read<EventoService>(),
  )..getEventos(),
 ),
   ],
   child: MaterialApp(
    debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const EventoView(),
    ),
    );
  }
}
