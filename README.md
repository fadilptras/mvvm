# Flutter MVVM — Movie Database

Aplikasi pencarian film sederhana untuk **belajar arsitektur MVVM** dengan
Flutter, GetX, dan API OMDb. Cocok dipakai sebagai bahan ajar bertahap.

Fitur:
- Cari film dari OMDb (judul, tahun, poster)
- Halaman detail film (plot, genre, sutradara)
- Rekomendasi "Film Serupa" berbasis genre (domain layer / usecase)
- Mode terang & gelap
- Animasi daftar dan transisi gambar (Hero)

---

## Mulai cepat

1. **Install dependency**
   ```bash
   flutter pub get
   ```
2. **Siapkan file `.env`** (copy dari contoh), lalu isi API key OMDb:
   ```bash
   copy .env.example .env
   ```
   ```env
   API_KEY=xxxxxxxx
   BASE_URL=https://www.omdbapi.com/
   DUMMY_POSTER_URL=https://dummyjson.com/image/300x450?text=NO+IMAGE
   ```
   API key gratis: https://www.omdbapi.com/apikey.aspx
3. **Jalankan**
   ```bash
   flutter run -d chrome
   ```

> **Penting:** `.env` berisi rahasia dan **tidak boleh di-commit** (sudah masuk
> `.gitignore`). Yang di-commit hanya `.env.example`.
>
> Setelah mengubah `.env`, **restart** aplikasi (bukan hot reload).

---

## Struktur singkat

```
lib/
  core/theme/        # tema terang & gelap
  data/
    services/        # panggil API (JSON mentah)
    repositories/    # ubah JSON -> Model
  domain/            # usecase + model gabungan (logic bisnis)
  models/            # cetakan data
  view_models/       # state + logic tampilan (GetX)
  views/             # tampilan (widget)
  routes/            # daftar halaman + binding
```

Alur data:

```
View → ViewModel → (Usecase) → Repository → Service → API
```

---

## Dokumentasi (untuk mengajar)

- [Peta umum / urutan membangun (A → L)](docs/ROADMAP.md)
- [Panduan mengajar & tangga level](docs/TEACHING.md)
- [Cheat sheet error umum](docs/CHEATSHEET.md)
- [Kamus istilah](docs/GLOSSARY.md)
- [Rundown tiap sesi](docs/sessions/)

Repo ini dirancang dipakai per-tahap: `step-1-setup` → `step-2-config-api` →
`step-3-data-layer` → `step-4-state-ui` → `step-5-navigation-detail` →
`step-6-theme-animation` → `step-7-domain-release`.

---

## Perintah berguna

```bash
flutter analyze      # cek error/warning
flutter build web    # build web
flutter build apk    # build android
```
