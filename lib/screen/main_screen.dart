import 'package:evshow/screen/kuis_screen.dart';
import 'package:evshow/screen/materi_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import 'home_screen.dart';
import 'kuliner_screen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomePage(),
    KulinerScreen(),
    MateriScreen(),
    KuisScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GreenGradientBg(
        child: Column(
          children: [
            const EvShowAppBar(),
            Expanded(
              child: _screens[_currentIndex],
            ),
          ],
        ),
      ),
      bottomNavigationBar: EvShowBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
