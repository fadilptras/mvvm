import 'package:flutter_mvvm/models/movie_detail_model.dart';
import 'package:flutter_mvvm/models/movie_model.dart';
import 'package:flutter_mvvm/data/services/omdb_service.dart';

// ── [L3 · REPOSITORY] ────────────────────────────────────────────
// Repository = "penerjemah". Ambil JSON mentah dari Service, lalu ubah
// jadi object Model. ViewModel cukup bicara ke Repository, tidak peduli
// datanya dari internet, database, atau tiruan (mock).
class MovieRepository {
  final OmdbService _omdbService;

  MovieRepository ({required OmdbService omdbService}) : _omdbService = omdbService;

  Future<List<Movie>> fetchMovies(String query) async {
    try {
      final rawData = await _omdbService.getMovies(query);

      return rawData.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<MovieDetail> getMovieDetail(String id) async {
    try {
      final json = await _omdbService.getMovieDetail(id);

      return MovieDetail.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
