import 'package:flutter/material.dart';

import 'beranda_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const BerandaScreen(),
          ProfileScreen(
            onExit: () {
              setState(() {
                _selectedIndex = 0;
              });
            },
          ),
        ],
      ),

      bottomNavigationBar: _selectedIndex == 0
          ? NavigationBar(
              backgroundColor: const Color(0xFF06152B),
              indicatorColor: const Color(0xFF173B68),
              selectedIndex: _selectedIndex,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },

              labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
                states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  );
                }

                return const TextStyle(color: Colors.white70, fontSize: 12);
              }),

              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.home, color: Colors.white),
                  label: 'Beranda',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline, color: Colors.white70),
                  selectedIcon: Icon(Icons.person, color: Colors.white),
                  label: 'Profil',
                ),
              ],
            )
          // Navigasi khusus ketika berada di Profil
          : Container(
              height: 80,
              color: const Color(0xFF06152B),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF173B68),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.person, color: Colors.white, size: 24),
                      SizedBox(height: 3),
                      Text(
                        'Profil',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
