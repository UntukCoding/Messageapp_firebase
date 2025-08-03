import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:messageapp/checklogin.dart';
import 'package:messageapp/firebaseconst.dart';
import 'package:messageapp/firebasesetting.dart';

import 'package:messageapp/login.dart';
import 'package:messageapp/setupprofile.dart';

class Confirmsuccesemail extends StatefulWidget {
  final String email;
  final String namauser;
  final String pass;
  const Confirmsuccesemail(
      {super.key,
      required this.email,
      required this.namauser,
      required this.pass});

  @override
  State<Confirmsuccesemail> createState() => _ConfirmsuccesemailState();
}

class _ConfirmsuccesemailState extends State<Confirmsuccesemail>
    with TickerProviderStateMixin {
  bool isverified = false;
  bool resendverif = false;
  Timer? timer;
  late AnimationController animationController;
  Firebasesetting firebasesetting = Firebasesetting();
  final CollectionReference collectionReference =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebaseuser);
  Future<void> adduserdata() async {
    await collectionReference.doc(firebasesetting.currentuser!.uid).set({
      "namauser": widget.namauser,
      "email": widget.email,
      "password": widget.pass,
      "id": firebasesetting.currentuser!.uid,
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    adduserdata();
    if (!isverified) {
      sendemailnotif(context);
      timer =
          Timer.periodic(Duration(minutes: 1), (timer) => checkemailverified());
    }
    animationController = AnimationController(vsync: this);
    animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        animationController.reset();
      }
    });
  }

  Future sendemailnotif(BuildContext context) async {
    try {
      final user = Firebasesetting().currentuser;
      await user!.sendEmailVerification();
      setState(() {
        resendverif = false;
      });
      await Future.delayed(Duration(seconds: 5));
      setState(() {
        resendverif = true;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.toString()),
        duration: Duration(seconds: 5),
      ));
    }
  }

  Future checkemailverified() async {
    await Firebasesetting().currentuser!.reload();
    setState(() {
      isverified = Firebasesetting().currentuser!.emailVerified;
    });
    if (isverified) timer?.cancel();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer?.cancel();
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return isverified
        ? Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: Colors.transparent,
            child: Center(
              child: Lottie.asset(
                'lib/asset/loadingscreen/10355-loading-success.json',
                width: 100,
                height: 100,
                controller: animationController,
                onLoaded: (p0) => animationController
                  ..duration = p0.duration
                  ..forward().then(
                      (value) => Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => Setupprofile(),
                          ))),
              ),
            ),
          )
        : Scaffold(
            body: SingleChildScrollView(
              child: Container(
                height: size.height,
                width: size.height,
                color: Colors.white,
                child: Stack(
                  children: [
                    Positioned(
                        top: size.width * -0.1,
                        right: size.width * -0.7,
                        child: Container(
                          height: 500,
                          width: 411,
                          decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle),
                        )),
                    Positioned(
                        top: size.width * 0.5,
                        left: size.width * -0.7,
                        child: Container(
                          height: 500,
                          width: 411,
                          decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle),
                        )),
                    Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          height: 450,
                          width: size.width,
                          //color: Colors.blue,
                          child: CustomPaint(
                            size: Size(size.width, 500),
                            painter: Custompainteraatas1(),
                          ),
                        )),
                    Positioned(
                        top: 0,
                        left: 0,
                        child: Container(
                          height: size.width * 1.21.toDouble(),
                          width: size.width,
                          child: CustomPaint(
                            painter: Custompainteraatas2(),
                            size:
                                Size(size.width, size.width * 1.661.toDouble()),
                          ),
                        )),
                    Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 450,
                          width: size.width,
                          //color: Colors.green,
                          child: CustomPaint(
                            painter: Custompainterabawah2(),
                            size: Size(size.width, 500),
                          ),
                        )),
                    Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: size.width * 1.21.toDouble(),
                          width: size.width,
                          child: CustomPaint(
                            size:
                                Size(size.width, size.width * 1.661.toDouble()),
                            painter: Custompainterabawah23(),
                          ),
                        )),
                    Positioned(
                        left: size.width * 0.03,
                        top: size.height * 0.05,
                        child: IconButton(
                            onPressed: () =>
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Checklogin(),
                                )),
                            icon: const Icon(Icons.arrow_back))),
                    Positioned(
                        right: size.width * 0.1,
                        top: size.height * 0.25,
                        child: Image.asset(
                          'lib/asset/image/email (2).png',
                          height: 130,
                          width: 130,
                        )),
                    Positioned(
                      left: size.width * 0.1,
                      top: size.height * 0.55,
                      child: const Text(
                        "Verify Email",
                        style: TextStyle(
                            fontSize: 19,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Positioned(
                      left: size.width * 0.1,
                      bottom: size.height * 0.36,
                      child: const Text(
                        "An Email Has Been Sent To Your Email",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    Positioned(
                      left: size.width * 0.1,
                      bottom: size.height * 0.32,
                      child: Text(
                        "Address ${widget.email}",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    Positioned(
                      left: size.width * 0.1,
                      bottom: size.height * 0.28,
                      child: const Text(
                        "Please Click On That Link To Verify Your",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    Positioned(
                      left: size.width * 0.1,
                      bottom: size.height * 0.24,
                      child: const Text(
                        "Email Address",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    Positioned(
                      left: size.width * 0.1,
                      bottom: size.height * 0.14,
                      child: Container(
                          height: 60,
                          width: 200,
                          decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(40)),
                          child: Center(
                              child: GestureDetector(
                            onTap: () => sendemailnotif(context),
                            child: const Text(
                              "Resend Email",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white),
                            ),
                          ))),
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}
