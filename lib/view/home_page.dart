import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/home_screen.dart';
import 'package:jazz_clone/view/invite_screen.dart';
import 'package:jazz_clone/view/scanqr_screen.dart';
import 'package:jazz_clone/view/locator_screen.dart';
import 'package:jazz_clone/view/search_screen.dart.dart';

class HomeScreenPage extends StatefulWidget {
  const HomeScreenPage({super.key});

  @override
  State<HomeScreenPage> createState() => _HomeScreenPageState();
}

class _HomeScreenPageState extends State<HomeScreenPage> {
  int _selectedIndex = 0;
  static final List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    const LocatorScreen(),
    const ScanQRScreen(),
    const SearchScreen(),
    const InviteScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primWhiteColor,
      bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.location_on), label: "Locator"),
            BottomNavigationBarItem(
                icon: Icon(Icons.qr_code_scanner), label: "Scan QR"),
            BottomNavigationBarItem(
                icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_add), label: "Invite"),
          ],
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          unselectedItemColor: Colors.grey,
          selectedItemColor: darkblackColor,
          iconSize: 30,
          backgroundColor: const Color(0xFFFFFFFF),
          onTap: _onItemTapped,
          elevation: 0),
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
    );
  }
}
