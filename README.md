## Fitur

- Input nama dan teks untuk pengecekan palindrome.
- Dialog hasil pengecekan palindrome.
- Navigasi antar 3 layar menggunakan GetX.
- Penyimpanan nama pengguna dan user terpilih secara global dengan state management GetX.
- Daftar user dari API ReqRes dengan infinite scroll dan pull-to-refresh.

## Tech Stack

- Flutter
- GetX
- HTTP

## Prasyarat

- Flutter SDK 3.9.x atau yang kompatibel
- Dart SDK bawaan Flutter
- Android Studio, VS Code, atau editor lain yang mendukung Flutter

## Cara Menjalankan

1. Install dependency.

```bash
flutter pub get
```

2. Jalankan aplikasi.

```bash
flutter run
```

3. Jika ingin menjalankan di device tertentu, gunakan flag `-d`.

```bash
flutter run -d chrome
flutter run -d android
```

## Cara Kerja Aplikasi

1. Layar pertama menerima nama dan teks palindrome.
2. Tombol `CHECK` menampilkan hasil apakah teks merupakan palindrome.
3. Tombol `NEXT` menyimpan nama lalu pindah ke layar kedua.
4. Layar kedua menampilkan nama pengguna dan nama user yang dipilih.
5. Tombol `Choose a User` membuka layar ketiga.
6. Layar ketiga memuat data user dari API, mendukung refresh, dan memuat data berikutnya saat scroll mendekati bawah.

## Struktur Proyek

```text
lib/
	main.dart
	app/
		app.dart
		bindings/
		controllers/
		data/
		routes/
		ui/
test/
web/
android/
windows/
```

## API

Aplikasi mengambil data user dari endpoint ReqRes:

```text
https://reqres.in/api/users
```

## Testing

Jalankan test Flutter dengan:

```bash
flutter test
```

## Catatan

- Aplikasi ini menggunakan `GetMaterialApp` sebagai root.
- Routing didefinisikan di `lib/app/routes`.
- State global utama berada di controller GetX.
