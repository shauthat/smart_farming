import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_farming/blocs/profile/profile_bloc.dart';
import 'package:smart_farming/constants.dart';
import 'package:smart_farming/ui/home/home_page.dart';
import 'package:smart_farming/ui/log/log_page.dart';
import 'package:smart_farming/ui/profile/profile_page.dart';

class MainPage extends StatefulWidget {
  final int selectedBottomNavbarIndex;
  const MainPage({
    super.key,
    this.selectedBottomNavbarIndex = 0,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late int _selectedBottomNavbarIndex;

  @override
  void initState() {
    super.initState();
    _selectedBottomNavbarIndex = widget.selectedBottomNavbarIndex;

    context.read<ProfileBloc>().add(const ProfileEvent.viewProfile());
  }

  @override
  void dispose() {
    super.dispose();
  }

  static const List<Widget> _listPage = <Widget>[
    HomePage(),
    LogPage(),
    ProfilePage(),
  ];

  static final List<AppBar> _appBarOptions = <AppBar>[
    AppBar(
      title: const Text(kAppName),
      titleTextStyle: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      backgroundColor: Colors.blue[200],
    ),
    AppBar(
      title: const Text('Log'),
      titleTextStyle: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      backgroundColor: Colors.blue[200],
    ),
    AppBar(
      title: const Text('Profil'),
      titleTextStyle: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      backgroundColor: Colors.blue[200],
    ),
  ];

  void _onBottomNavigationBarItemTapped(int index) {
    setState(() {
      _selectedBottomNavbarIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBarOptions.elementAt(_selectedBottomNavbarIndex),
      body: _listPage.elementAt(_selectedBottomNavbarIndex),
      backgroundColor: Colors.grey.shade100,
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Log',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
        currentIndex: _selectedBottomNavbarIndex,
        selectedItemColor: Colors.blue,
        backgroundColor: Colors.white,
        onTap: _onBottomNavigationBarItemTapped,
      ),
    );
  }
}
