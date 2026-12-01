import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// ── [L3 · SERVICE] ───────────────────────────────────────────────
// Service = pintu keluar ke internet. Tugasnya HANYA memanggil API dan
// mengembalikan JSON mentah. Jangan taruh logic tampilan di sini.
class OmdbService {
  // Diambil dari file .env supaya API key tidak ditulis langsung di kode.
  final String apiKey = dotenv.env['API_KEY'] ?? '';
  final String baseUrl = dotenv.env['BASE_URL']!;

  // Pengaman: kalau key kosong, kasih pesan jelas (bukan error aneh).
  void _ensureApiKey() {
    if (apiKey.isEmpty) {
      throw Exception(
        'API_KEY belum diisi. Silakan isi API_KEY di file .env dengan API key OMDb yang valid.',
      );
    }
  }

  String _extractError(String body) {
    try {
      final data = json.decode(body);
      if (data is Map && data['Error'] != null) {
        return data['Error'].toString();
      }
    } catch (_) {}
    return 'Gagal koneksi ke server';
  }

  Future<List<dynamic>> getMovies(String query) async {
    _ensureApiKey();

    final response = await http.get(
      Uri.parse('$baseUrl?apikey=$apiKey&s=${Uri.encodeQueryComponent(query)}')
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      if (data['Response'] == "True") {
        return data['Search'];
      }

      final error = data['Error']?.toString() ?? 'Film tidak ditemukan';
      if (error.toLowerCase().contains('api key')) {
        throw Exception('API key OMDb tidak valid: $error');
      }
      return [];
    } else {
      throw Exception(_extractError(response.body));
    }
  }

  Future<Map<String, dynamic>> getMovieDetail(String imdbID) async {
    _ensureApiKey();

    final response = await http.get(
      Uri.parse('$baseUrl?apikey=$apiKey&i=$imdbID')
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      if (data['Response'] == "False") {
        throw Exception(data['Error']?.toString() ?? 'Detail film tidak ditemukan');
      }
      return data;
    } else {
      throw Exception(_extractError(response.body));
    }
  }
}
