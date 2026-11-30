# FilmKu

Aplikasi Flutter sederhana untuk tugas **List & Grid View**: menampilkan daftar film dan dapat berpindah tampilan antara mode **list** dan **grid/katalog**.

## Fitur

- Satu halaman dengan toggle tampilan **List / Grid** di AppBar.
- Mode **List**: poster kecil, judul, genre, tahun, dan rating.
- Mode **Grid**: 4 kolom persegi bergaya katalog, judul & tahun overlay di atas poster, badge rating.
- Data film dummy lokal (8 judul) tanpa API/internet.
- Poster memakai `Image.asset`; gambar belum ada otomatis ditampilkan sebagai gradien + ikon.

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Struktur Proyek

```
lib/
├── main.dart                  # MaterialApp + tema
├── models/movie.dart          # Model data film
├── data/dummy_movies.dart     # Daftar film dummy
├── screens/home_screen.dart   # Halaman utama + toggle list/grid
└── widgets/
    ├── movie_list_tile.dart   # Item mode list
    ├── movie_grid_card.dart   # Item mode grid (katalog)
    └── poster_image.dart      # Poster + fallback gradien
assets/images/                 # Poster (placeholder 600x600)
test/widget_test.dart          # Smoke test toggle list/grid
```

## Mengganti Poster

Setiap film punya properti `posterPath` di `lib/data/dummy_movies.dart`,
mis. `assets/images/interstellar.jpg`. Simpan gambar dengan nama yang sama di folder `assets/images/` (resolusi disarankan minimal 600x600) lalu jalankan `flutter run` ulang. Gambar dipotong dengan `BoxFit.cover`, jadi rasio tidak akan pecah/distorsi.

## Demo

Jalankan `flutter run`, lalu ketuk ikon grid/list di pojok kanan AppBar untuk berpindah tampilan.
