import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutterapp/home_screen.dart';

void main(){
  runApp(DevicePreview(
    enabled: true,
    builder: (context) => const Myapp(), // Wrap your app
  ),);
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: HomeScreen(),

      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        // inputDecorationTheme: const InputDecorationTheme(
        //     border: OutlineInputBorder(
        //         borderSide: BorderSide(color: Colors.blue)
        //     ),
        //     focusedBorder: OutlineInputBorder(
        //         borderSide: BorderSide(color: Colors.blue)
        //     ),
        //     enabledBorder: OutlineInputBorder(
        //         borderSide: BorderSide(color: Colors.blue)
        //     ),
        //     errorBorder: OutlineInputBorder(
        //         borderSide: BorderSide(color: Colors.red)
        //     ),
        //     contentPadding: EdgeInsets.all(16)
        // ),
      ),

    );
  }
}










