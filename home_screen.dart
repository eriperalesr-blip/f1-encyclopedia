import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'current_season_screen.dart';
import 'drivers_screen.dart';
import 'circuits_screen.dart';
import 'seasons_screen.dart';
import 'regulations_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final _screens = const [
    CurrentSeasonScreen(),
    DriversScreen(),
    CircuitsScreen(),
    SeasonsScreen(),
    RegulationsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _screens[_index],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: 'En vivo'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Pilotos'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Circuitos'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Temporadas'),
          BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Reglamento'),
        ],
      ),
    );
  }
}
