import 'package:flutter/material.dart';
import 'package:messageapp/login.dart';
import 'package:messageapp/register.dart';

class Checklogin extends StatefulWidget {
  const Checklogin({super.key});

  @override
  State<Checklogin> createState() => _CheckloginState();
}

class _CheckloginState extends State<Checklogin> {
  bool islogin = true;
  @override
  Widget build(BuildContext context) {
    return islogin
        ? Homemessage(checklogin: toggle)
        : Register(cheklogin: toggle);
  }

  void toggle() => setState(() {
        islogin = !islogin;
      });
}
