# Sesi 5 — Navigasi & Halaman Detail

**Branch:** `step-5-navigation-detail`
**Durasi:** 75 menit
**Tujuan:** bisa pindah halaman sambil membawa data (`imdbID`) dan menampilkan
detail film.

---

## Konsep (15 menit)

### Route = alamat halaman
- `/` → halaman utama (pencarian)
- `/detail` → halaman detail

### Bawa "barang" antar halaman
Saat kartu film diklik, kita kirim `imdbID` sebagai **argumen**:

```dart
Get.toNamed(Routes.detail, arguments: movie.imdbID);
```

Di halaman tujuan, ambil lagi:

```dart
final imdbID = Get.arguments;
```

### Controller dengan parameter
`MovieDetailController.onInit()` otomatis jalan saat halaman dibuka. Di sinilah
kita ambil argumen lalu minta detail film ke repository.

---

## File yang dibahas

- `lib/routes/app_routes.dart` — konstanta `/` dan `/detail`.
- `lib/routes/app_pages.dart` — daftar `GetPage` + binding detail.
- `lib/view_models/movie_detail_controller.dart` — `onInit`, `loadData(id)`.
- `lib/views/movie_detail_view.dart` — tampilkan poster, judul, plot, dll.

## Langkah live coding

1. Tambah `GetPage` untuk `Routes.detail` di `AppPages`.
2. Di `MovieView`, pasang `onTap` pada kartu → `Get.toNamed(..., arguments: id)`.
3. Buat `MovieDetailController`, ambil `Get.arguments`, panggil repository.
4. Bangun `MovieDetailView` yang menampilkan data detail.

## Tantangan

- Tambah tombol "kembali" custom di detail (selain tombol bawaan AppBar).
- Tampilkan genre dan sutradara dengan ikon.

## Definition of Done

- [ ] Klik kartu film → halaman detail terbuka.
- [ ] Detail menampilkan judul, tahun, poster, plot.
- [ ] Tombol back kembali ke halaman pencarian tanpa error.

## Error yang sering muncul

- Detail kosong → `Get.arguments` tidak terkirim / tipe data salah.
- `null check operator used on a null value` → data detail belum siap tapi UI
  langsung akses. Cek `isLoading` dulu.
