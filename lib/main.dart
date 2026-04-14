// lib/main.dart

// Deskripsi: Titik awal aplikasi.
// Mengatur MaterialApp dan rute ke HomePage sebagai halaman utama.

// (Titik Masuk Aplikasi)

import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';

// Fungsi utama untuk menjalankan aplikasi Flutter.
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // WAJIB sebelum panggil Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp()); // ganti dengan widget utama Anda
}

// Kelas utama aplikasi yang mendefinisikan tema dan halaman awal.
class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    // Fungsi build untuk membangun tampilan aplikasi.
    return MaterialApp(
      title: 'Meeting 5: Form & Navigation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      // Mengecek apakah user sudah login atau belum
      initialRoute: _auth.isUserLoggedIn() ? '/home' : '/login',

      routes: {
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),

        // Jika ingin pakai HomePage lama:
        // '/old_home': (context) => const HomePage(),
      },
    );
  }
}