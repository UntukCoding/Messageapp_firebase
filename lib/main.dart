import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:messageapp/bottomnavbar.dart';
import 'package:messageapp/checklogin.dart';
import 'package:messageapp/firebasesetting.dart';

//import 'package:messageapp/tesfscript.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp();
  } else {
    await Firebase.initializeApp();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Firebasesetting firebasesetting = Firebasesetting();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Message App",
      home: StreamBuilder(
          stream: firebasesetting.authchanges,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("${snapshot.error}"),
              );
            } else if (snapshot.hasData) {
              return Mainbottomnavbar();
            } else {
              return Checklogin();
            }
          }),
    );
  }
}

