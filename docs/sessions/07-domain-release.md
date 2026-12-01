# Sesi 7 — Domain Layer & Rilis

**Branch:** `step-7-domain-release`
**Durasi:** 90 menit
**Tujuan:** menambah logic "rekomendasi film" di lapisan domain, lalu menyiapkan
aplikasi untuk di-build/rilis.

---

## Konsep (15 menit)

### Domain layer = tempat logic bisnis
Kalau logic-nya lebih dari sekadar "ambil data" (misal: **cari film serupa
berdasarkan genre**), taruh di **usecase** supaya rapi dan bisa dipakai ulang.

```
View ──> ViewModel ──> Usecase ──> Repository ──> Service ──> API
                        (logic bisnis)
```

### Kenapa repot-repot?
Karena aturan bisnis (misal "jangan tampilkan film yang sama, dan harus ada
poster") jadi mudah diubah tanpa menyentuh UI.

### Rilis
- Ganti nama aplikasi, app id, dan ikon (`build_app`).
- `flutter build web` / `flutter build apk`.

---

## File yang dibahas

- `lib/domain/models/movie_detail_result_model.dart` — gabungan detail + rekomendasi.
- `lib/domain/usecases/movie_recommendations_usecase.dart` — logic rekomendasi.
- `lib/view_models/movie_detail_controller.dart` — pakai usecase.
- `lib/views/movie_detail_view.dart` — baris rekomendasi horizontal.
- (rilis) `flutter_launcher_icons.yaml`, `android/app/build.gradle.kts`,
  `web/manifest.json`.

## Langkah live coding

1. Buat `MovieDetailResult` (detail + list rekomendasi).
2. Buat `MovieRecommendationsUsecase.execute(imdbID)`:
   - ambil detail → dapat genre pertama,
   - cari film dengan genre itu,
   - saring: buang film yang sama & tanpa poster.
3. Ganti controller supaya memanggil **usecase**, bukan repository langsung.
4. Tampilkan list rekomendasi di detail.
5. Build: `flutter build web` lalu cek hasil di `build/web`.

## Tantangan

- Ubah aturan rekomendasi: batasi maksimal 10 film.
- Ganti ikon aplikasi dengan gambar sendiri.

## Definition of Done

- [ ] Halaman detail menampilkan "Film Serupa".
- [ ] Klik rekomendasi membuka detail film itu.
- [ ] `flutter build web` (atau apk) berhasil tanpa error.

## Error yang sering muncul

- Rekomendasi kosong → genre `N/A`, kasih fallback.
- Poster rekomendasi gagal → server gambar butuh CORS; lihat [CHEATSHEET](../CHEATSHEET.md).
