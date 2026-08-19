# personal_blog

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

<img width="2720" height="1520" alt="flutter_project_flow" src="https://github.com/user-attachments/assets/b2a12f69-794b-43ba-8605-5c1b9b65229b" />

Alurnya: main.dart panggil routes/ untuk tentuin halaman awal, routes/ yang buka modules/, dan tiap modules/ (home, article, dst) itu yang manfaatin services/, models/, dan widgets/ bareng-bareng.

1. pubspec.yaml

File konfigurasi project — nama app, versi, dan dependency (package luar yang dipakai). Di sini kita daftarin get (buat GetX) dan cupertino_icons. Setiap kali nambah package baru, ini file yang diedit, lalu jalankan flutter pub get.

2. lib/main.dart

Entry point — titik pertama app dijalankan (void main()). Isinya GetMaterialApp yang nyambungin tiga hal: tema (AppTheme.light), routing (AppPages.pages), dan halaman pertama yang dibuka (initialRoute: Routes.SPLASH).

Detail tiap folder
lib/models/
Isinya class buat definisiin bentuk data — PostModel di sini punya field title, content, author, dll. Fungsinya: pastiin data yang lewat di app itu terstruktur, bukan cuma Map<String, dynamic> mentah yang gampang typo key-nya.

lib/services/
Tempat logic komunikasi ke luar (API, database, local storage). ApiService sekarang isinya data dummy — ini yang nanti kamu ganti kalau mau konek ke API/Firebase beneran. Dipisah dari controller supaya kalau sumber data ganti, controller gak perlu diubah.

lib/modules/
Tiap fitur dapet foldernya sendiri, isinya 2 file dengan tanggung jawab beda:

xxx_controller.dart → otak: nyimpen state (pakai .obs), manggil service, ngatur logic
xxx_page.dart → wajah: cuma nampilin UI berdasarkan state dari controller, gak ada logic bisnis
Modul yang ada: splash (loading awal), home (list artikel), article (detail), bookmark, profile, settings.

lib/routes/

app_routes.dart → daftar nama rute sebagai konstanta (Routes.HOME), biar gak ada typo string /home berulang-ulang
app_pages.dart → daftar GetPage yang nyambungin nama rute ke halaman aslinya
lib/themes/
app_theme.dart — warna, font, style komponen didefinisiin sekali di sini, dipakai di seluruh app lewat AppTheme.light. Kalau mau ganti warna primary, cukup ubah satu tempat.

lib/widgets/
Widget yang dipakai lebih dari satu modul. PostCard misalnya dipakai di home dan bookmark — daripada nulis UI card yang sama dua kali, cukup import sekali di sini.






