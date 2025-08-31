import 'package:flutter/material.dart';
import 'scores_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ScoresPage(),
    const Center(child: Text('أخبار')),
    const Center(child: Text('متابعة')),
    const Center(child: Text('المزيد')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_score),
            label: 'نتائج',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'أخبار',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'متابعة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'المزيد',
          ),
        ],
      ),
    );
  }
}