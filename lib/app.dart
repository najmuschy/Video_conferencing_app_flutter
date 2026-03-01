import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:video_conference_app/routes.dart';
import 'package:video_conference_app/screens/login_screen.dart';
import 'package:video_conference_app/services/auth_service.dart';
import 'package:video_conference_app/widgets/bottom_navbar.dart';

class VideoConferenceApp extends StatelessWidget {
  const VideoConferenceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Video Conference App',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color.fromRGBO(2, 2, 22, 1.0),
          appBarTheme: AppBarThemeData(
            backgroundColor: Color.fromRGBO(2, 2, 22, 1.0),
          ),
          navigationBarTheme: NavigationBarThemeData(
              backgroundColor: Colors.black,
              indicatorColor: Colors.transparent,
              iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
                      (states) => IconThemeData(color : states.contains(WidgetState.selected)? Colors.white : Colors.grey)
              ),
              labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
                      (states) => TextStyle(fontSize: 12, color: states.contains(WidgetState.selected)? Colors.white : Colors.grey,
                    fontWeight: FontWeight.w400,
                  )
              )
          )
      ),
      onGenerateRoute: AppRoutes.routes,
      home: StreamBuilder(stream: AuthService().authChanges, builder: (context, snapshot){
        if(snapshot.connectionState== ConnectionState.waiting){
          return Scaffold(
            body:Center(child: CircularProgressIndicator(),),
          );
        }
        if(snapshot.hasData){
          return BottomNavBar();
        }
        return LoginScreen();
      })
    );
  }
}
