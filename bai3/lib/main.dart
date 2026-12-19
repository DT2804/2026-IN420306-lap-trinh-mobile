import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/container_dimension_controller.dart';
import 'screens/page1.dart';
import 'screens/page2.dart';
import 'screens/page3.dart';
import 'screens/radius_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerDimensionController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Page1(),
        '/second': (context) => const Page2(),
        '/third': (context) => const Page3(),
        '/radius': (context) => const RadiusScreen(),
      },
    );
  }
}