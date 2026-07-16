import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:biompus/screens/home/home.dart';

Future<void> main() async {
  // Wajib untuk plugin seperti sqflite dan path_provider
  WidgetsFlutterBinding.ensureInitialized();

  // Pengaturan warna status bar dan navigation bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Color.fromRGBO(203, 160, 106, 1.0),
      statusBarColor: Color.fromRGBO(203, 160, 106, 1.0),
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BIOMPUS - Biodata Mahasiswa Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const Home(
        title: 'BIOMPUS - Biodata Mahasiswa Kampus',
      ),
    );
  }
}