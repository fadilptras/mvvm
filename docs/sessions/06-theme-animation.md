# Sesi 6 — Theme & Animasi

**Branch:** `step-6-theme-animation`
**Durasi:** 75 menit
**Tujuan:** aplikasi bisa ganti mode terang/gelap dan terasa lebih hidup dengan
animasi sederhana.

---

## Konsep (15 menit)

### Theme = "skin" aplikasi
Daripada menulis warna satu-satu di tiap widget, kita definisikan tema sekali di
`AppTheme.light` dan `AppTheme.dark`, lalu pasang di `GetMaterialApp`.

### Ganti tema pakai state
`ThemeController` menyimpan `isDarkMode` (`.obs`). Saat tombol ditekan:
```dart
Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
```

### Animasi tanpa ribet
- `TweenAnimationBuilder` — animasi otomatis dari 0 → 1 (fade/slide).
- `Hero` — gambar "terbang" dari grid ke halaman detail.

---

## File yang dibahas

- `lib/core/theme/app_theme.dart` — definisi light & dark.
- `lib/view_models/theme_controller.dart` — state tema.
- `lib/main.dart` — pasang `theme`, `darkTheme`, dan `initialBinding`.
- `lib/views/movie_view.dart` & `movie_detail_view.dart` — animasi + Hero.

## Langkah live coding

1. Buat `AppTheme.light` dan `AppTheme.dark`.
2. Pasang di `GetMaterialApp(theme: ..., darkTheme: ...)`.
3. Buat `ThemeController`, daftarkan di `initialBinding`.
4. Tambah tombol toggle di AppBar.
5. Bungkus kartu dengan `TweenAnimationBuilder` + `Hero`.

## Tantangan

- Ganti warna tema (misal `Colors.deepPurple` → `Colors.teal`).
- Tambah animasi slide pada teks plot di halaman detail.

## Definition of Done

- [ ] Tombol tema mengganti terang ↔ gelap.
- [ ] Kartu muncul dengan animasi fade/slide.
- [ ] Gambar Hero terbang mulus ke halaman detail.

## Error yang sering muncul

- Tema tidak berubah → `GetMaterialApp` belum diberi `darkTheme`/`theme`.
- Error Hero "multiple heroes share same tag" → tag harus unik (pakai `imdbID`).
