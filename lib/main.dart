import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:graduation/home/view/home_screen.dart';
import 'package:graduation/shared/apptheme.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // يشيل اللون الأسود
      statusBarIconBrightness: Brightness.dark, // أيقونات غامقة
    ),
  );
  runApp(const Graduation());
}

class Graduation extends StatelessWidget {
  const Graduation({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        routes: {HomeScreen.routeName : (_) => HomeScreen()},
        initialRoute: HomeScreen.routeName,
      theme:Apptheme.lightTheme,
      home: Scaffold()
    );
     
  }
}

