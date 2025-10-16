import 'package:al_kabab/utils/routs/routs.dart';
import 'package:al_kabab/utils/routs/routs_name.dart';
import 'package:al_kabab/view/screen/login_screen.dart';
import 'package:al_kabab/view/screen/splassh_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
  // Your login screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Define how routes are generated
      onGenerateRoute: Routes.generateRoutes,
      // Initial route can be splash or home/login if you want
      initialRoute: RoutesName.login,
    );
  }
}


