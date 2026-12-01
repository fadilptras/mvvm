import 'package:flutter_dotenv/flutter_dotenv.dart';

// ── [L3 · MODEL] ─────────────────────────────────────────────────
// Model = "cetakan" data. Bentuknya mengikuti yang kita butuhkan,
// bukan mentah-mentah JSON. Inilah yang dipakai ViewModel & View.
class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    required this.imdbID,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? 'No Title',
      year: json['Year'] ?? 'N/A',
      // Kalau poster tidak ada ("N/A"), pakai gambar placeholder dari .env.
      poster: (json['Poster'] != null && json['Poster'] != 'N/A')
        ? json['Poster']
        : dotenv.env['DUMMY_POSTER_URL'],
      imdbID: json['imdbID'] ?? '',
    );
  }
}