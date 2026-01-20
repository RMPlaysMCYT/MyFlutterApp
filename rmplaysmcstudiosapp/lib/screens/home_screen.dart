import 'package:flutter/material.dart';
import 'package:rmcomfortzoneapp/screens/freedom_screen.dart';
import 'package:rmcomfortzoneapp/screens/product_screen.dart';
import 'package:rmcomfortzoneapp/screens/settings_screen.dart';
import 'package:rmcomfortzoneapp/screens/todo_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Track the current index
  int _selectedIndex = 0;

  // 2. Function to update the index
  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // 3. List of pages to display
  final List<Widget> _pages = [
    Container(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('Home Content Area'),
    ],)), // Replace with actual Home UI
    const ProductScreen(),
    const SettingsScreen(),
    const CounterPage(),
    const TodoListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 4. Display the page based on the index
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Highlights the current icon
        onTap: _navigateBottomBar,     // Changes the page when tapped
        type: BottomNavigationBarType.fixed, // Keeps labels visible
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Freedom',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Todo Lists',
          )
        ],
      ),
    );
  }
}