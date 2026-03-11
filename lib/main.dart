import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:thai_hotline_app/view/splash_screen_ui.dart';


void main() {
  runApp(
    const FlutterhotlineApp(),
  );
}

class FlutterhotlineApp extends StatefulWidget {
  const FlutterhotlineApp({super.key});

  @override
  State<FlutterhotlineApp> createState() => _FlutterhotlineAppState();
}

class _FlutterhotlineAppState extends State<FlutterhotlineApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}