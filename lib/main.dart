import 'package:flutter/material.dart';
import 'giris_ekrani.dart';

void main() {
  runApp(const RenasScarfApp());
}

class RenasScarfApp extends StatelessWidget {
  const RenasScarfApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RenasScarf',
      theme: ThemeData(
        // Tasarımdaki zeytin yeşili ve koyu tonları buraya tanımlıyoruz
        primaryColor: const Color(0xFF6B705C),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
        ),
      ),
      home: const GirisEkrani(), // Tasarımındaki 1. sayfa ile başlıyoruz
    );
  }
}
