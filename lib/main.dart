import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/lottie_screen.dart';
import 'screens/rive_screen.dart';

void main() {
  runApp(const AstroApp());
}

class AstroApp extends StatelessWidget {
  const AstroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Astro Animations',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080B1A),
        textTheme: GoogleFonts.cormorantGaramondTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final _screens = const [LottieScreen(), RiveScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.08)),
          ),
          color: const Color(0xFF0D1025),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xFFD4AF37),
          unselectedItemColor: Colors.white30,
          selectedLabelStyle: GoogleFonts.cormorantGaramond(
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: GoogleFonts.cormorantGaramond(
            letterSpacing: 1.5,
          ),
          onTap: (i) => setState(() => _currentIndex = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.animation),
              label: 'LOTTIE',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.gamepad_outlined),
              label: 'RIVE',
            ),
          ],
        ),
      ),
    );
  }
}
