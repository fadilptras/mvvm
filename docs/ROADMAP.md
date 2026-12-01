# Peta Umum — Urutan Membangun (Catatan General)

Ini **acuan tunggal** saat mengajar: urutan membangun aplikasi dari nol,
**untuk apa** tiap langkah, file mana yang disentuh, dan penanda `[Lx]` di kode.

Prinsipnya: **buat A dulu karena B butuh A**, baru lanjut B. Jadi kita tidak
pernah menulis sesuatu yang belum bisa dipakai.

> Semua penanda di kode berbentuk `// ── [L4 · VIEW] ──...`. Cari dengan kata
> `── [L` di editor (Ctrl+F), hasilnya akan sejajar dengan tabel di bawah.
>
> **Catatan branch:** branch `main` adalah versi **beranotasi lengkap** (semua
> penanda `[Lx]` ada di sini). Branch `step-1`…`step-7` adalah **checkpoint kode**
> untuk mengajar (masing-masing juga berisi folder `docs/`). Kalau ingin melihat
> kode dan penanda sekaligus, buka branch `main`.

---

## Urutan besar (ringkas)

```
L1 Setup → L2 Config/API → L3 Data (Model→Service→Repository)
        → L4 State + UI daftar → L5 Detail
        → L6 Tema & Animasi → L7 Domain & Rilis
```

---

## Tabel urutan langkah (A → L)

| # | Langkah | Untuk apa (kenapa duluan) | File | Penanda | Sesi |
|---|---|---|---|---|---|
| A | **Setup project** | Supaya aplikasi bisa jalan sama sekali | `lib/main.dart` | `L1 · ENTRY POINT` | [01](sessions/01-setup.md) |
| B | **Config & API key** | Supaya rahasia aman & bisa dibaca kode | `lib/main.dart`, `.env.example` | `L2 · CONFIG` | [02](sessions/02-config-api.md) |
| C | **Model** | Supaya bentuk data jelas sebelum diproses | `models/movie_model.dart`, `models/movie_detail_model.dart` | `L3 · MODEL` | [03](sessions/03-data-layer.md) |
| D | **Service** | Supaya bisa minta data mentah ke OMDb | `data/services/omdb_service.dart` | `L3 · SERVICE` | [03](sessions/03-data-layer.md) |
| E | **Repository** | Supaya JSON dirapikan jadi object (butuh Model) | `data/repositories/movie_repository.dart` | `L3 · REPOSITORY` | [03](sessions/03-data-layer.md) |
| F | **ViewModel (daftar)** | Supaya ada state loading/error/data (butuh Repository) | `view_models/movie_controller.dart` | `L4 · VIEWMODEL` | [04](sessions/04-state-ui.md) |
| G | **Routes + Binding** | Supaya controller tersedia & halaman bisa pindah | `routes/app_routes.dart`, `routes/app_pages.dart` | `L4 · ROUTES`, `L4 · APP PAGES / DI` | [04](sessions/04-state-ui.md) |
| H | **View daftar** | Supaya hasil pencarian tampil (butuh controller) | `views/movie_view.dart` | `L4 · VIEW` | [04](sessions/04-state-ui.md) |
| I | **Detail** | Supaya info lengkap film bisa dilihat (butuh daftar) | `view_models/movie_detail_controller.dart`, `views/movie_detail_view.dart`, `routes/*` | `L5 · VIEWMODEL DETAIL`, `L5 · VIEW DETAIL` | [05](sessions/05-navigation-detail.md) |
| J | **Tema & animasi** | Supaya pengalaman lebih enak (setelah fungsional beres) | `core/theme/app_theme.dart`, `view_models/theme_controller.dart`, `lib/main.dart`, `views/*` | `L6 · THEME`, `L6 · VIEWMODEL TEMA`, `L6 · ROOT APP` | [06](sessions/06-theme-animation.md) |
| K | **Domain / rekomendasi** | Logic bisnis "film serupa" (setelah detail jalan) | `domain/usecases/...`, `domain/models/...`, detail controller & view | `L7 · USECASE / DOMAIN LAYER`, `L7 · DOMAIN MODEL`, `L7 · REKOMENDASI` | [07](sessions/07-domain-release.md) |
| L | **Rilis** | Branding, ikon, build | `flutter_launcher_icons.yaml`, `android/`, `web/` | — (sesi 7) | [07](sessions/07-domain-release.md) |

---

## Penjelasan "kenapa urutannya begini"

- **Model dulu (C)** sebelum Service/Repository: kita harus tahu bentuk data
  yang diinginkan sebelum menulis kode pengambil/penyusunnya.
- **Service (D) sebelum Repository (E)**: Repository memakai Service, jadi
  Service harus ada dulu.
- **Repository (E) sebelum ViewModel (F)**: Controller butuh sumber data.
- **Controller (F) sebelum View (H)**: View hanya menampilkan state dari Controller.
- **Routes/Binding (G)** menjembatani Controller ↔ View, jadi dibuat setelah
  Controller ada dan sebelum View dipakai.
- **Detail (I)** setelah daftar: karena masuk ke detail berasal dari klik kartu.
- **Tema & animasi (J)** setelah fungsional: jangan mempercantik sebelum jalan.
- **Domain (K)** paling akhir karena ini penyempurnaan logic bisnis.
- **Rilis (L)** terakhir, setelah semua fitur stabil.

---

## Peta branch (saat menyusun branch)

| Level | Branch | Isi |
|---|---|---|
| L1 | `step-1-setup` | Project jalan |
| L2 | `step-2-config-api` | `.env` + API |
| L3 | `step-3-data-layer` | Model + Service + Repository |
| L4 | `step-4-state-ui` | Controller + Routes/Binding + View daftar |
| L5 | `step-5-navigation-detail` | Halaman detail |
| L6 | `step-6-theme-animation` | Tema + animasi |
| L7 | `step-7-domain-release` | Domain + rilis |

---

## Hubungan tiga lapis "notes"

Agar konsisten, tiap langkah muncul di **tiga tempat**:

1. **Catatan general** (file ini) — urutan & alasan.
2. **Komentar di kode** (`[Lx · NAMA]`) — penjelasan tepat di kodenya.
3. **Rundown sesi** (`docs/sessions/0X-*.md`) — langkah live coding + tantangan.

Kalau mengubah satu langkah, usahakan ketiganya ikut diperbarui supaya tetap
selaras.
