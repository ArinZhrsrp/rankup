import 'package:flutter/material.dart';
import 'package:rankup/modules/home/home_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();

  static final ValueNotifier<int> selectedTabNotifier = ValueNotifier<int>(0);
}

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = MainScreen.selectedTabNotifier.value;

  int taskTaskTabIndex = 0;

  @override
  void initState() {
    super.initState();
    MainScreen.selectedTabNotifier.addListener(() {
      setState(() {
        _selectedIndex = MainScreen.selectedTabNotifier.value;
      });
    });
  }

  void _onNavTapped(int index) {
    if (_selectedIndex != index) {
      // Reset task tab index only if switching to another tab
      if (index != 1) taskTaskTabIndex = 0;
      MainScreen.selectedTabNotifier.value = index;
    }
  }

  static const List<String> _titles = [
    'Dashboard',
    'Tasks',
    'Rewards',
    'Profile'
  ];

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return const HomeView();
      case 1:
        return const HomeView();
      case 2:
        return const HomeView();
      case 3:
        return const HomeView();
      default:
        return const HomeView();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        shape: Border.all(color: Colors.grey.shade300),
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: false,
      ),
      body: _buildPage(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey[600],
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_rounded),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.redeem_rounded),
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
