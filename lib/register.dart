import 'package:flutter/material.dart';
import 'package:messageapp/confirmemail.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/login.dart';

class Register extends StatefulWidget {
  final Function() cheklogin;
  const Register({super.key, required this.cheklogin});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController username = TextEditingController();
  TextEditingController emailuser = TextEditingController();
  TextEditingController passworduser = TextEditingController();
  Firebasesetting firebasesetting = Firebasesetting();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.width,
          color: Colors.white,
          child: Stack(
            children: [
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
                      size: Size(size.width, size.width * 1.661.toDouble()),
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
                      size: Size(size.width, size.width * 1.661.toDouble()),
                      painter: Custompainterabawah23(),
                    ),
                  )),
              Positioned(
                right: 0,
                top: size.height * 0.15,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        Homemessage(checklogin: widget.cheklogin),
                  )),
                  child: Container(
                    height: 50,
                    width: 130,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40),
                            bottomLeft: Radius.circular(40),
                            bottomRight: Radius.circular(40))),
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black.withOpacity(0.4)),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: size.height * 0.4,
                child: Container(
                  height: 210,
                  width: size.width * 0.8,
                  decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      //boxShadow: [BoxShadow(blurRadius: 25)],
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(80),
                          bottomRight: Radius.circular(80))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 13,
                      ),
                      Container(
                        height: 30,
                        width: size.width * 0.7,
                        child: Center(
                          child: TextField(
                            controller: username,
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Username",
                                icon: Icon(Icons.person)),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      Divider(
                        color: Colors.black.withOpacity(0.4),
                        thickness: 1,
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      Container(
                        height: 30,
                        width: size.width * 0.7,
                        child: TextField(
                          controller: emailuser,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Email",
                              icon: Icon(Icons.lock)),
                        ),
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      Divider(
                        color: Colors.black.withOpacity(0.4),
                        thickness: 1,
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      Container(
                        height: 30,
                        width: size.width * 0.7,
                        child: TextField(
                          controller: passworduser,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Password",
                              icon: Icon(Icons.person)),
                        ),
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: size.width * 0.4,
                top: size.height * 0.3,
                child: const Text(
                  "Register",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w300,
                      color: Colors.black),
                ),
              ),
              Positioned(
                  right: size.width * 0.10,
                  top: size.height * 0.495,
                  child: GestureDetector(
                    onTap: () async {
                      // Future.wait([
                      //   firebasesetting.createuser(
                      //       email: emailuser.text, pass: passworduser.text),
                      // ]).then((value) =>
                      //     Navigator.of(context).push(MaterialPageRoute(
                      //       builder: (context) => Confirmsuccesemail(
                      //         email: emailuser.text,
                      //         namauser: username.text,
                      //         pass: passworduser.text,
                      //       ),
                      //     )));
                      final status = await firebasesetting.createuser(
                          email: emailuser.text, pass: passworduser.text);
                      if (status == AuthResultStatus.successful) {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => Confirmsuccesemail(
                              email: emailuser.text,
                              namauser: username.text,
                              pass: passworduser.text),
                        ));
                      } else {
                        final error =
                            AuthExceptionHandler.generateExceptionMessage(
                                status);
                        print(error);
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("Upps Error"),
                            content: Text(error),
                            actions: [
                              ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text("Ok"))
                            ],
                          ),
                        );
                      }
                    },
                    child: Container(
                      height: 70,
                      width: 70,
                      decoration: const BoxDecoration(
                          color: Colors.yellow, shape: BoxShape.circle),
                      child: const Center(
                        child: Icon(size: 40, Icons.arrow_forward),
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
