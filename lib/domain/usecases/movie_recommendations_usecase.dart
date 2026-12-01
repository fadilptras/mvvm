import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/domain/models/movie_detail_result_model.dart';

// ── [L7 · USECASE / DOMAIN LAYER] ────────────────────────────────
// Tempat "logic bisnis": aturan yang lebih rumit dari sekadar ambil data.
// Di sini: cari film serupa berdasarkan genre pertama film yang dibuka.
// Dipisah dari ViewModel supaya UI tetap bersih dan aturan mudah diubah.
class MovieRecommendationsUsecase {
  final MovieRepository repository;

  MovieRecommendationsUsecase({ required this.repository });

  Future<MovieDetailResult> execute(String imdbID) async {
    // 1) Ambil detail film yang diklik.
    final detail = await repository.getMovieDetail(imdbID);

    // 2) Ambil genre pertama (misal "Action, Adventure" -> "Action").
    String firstGenre = "movie";
    if (detail.genre != "N/A" && detail.genre.isNotEmpty) {
      firstGenre = detail.genre.split(',')[0].trim();
    }

    // 3) Cari film lain dengan genre yang sama.
    final searchResult = await repository.fetchMovies(firstGenre);

    // 4) Saring: buang film yang sama & film tanpa poster.
    final recommendations = searchResult.where((movie) {
      final isDifferentMovie = movie.imdbID != detail.imdbID;
      final hasPoster = movie.poster != "N/A" && movie.poster.isNotEmpty;
      return isDifferentMovie && hasPoster;
    }).toList();

    return MovieDetailResult(
      movieDetail: detail,
      movieRecommendations: recommendations,
    );
  }
}
