import 'package:flutter/material.dart';

import 'models/mata_kuliah.dart';
import 'screens/main_screen.dart';
import 'screens/detail_mata_kuliah_screen.dart';
import 'screens/form_tugas_screen.dart';

class AppRoutes {
  static const home = '/';
  static const detail = '/matkul';
  static const formTugas = '/matkul/tugas-baru';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const MainScreen(),
        );

      case detail:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMataKuliahScreen(mk: args),
          );
        }
        return _halamanError('Argumen halaman detail harus berupa MataKuliah.');

      case formTugas:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute<Map<String, String>>(
            settings: settings,
            builder: (_) => FormTugasScreen(mk: args),
          );
        }
        return _halamanError('Argumen form tugas harus berupa MataKuliah.');

      default:
        return _halamanError('Halaman ${settings.name} tidak ditemukan.');
    }
  }

  static Route<dynamic> _halamanError(String pesan) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Terjadi Kesalahan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(pesan, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
