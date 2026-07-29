import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/farms_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/tips_screen.dart';
import 'screens/settings_screen.dart';
import 'package:provider/provider.dart';
import 'providers/farm_provider.dart';
import 'providers/language_provider.dart';
import 'app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FarmProvider()..loadFarms()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()..loadLanguage()),
      ],
      child: const FarmMateApp(),
    ),
  );
}

class FarmMateApp extends StatelessWidget {
  const FarmMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  title: 'FarmMate',
  debugShowCheckedModeBanner: false,
  theme: AppTheme.theme,
  home: const MainNavigation(),
);
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FarmsScreen(),
    WeatherScreen(),
    TipsScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.agriculture),
            label: 'Farms',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: 'Weather',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: 'Tips',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}