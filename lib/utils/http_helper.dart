import 'package:exam_upc_u202413142/models/product.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class HttpHelper{
  final String urlBase = 'https://dummyjson.com/products';

  //Obtencion de los datos mediante API
  Future<List<Product>> getProducts()async{
    final http.Response result = await http.get(Uri.parse(urlBase));

    if(result.statusCode == HttpStatus.ok){
      final Map<String,dynamic> jsonReponse = json.decode(result.body) as Map<String,dynamic>;
      //Como esta dentro de products
      final List<dynamic> productMap = (jsonReponse['products'] as List<dynamic>);

      return productMap.map((item) => Product.fromJson(item as Map<String,dynamic>)).toList();
    } else{
      throw Exception('Failed to load products (${result.statusCode})');
    }
  }


  //Esto es lo nuevo que hay
  //Usado para el filtrado de datos de la API ojo aqui es donde se pone
  //restricciones se podria decir en lo que es el link de la url de la API store
  // Declara un método asíncrono llamado searchProducts que recibe un texto de búsqueda (query) y devuelve un Future con una lista de Product.
  Future<List<Product>> searchProducts(String query) async {
    // .trim() quita espacios en blanco al inicio y al final del texto (por ejemplo "  phone  " -> "phone") y guarda el resultado en cleanQuery.
    final String cleanQuery = query.trim();
    // Si después de quitar espacios el texto quedó vacío (""), no hace falta filtrar en /search.
    if (cleanQuery.isEmpty) {
      // Devuelve directamente todos los productos llamando a getProducts().
      return getProducts();
    }

    // Uri es el tipo de Dart que representa una dirección web/URL estructurada y válida.
    // Uri.parse(...) convierte ese String en un objeto Uri, y Uri.encodeComponent(cleanQuery) codifica caracteres especiales o espacios para que no rompan la URL.
    final Uri uri = Uri.parse('$urlBase/search?q=${Uri.encodeComponent(cleanQuery)}');
    // Envía la petición HTTP GET de forma asíncrona hacia la URL de búsqueda y espera (await) la respuesta del servidor.
    final http.Response result = await http.get(uri);

    // Verifica si el servidor respondió con código 200 (HttpStatus.ok).
    if (result.statusCode == HttpStatus.ok) {
      // Convierte el texto JSON de la respuesta (result.body) en un Map de Dart con claves String y valores dynamic.
      final Map<String, dynamic> jsonResponse =
      json.decode(result.body) as Map<String, dynamic>;
      // Extrae la lista que viene bajo la clave 'products' como List<dynamic>?; si es null, usa una lista vacía [] como respaldo.
      final List<dynamic> productMap = (jsonResponse['products'] as List<dynamic>?) ?? [];

      // Recorre cada elemento de productMap, lo trata como Map<String, dynamic>, lo convierte a Product con Product.fromJson y arma una List<Product>.
      return productMap
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      // Si el código de estado no fue 200, lanza una excepción indicando el error y el código HTTP.
      throw Exception('Failed to search products (${result.statusCode})');
    }
  }
}