import 'dart:convert' as convert;
import 'package:api_movie/models/now_playing_response.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

// import 'package:http/http.dart' as http;
// import 'dart:convert' as convert;

class MovieProvider extends ChangeNotifier {
  static const String _dominio = 'api.themoviedb.org';
  static const String _segmentoNowPlaying = '/3/movie/now_playing';
  static const String _apiKey = '5999788a963ea326c8ceb13a398a73a1';

  bool isLoading = false;

  List<Movie> movies = [];

  MovieProvider() {
    getMoviesNowPlaying();
  }

  Future<Map<String, dynamic>> getDataFromTMDD(String segmento) async {
    final uri = Uri.https(_dominio, segmento, {'api_key': _apiKey});
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final responseMap =
            convert.jsonDecode(response.body) as Map<String, dynamic>;
        return responseMap;
      }
    } catch (e) {
      new Exception("Error al realizar la petición");
    }
    return Future.error("error");
  }

  getMoviesNowPlaying() async {
    try {
      // avisar que se estan cargando los datos
      isLoading = true;
      notifyListeners();

      final nowPlayingMap = await getDataFromTMDD(_segmentoNowPlaying);
      final nowPlaying = NowPlayingResponse.fromJson(nowPlayingMap);
      movies = nowPlaying.movies;

      //terminamos de cargar
      isLoading = false;
      notifyListeners();
    } catch (e) {
      print("Error en MovieProvider: $e");
    }
  }
}






























/*
  Future<Map<String, dynamic>> getData(String segmento) async {
    final url = Uri.https(_dominio, segmento, {'api_key': _apiKey});
    final response = await http.get(url);

    try {
      if (response.statusCode == 200) {
        final jsonResponse =
            convert.jsonDecode(response.body) as Map<String, dynamic>;
        return jsonResponse;
      }
    } catch (e) {
      throw Exception("Error al realizar la petición");
    }
    return Future.error("Error");
  }
  */

  /*final responseMap = await getData(_segmentoNowPlaying);
    print("Print DATES: ");
    print(responseMap['dates']);*/