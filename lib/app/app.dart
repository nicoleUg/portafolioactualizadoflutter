import 'package:flutter/material.dart';
import '../presentation/screens/home_screen.dart'; 

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portafolio - Nicole Ugarte',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E), 
          secondary: const Color(0xFFE91E63), 
          brightness: Brightness.light, 
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}