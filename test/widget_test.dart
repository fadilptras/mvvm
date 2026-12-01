import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mvvm/models/movie_model.dart';

void main() {
  test('Movie.fromJson memetakan data dengan benar', () {
    final movie = Movie.fromJson({
      'Title': 'Inception',
      'Year': '2010',
      'Poster': 'https://example.com/poster.jpg',
      'imdbID': 'tt1375666',
    });

    expect(movie.title, 'Inception');
    expect(movie.year, '2010');
    expect(movie.poster, 'https://example.com/poster.jpg');
    expect(movie.imdbID, 'tt1375666');
  });
}
