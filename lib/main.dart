import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/data/services/omdb_service.dart';

// [Sesi 3 · Data Layer]
// Di tahap ini belum ada UI pencarian. Tujuan kita: membuktikan data dari
// OMDb berhasil diambil dan diubah menjadi object Movie. Hasilnya dicetak
// ke terminal, jadi buka tab "Debug console" saat menjalankan aplikasi.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  final repository = MovieRepository(omdbService: OmdbService());

  try {
    final movies = await repository.fetchMovies('batman');
    for (final movie in movies) {
      debugPrint('${movie.title} (${movie.year})');
    }
  } catch (e) {
    debugPrint('Gagal mengambil data: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Sesi 3 · Data Layer')),
        body: const Center(
          child: Text('Hasil pencarian film dicetak di terminal.'),
        ),
      ),
    );
  }
}
