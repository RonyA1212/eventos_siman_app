// import 'dart:convert';
import 'dart:convert';

import 'package:eventos_siman_app/features/categoria/data/models/categoria.dart';
import 'package:http/http.dart' as http;

class CategoriaService{
  final http.Client _client;

  CategoriaService(this._client);

  
  Future<List<Categoria>> getCategorias() async {
    final url = Uri.parse('http://localhost:5136/api/Categoria');
 
    try{
      final response = await _client.get(url);

      if(response.statusCode == 200){

        final Map<String, dynamic> data = jsonDecode(response.body);

        final List results = data['data'];

        return results.map((json) => Categoria.fromJson(json)).toList();
      }else{
        throw Exception('Fallo al cargar categorias. Codigo: ${response.statusCode}');
      }
    }
    catch(e) {
      throw Exception('Error de conexion o datos: ${e}');

    }
  }
}