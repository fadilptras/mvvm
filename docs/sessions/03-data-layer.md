# Sesi 3 — Data Layer (Model, Service, Repository)

**Branch:** `step-3-data-layer`
**Durasi:** 75–90 menit
**Tujuan:** bisa mengambil data dari OMDb dan mengubah JSON jadi object Dart.

---

## Konsep (15 menit)

Data dari internet datang sebagai **JSON** (teks), bukan object Dart. Perjalanan
datanya:

```
API OMDb ──> Service ──> Repository ──> Model ──> (dipakai ViewModel)
 (JSON)      (http)      (rapikan)      (bentuk)
```

- **Service** = pintu ke internet. Tugasnya cuma ambil JSON mentah.
- **Repository** = penerjemah. Ubah JSON jadi object yang rapi.
- **Model** = cetakan data (`Movie`, `MovieDetail`).

Kenapa dipisah? Supaya kalau nanti ganti sumber data (misal dari database),
yang diubah cuma Service/Repository — View nggak ikut dirombak.

---

## File yang dibahas

- `lib/models/movie_model.dart` — `Movie.fromJson()`
- `lib/models/movie_detail_model.dart` — `MovieDetail.fromJson()`
- `lib/data/services/omdb_service.dart` — `http.get(...)`
- `lib/data/repositories/movie_repository.dart` — jembatan service ↔ model

## Langkah live coding

1. Buat `Movie` dengan field `title, year, poster, imdbID`.
2. Tulis `factory Movie.fromJson(...)` untuk memetakan key JSON (`Title`, `Year`, ...).
3. Buat `OmdbService.getMovies(query)` yang memanggil:
   ```
   $baseUrl?apikey=$apiKey&s=$query
   ```
4. Buat `MovieRepository.fetchMovies()` yang memanggil service lalu
   `rawData.map((json) => Movie.fromJson(json)).toList()`.
5. Buktikan dengan `print` daftar judul film.

## Tantangan

- Tambah field baru ke `Movie` (misal `type`), ambil dari JSON OMDb.
- Uji pencarian dengan query lain: `avengers`, `spiderman`.

## Definition of Done

- [ ] Pencarian mengembalikan list `Movie`.
- [ ] `print` menampilkan judul film.
- [ ] Mahasiswa bisa menjelaskan beda **Service** dan **Repository**.

## Error yang sering muncul

- `Gagal koneksi ke server` → biasanya API key kosong/salah (cek Sesi 2).
- `type 'Null' is not a subtype of type 'String'` → ada key JSON yang tidak
  ada, pakai `??` untuk nilai default.
