# Panduan Mengajar Flutter MVVM (Movie App)

Halo! Repo ini dipakai sebagai bahan ajar **bertahap**. Ide besarnya simpel:

> **Satu aplikasi, dinaikkan levelnya sedikit-sedikit. Tiap level = satu branch.**

Jadi mahasiswa nggak pernah "mulai dari nol" tiap pertemuan. Mereka selalu pegang
aplikasi yang **jalan**, lalu kita tambah satu bagian baru. Yang ketinggalan pun
tinggal `git checkout` level sebelumnya, nggak macet.

---

## Cara pakai repo ini saat mengajar

1. **Awal sesi**, mahasiswa pindah ke level hari itu:
   ```bash
   git checkout step-4-state-ui
   flutter pub get
   flutter run -d chrome
   ```
2. **Tunjukkan apa yang baru** dibanding sesi lalu:
   ```bash
   git diff --stat step-3-data-layer..step-4-state-ui
   ```
3. **Live coding** cuma di file yang muncul di diff itu. Sisanya biarkan.
4. **Akhir sesi**, mereka commit/tag versi mereka sendiri (latihan Git sekaligus).
5. **Yang tertinggal** checkout level sebelumnya, lalu ikut dari situ.

> Tips: kalau lagi ngejelasin, kalimat sakti-nya adalah
> "sebelumnya aplikasinya begini, hari ini kita ubah **bagian ini saja**."

---

## Tangga level

| Level | Branch | Fokus | Sesi |
|---|---|---|---|
| 1 | `step-1-setup` | Project jalan, kenalan struktur & MVVM | [01](sessions/01-setup.md) |
| 2 | `step-2-config-api` | `.env`, API key, panggil OMDb | [02](sessions/02-config-api.md) |
| 3 | `step-3-data-layer` | Model, Service, Repository | [03](sessions/03-data-layer.md) |
| 4 | `step-4-state-ui` | GetX state, grid, search | [04](sessions/04-state-ui.md) |
| 5 | `step-5-navigation-detail` | Route, argumen, halaman detail | [05](sessions/05-navigation-detail.md) |
| 6 | `step-6-theme-animation` | Dark mode, Hero, animasi | [06](sessions/06-theme-animation.md) |
| 7 | `step-7-domain-release` | Domain layer, rekomendasi, rilis | [07](sessions/07-domain-release.md) |

Branch `trial` adalah **versi implementasi awal** (lebih lama). Anggap sebagai
"jawaban alternatif" buat dibandingkan, bukan target akhir.

---

## Alur satu sesi (60–90 menit)

| Durasi | Bagian | Isi |
|---|---|---|
| 5' | Review | Kilas balik sesi lalu + tanya jawab cepat |
| 10' | Konsep | **Satu** konsep saja, mulai dari masalahnya |
| 20' | Live coding | Kamu yang ngetik, mahasiswa nonton + nanya |
| 20' | Guided | Mahasiswa ikut ngetik bareng |
| 15' | Tantangan | Tugas kecil, dikerjakan sendiri |
| 10' | Penutup | Recap + exit ticket |

Aturan penting: **jangan menjelaskan lebih dari satu konsep baru sekaligus.**
Kalau ada 3 hal baru, pecah jadi 3 sesi kecil.

---

## Yang perlu disiapkan sebelum kelas

- Semua mahasiswa sudah `flutter doctor` hijau dan bisa `flutter run`.
- API key OMDb gratis sudah didaftarkan (lihat [CHEATSHEET](CHEATSHEET.md)).
- File `.env` sudah dibuat (copy dari `.env.example`).

> **PENTING:** file `.env` isinya API key rahasia. **Jangan pernah di-commit.**
> Yang di-commit cuma `.env.example`. Sudah diatur di `.gitignore`, jangan diubah.

---

## Isi folder `docs/`

- [`TEACHING.md`](TEACHING.md) — kamu sedang di sini.
- [`ROADMAP.md`](ROADMAP.md) — **catatan general**: urutan membangun (A→L) + untuk apa tiap langkah.
- [`sessions/`](sessions/) — rundown tiap sesi.
- [`CHEATSHEET.md`](CHEATSHEET.md) — error umum & cara cepat beresinnya.
- [`GLOSSARY.md`](GLOSSARY.md) — kamus istilah (MVVM, repository, obs, dll).
- [`reference/`](reference/) — potongan kode referensi dari tutorial.
