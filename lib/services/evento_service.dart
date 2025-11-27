// import 'dart:convert';
import 'dart:convert';

import 'package:eventos_siman_app/features/evento/data/models/evento.dart';
import 'package:http/http.dart' as http;

class EventoService{
  final http.Client _client;

  EventoService(this._client);

  
  Future<List<Evento>> getEventos() async {
    final url = Uri.parse('http://localhost:5136/api/Evento');
 
    try{
      final response = await _client.get(url);

      if(response.statusCode == 200){

        final Map<String, dynamic> data = jsonDecode(response.body);

        final List results = data['data'];

        return results.map((json) => Evento.fromJson(json)).toList();
      }else{
        throw Exception('Fallo al cargar Eventos. Codigo: ${response.statusCode}');
      }
    }
    catch(e) {
      throw Exception('Error de conexion o datos: ${e}');

    }
  }

  Future<Evento> getEventosById(int id) async {
    final url = Uri.parse('http://localhost:5136/api/Evento/$id');
 
    try{
      final response = await _client.get(url);

      if(response.statusCode == 200){

        final Map<String, dynamic> data = jsonDecode(response.body);

        final Evento results = Evento.fromJson(data['data']);

        return results;
      }else{
        throw Exception('Fallo al cargar Eventos. Codigo: ${response.statusCode}');
      }
    }
    catch(e) {
      throw Exception('Error de conexion o datos: ${e}');

    }
    }
}