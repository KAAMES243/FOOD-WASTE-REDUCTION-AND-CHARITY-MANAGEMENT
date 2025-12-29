import 'package:flutter/material.dart';
import 'responsive/desktop_body.dart';
import 'responsive/tablet_body.dart';
import 'responsive/mobile_body.dart';
import 'responsive/responsive_layout.dart';
import 'login_page.dart'; // Import the login_page.dart file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      // Set initialRoute to point to the login page
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(), // Define the route for the login page
        '/home': (context) => ResponsiveLayout(
          mobileBody: const MobileScaffold(),
          tabletBody: const TabletScaffold(),
          desktopBody: const DesktopScaffold(),
        ), // Define the route for the home page with ResponsiveLayout
      },
    );
  }
}
