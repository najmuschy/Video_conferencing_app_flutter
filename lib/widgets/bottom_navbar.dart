import 'package:flutter/material.dart';
import 'package:video_conference_app/screens/meeting_screen.dart';
import 'package:video_conference_app/screens/meetings_history.dart';
import 'package:video_conference_app/services/auth_service.dart';
import 'package:video_conference_app/widgets/custom_button.dart';

import '../colors.dart';

class BottomNavBar extends StatefulWidget {
  static const String routeName = '/bottom-nav-bar';
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _screen = [
    MeetingScreen(),
    MeetingsHistory(),
    const Text('2'),
    CustomButton(text: 'Log Out', onPressed: () => AuthService().signOut()),
  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Meet & Chat'),
        centerTitle: true,
      ),
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: [
          buildNavigationDestination(label: 'Meet and Chat', icon:Icons.comment_bank, isSelected: _selectedIndex==0),
          buildNavigationDestination(label: 'Meetings', icon:Icons.lock_clock, isSelected: _selectedIndex==1),
          buildNavigationDestination(label: 'Contacts', icon:Icons.person_outline, isSelected: _selectedIndex==1),
          buildNavigationDestination(label: 'LogOut', icon:Icons.logout, isSelected: _selectedIndex==1),

        ],
      ),
    );
  }

  NavigationDestination buildNavigationDestination({
    required String label,
    IconData? icon,
    required bool isSelected,
    Widget? badge,
  }) => NavigationDestination(
    icon: Container(
        decoration: BoxDecoration(
            border: isSelected? Border(top: BorderSide(width: 4, color: Colors.white)):null
        ),
        child: badge ?? Icon(icon)),
    label: label,
  );
}
