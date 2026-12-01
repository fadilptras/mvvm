# Sesi 4 — State & UI (GetX: obs, Obx, Grid, Search)

**Branch:** `step-4-state-ui`
**Durasi:** 90 menit
**Tujuan:** data dari Sesi 3 bisa tampil di layar dan ikut berubah otomatis
saat state berubah (loading / error / data).

---

## Konsep (15 menit)

### State itu "kondisi sekarang"
Layar bisa berada di 3 kondisi:

1. **Loading** — sedang ambil data → tampilkan spinner.
2. **Error** — gagal → tampilkan pesan.
3. **Data** — berhasil → tampilkan grid film.

### Kenapa GetX?
Dengan GetX, state cukup ditandai `.obs`. Kalau nilainya berubah, bagian UI yang
dibungkus `Obx(...)` otomatis di-update. Nggak perlu `setState` manual.

```dart
var isLoading = false.obs;      // state
isLoading.value = true;         // ubah
Obx(() => isLoading.value ? ... : ...);  // UI ikut berubah
```

### Dependency Injection (binding)
`GetPage(... binding: ...)` menyiapkan object (Service, Repository, Controller)
otomatis saat halaman dibuka. Jadi View tinggal `GetView<MovieController>`.

---

## File yang dibahas

- `lib/view_models/movie_controller.dart` — `movieList`, `isLoading`, `errorMessage`.
- `lib/routes/app_routes.dart` & `lib/routes/app_pages.dart` — daftar halaman + binding.
- `lib/views/movie_view.dart` — `TextField`, `Obx`, `GridView.builder`.

## Langkah live coding

1. Buat `MovieController` dengan 3 state `.obs`.
2. Tulis `searchMovies(query)` dengan blok `try/catch/finally`.
3. Daftarkan di `AppPages` lewat `BindingsBuilder` + `Get.lazyPut`.
4. Di `MovieView`, buat kotak pencarian dan tombol cari.
5. Bungkus hasil dengan `Obx` lalu render `GridView.builder`.

## Tantangan

- Ganti teks saat data kosong jadi lebih ramah (misal "Film tidak ditemukan 😢").
- Tambah jeda spinner minimal biar animasi loading kelihatan.

## Definition of Done

- [ ] Ketik judul film → grid poster muncul.
- [ ] Saat loading muncul spinner.
- [ ] Pencarian ngawur menampilkan pesan error/kosong, bukan crash.

## Error yang sering muncul

- Layar tidak update setelah data berubah → lupa bungkus dengan `Obx`.
- `controller not found` → binding belum didaftarkan di `AppPages`.
