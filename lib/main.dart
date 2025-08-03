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
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyDh6Bn4cj0g3W3ODz80pmGQ8JldlCAkSBA",
            appId: "1:406462804785:android:734fb1d168e8460f8fb610",
            messagingSenderId: "406462804785",
            projectId: 'untukcoding-1a3ef'));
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
