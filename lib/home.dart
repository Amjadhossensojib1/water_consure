import 'package:flutter/material.dart';
import 'package:flutterapp/profile.dart';
import 'package:flutterapp/settings.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => Settings(),),);
            }, child: Text('Go to Setting')),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),),);
            }, child: Text('Go to Profile')),
          ],
        ),
      ),
    );
  }
}
