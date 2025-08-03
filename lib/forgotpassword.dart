import 'package:flutter/material.dart';
import 'package:messageapp/login.dart';

class Forgotpass extends StatefulWidget {
  const Forgotpass({super.key});

  @override
  State<Forgotpass> createState() => _ForgotpassState();
}

class _ForgotpassState extends State<Forgotpass> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.height,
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
                  left: size.width * 0.03,
                  top: size.height * 0.05,
                  child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back))),
              Positioned(
                left: size.width * 0.3,
                top: size.height * 0.2,
                child: const Text(
                  "Forgot Your Pasword",
                  style: TextStyle(
                      fontSize: 19,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Positioned(
                left: size.width * 0.22,
                top: size.height * 0.25,
                child: Text(
                  "Enter your registered email below",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                left: size.width * 0.18,
                top: size.height * 0.29,
                child: Text(
                  "to receive password email instruction",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                  left: size.width * 0.18,
                  top: size.height * 0.11,
                  child: Container(
                    height: 480,
                    width: 280,
                    //color: Colors.green,
                    child: CustomPaint(
                      painter: Envelope(),
                    ),
                  )),
              Positioned(
                  left: size.width * 0.31,
                  top: size.height * 0.4,
                  child: Image.asset(
                    'lib/asset/image/email (2).png',
                    height: 150,
                    width: 150,
                  )),
              Positioned(
                  left: size.width * 0.18,
                  top: size.height * 0.31,
                  child: Container(
                    height: 240,
                    width: 240,
                    child: CustomPaint(
                      painter: Envelope3(),
                    ),
                  )),
              Positioned(
                left: size.width * 0.56,
                top: size.height * 0.55,
                child: Container(
                  height: 70,
                  width: 70,
                  decoration: const BoxDecoration(
                      color: Colors.green, shape: BoxShape.circle),
                  child: Center(
                    child: Image.asset(
                      "lib/asset/image/send.png",
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: size.height * 0.68,
                child: Container(
                  height: 75,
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
                        height: 13.5,
                      ),
                      Container(
                        height: 50,
                        width: size.width * 0.7,
                        child: const TextField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter Your Email",
                              icon: Icon(Icons.person)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                  right: size.width * 0.13,
                  bottom: size.height * 0.22,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const Confirmemailforgotpassword(),
                    )),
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
              Positioned(
                bottom: size.height * 0.17,
                left: size.width * 0.22,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Remember password ?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () => print("dzxc"),
                      child: Text(
                        "Login",
                        style: TextStyle(
                            color: Colors.red.shade300,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Confirmemailforgotpassword extends StatefulWidget {
  const Confirmemailforgotpassword({super.key});

  @override
  State<Confirmemailforgotpassword> createState() =>
      _ConfirmemailforgotpasswordState();
}

class _ConfirmemailforgotpasswordState
    extends State<Confirmemailforgotpassword> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.height,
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
                  left: size.width * 0.03,
                  top: size.height * 0.05,
                  child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back))),
              Positioned(
                left: size.width * 0.3,
                top: size.height * 0.2,
                child: const Text(
                  "Email has been sent!",
                  style: TextStyle(
                      fontSize: 19,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Positioned(
                left: size.width * 0.22,
                top: size.height * 0.25,
                child: Text(
                  "Please check your inbox and click",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                left: size.width * 0.18,
                top: size.height * 0.29,
                child: Text(
                  "in the received link to reset a password",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                  left: size.width * 0.18,
                  top: size.height * 0.11,
                  child: Container(
                    height: 480,
                    width: 280,
                    //color: Colors.green,
                    child: CustomPaint(
                      painter: Envelope(),
                    ),
                  )),
              Positioned(
                  left: size.width * 0.31,
                  top: size.height * 0.4,
                  child: Image.asset(
                    'lib/asset/image/email (2).png',
                    height: 150,
                    width: 150,
                  )),
              Positioned(
                  left: size.width * 0.18,
                  top: size.height * 0.31,
                  child: Container(
                    height: 240,
                    width: 240,
                    child: CustomPaint(
                      painter: Envelope3(),
                    ),
                  )),
              Positioned(
                left: size.width * 0.56,
                top: size.height * 0.55,
                child: Container(
                  height: 70,
                  width: 70,
                  decoration: const BoxDecoration(
                      color: Colors.green, shape: BoxShape.circle),
                  child: Center(
                      child: Icon(
                    Icons.done,
                    size: 50,
                  )),
                ),
              ),
              Positioned(
                left: size.width * 0.28,
                top: size.height * 0.68,
                child: Container(
                    height: 60,
                    width: 200,
                    decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(40)),
                    child: Center(
                        child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ))),
              ),
              Positioned(
                bottom: size.height * 0.17,
                left: size.width * 0.24,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn,t receive the link?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: () => print("dzxc"),
                      child: Text(
                        "Resend",
                        style: TextStyle(
                            color: Colors.red.shade300,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Envelope extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = const Color.fromARGB(255, 33, 150, 243)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * 0.1576701, size.height * 0.4874101);
    path0.cubicTo(
        size.width * 0.2288854,
        size.height * 0.4345004,
        size.width * 0.2782500,
        size.height * 0.4144544,
        size.width * 0.3205174,
        size.height * 0.3990761);
    path0.cubicTo(
        size.width * 0.3619583,
        size.height * 0.3855414,
        size.width * 0.4456181,
        size.height * 0.3704264,
        size.width * 0.4958333,
        size.height * 0.3722115);
    path0.cubicTo(
        size.width * 0.5789340,
        size.height * 0.3744941,
        size.width * 0.6523125,
        size.height * 0.4001003,
        size.width * 0.6384583,
        size.height * 0.4165176);
    path0.cubicTo(
        size.width * 0.6252118,
        size.height * 0.4466158,
        size.width * 0.6291493,
        size.height * 0.4723244,
        size.width * 0.6446076,
        size.height * 0.4810744);
    path0.cubicTo(
        size.width * 0.7080208,
        size.height * 0.5009741,
        size.width * 0.7282431,
        size.height * 0.5010911,
        size.width * 0.7568507,
        size.height * 0.5065782);
    path0.cubicTo(
        size.width * 0.8113681,
        size.height * 0.5161768,
        size.width * 0.8317847,
        size.height * 0.5477822,
        size.width * 0.8343125,
        size.height * 0.5528010);
    path0.cubicTo(
        size.width * 0.8492847,
        size.height * 0.5872742,
        size.width * 0.8083056,
        size.height * 0.6202843,
        size.width * 0.7910486,
        size.height * 0.6322387);
    path0.cubicTo(
        size.width * 0.7705104,
        size.height * 0.6550941,
        size.width * 0.6985903,
        size.height * 0.6795004,
        size.width * 0.6545243,
        size.height * 0.6897868);
    path0.cubicTo(
        size.width * 0.6173125,
        size.height * 0.6998537,
        size.width * 0.5458299,
        size.height * 0.7094670,
        size.width * 0.4990903,
        size.height * 0.7175878);
    path0.cubicTo(
        size.width * 0.4324444,
        size.height * 0.7256793,
        size.width * 0.3546910,
        size.height * 0.7150564,
        size.width * 0.3064201,
        size.height * 0.7059114);
    path0.cubicTo(
        size.width * 0.2745313,
        size.height * 0.6994147,
        size.width * 0.2092951,
        size.height * 0.6678240,
        size.width * 0.1794722,
        size.height * 0.6522115);
    path0.cubicTo(
        size.width * 0.1334132,
        size.height * 0.6231375,
        size.width * 0.1249062,
        size.height * 0.5867475,
        size.width * 0.1319549,
        size.height * 0.5655895);
    path0.cubicTo(
        size.width * 0.1371563,
        size.height * 0.5448850,
        size.width * 0.1336563,
        size.height * 0.5289799,
        size.width * 0.1576701,
        size.height * 0.4874101);
    path0.close();

    canvas.drawPath(path0, paint0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class Envelope2 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * 0.1576701, size.height * 0.4874101);
    path0.cubicTo(
        size.width * 0.2288854,
        size.height * 0.4345004,
        size.width * 0.2782500,
        size.height * 0.4144544,
        size.width * 0.3205174,
        size.height * 0.3990761);
    path0.cubicTo(
        size.width * 0.3619583,
        size.height * 0.3855414,
        size.width * 0.4456181,
        size.height * 0.3704264,
        size.width * 0.4958333,
        size.height * 0.3722115);
    path0.cubicTo(
        size.width * 0.5789340,
        size.height * 0.3744941,
        size.width * 0.6523125,
        size.height * 0.4001003,
        size.width * 0.6384583,
        size.height * 0.4165176);
    path0.cubicTo(
        size.width * 0.6252118,
        size.height * 0.4466158,
        size.width * 0.6291493,
        size.height * 0.4723244,
        size.width * 0.6446076,
        size.height * 0.4810744);
    path0.cubicTo(
        size.width * 0.7080208,
        size.height * 0.5009741,
        size.width * 0.7282431,
        size.height * 0.5010911,
        size.width * 0.7568507,
        size.height * 0.5065782);
    path0.cubicTo(
        size.width * 0.8113681,
        size.height * 0.5161768,
        size.width * 0.8317847,
        size.height * 0.5477822,
        size.width * 0.8343125,
        size.height * 0.5528010);
    path0.cubicTo(
        size.width * 0.8492847,
        size.height * 0.5872742,
        size.width * 0.8083056,
        size.height * 0.6202843,
        size.width * 0.7910486,
        size.height * 0.6322387);
    path0.cubicTo(
        size.width * 0.7705104,
        size.height * 0.6550941,
        size.width * 0.6985903,
        size.height * 0.6795004,
        size.width * 0.6545243,
        size.height * 0.6897868);
    path0.cubicTo(
        size.width * 0.6173125,
        size.height * 0.6998537,
        size.width * 0.5458299,
        size.height * 0.7094670,
        size.width * 0.4990903,
        size.height * 0.7175878);
    path0.cubicTo(
        size.width * 0.4324444,
        size.height * 0.7256793,
        size.width * 0.3546910,
        size.height * 0.7150564,
        size.width * 0.3064201,
        size.height * 0.7059114);
    path0.cubicTo(
        size.width * 0.2745313,
        size.height * 0.6994147,
        size.width * 0.2092951,
        size.height * 0.6678240,
        size.width * 0.1794722,
        size.height * 0.6522115);
    path0.cubicTo(
        size.width * 0.1334132,
        size.height * 0.6231375,
        size.width * 0.1249062,
        size.height * 0.5867475,
        size.width * 0.1319549,
        size.height * 0.5655895);
    path0.cubicTo(
        size.width * 0.1371563,
        size.height * 0.5448850,
        size.width * 0.1336563,
        size.height * 0.5289799,
        size.width * 0.1576701,
        size.height * 0.4874101);
    path0.close();

    canvas.drawPath(path0, paint0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class Envelope3 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..strokeWidth = 1;

    Path path0 = Path();
    path0.moveTo(0, size.height * 0.4402857);
    path0.cubicTo(
        size.width * 0.1557857,
        size.height * 0.6248214,
        size.width * 0.1767857,
        size.height * 0.6722500,
        size.width * 0.2325714,
        size.height * 0.7491429);
    path0.cubicTo(
        size.width * 0.3107857,
        size.height * 0.8374286,
        size.width * 0.5264643,
        size.height * 0.8996786,
        size.width * 0.6904286,
        size.height * 0.8558571);
    path0.cubicTo(
        size.width * 0.7714286,
        size.height * 0.7937143,
        size.width * 0.9252500,
        size.height * 0.7557500,
        size.width,
        size.height * 0.4295714);
    path0.quadraticBezierTo(size.width * 0.9997500, size.height * 0.5721786,
        size.width * 0.9990000, size.height);
    path0.lineTo(0, size.height);
    path0.quadraticBezierTo(
        0, size.height * 0.8600714, 0, size.height * 0.4402857);
    path0.close();

    canvas.drawPath(path0, paint0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
