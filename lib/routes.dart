import 'package:flutter/material.dart';
import 'package:video_conference_app/screens/meeting_screen.dart';
import 'package:video_conference_app/screens/login_screen.dart';
import 'package:video_conference_app/screens/video_call_screen.dart';
import 'package:video_conference_app/widgets/bottom_navbar.dart';

class AppRoutes {
  static Route<dynamic> routes(RouteSettings settings) {
    late final Widget screenWidget;

    switch (settings.name) {
      case LoginScreen.routeName:
        screenWidget = LoginScreen();
      case MeetingScreen.routeName:
        screenWidget = MeetingScreen();
      case BottomNavBar.routeName:
        screenWidget = BottomNavBar();
      case VideoCallScreen.routeName:
        screenWidget = VideoCallScreen();
        break;
      default:
        screenWidget = Scaffold(body: Center(child: Text('No such route')));
    }

    return MaterialPageRoute(builder: (context) => screenWidget);
  }
}
