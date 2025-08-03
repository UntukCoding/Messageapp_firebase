import 'package:flutter/material.dart';
import 'package:messageapp/bottomnavbar.dart';
import 'package:messageapp/firebasesetting.dart';

import 'package:messageapp/forgotpassword.dart';
import 'package:messageapp/register.dart';

class Homemessage extends StatefulWidget {
  final Function() checklogin;
  const Homemessage({super.key, required this.checklogin});

  @override
  State<Homemessage> createState() => _HomemessageState();
}

class _HomemessageState extends State<Homemessage> {
  TextEditingController emailuser = TextEditingController();
  TextEditingController pasworduser = TextEditingController();
  Firebasesetting setting = Firebasesetting();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    print(size.height);
    print(size.width);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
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
                left: size.width * 0.4,
                top: size.height * 0.3,
                child: const Text(
                  "Login",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w300,
                      color: Colors.black),
                ),
              ),
              Positioned(
                left: 0,
                top: size.height * 0.4,
                child: Container(
                  height: 150,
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
                        child: TextField(
                          controller: emailuser,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Email",
                              icon: Icon(Icons.person)),
                        ),
                      ),
                      Divider(
                        color: Colors.black.withOpacity(0.4),
                        thickness: 1,
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      Container(
                        height: 50,
                        width: size.width * 0.7,
                        child: TextField(
                          controller: pasworduser,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Password",
                              icon: Icon(Icons.lock)),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                  right: size.width * 0.13,
                  top: size.height * 0.45,
                  child: GestureDetector(
                    onTap: () async {
                      final status = await setting.signin(
                          email: emailuser.text, pass: pasworduser.text);
                      if (status == AuthResultStatus.successful) {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => const Mainbottomnavbar(),
                        ));
                      } else {
                        final error =
                            AuthExceptionHandler.generateExceptionMessage(
                                status);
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
              Positioned(
                right: size.width * 0.1,
                bottom: size.height * 0.3,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const Forgotpass(),
                  )),
                  child: Text(
                    "Forgot?",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withOpacity(0.4)),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                bottom: size.height * 0.25,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        Register(cheklogin: widget.checklogin),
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
                        "Register",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black.withOpacity(0.4)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Custompainteraatas1 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = const Color.fromARGB(255, 33, 150, 243)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * -0.0035729, size.height * 0.4556438);
    path0.quadraticBezierTo(size.width * -0.0032569, size.height * 0.3222283,
        size.width * -0.0042778, size.height * 0.2801610);
    path0.lineTo(size.width * -0.0042778, size.height * 0.1264214);
    path0.quadraticBezierTo(size.width * -0.0027465, size.height * 0.0314151,
        size.width * -0.0022604, size.height * -0.0003365);
    path0.quadraticBezierTo(size.width * 0.0483437, size.height * -0.0008048,
        size.width * 0.1992083, size.height * -0.0021948);
    path0.lineTo(size.width * 0.5453194, size.height * -0.0021948);
    path0.lineTo(size.width * 0.8266806, size.height * -0.0021948);
    path0.lineTo(size.width * 1.0009028, size.height * -0.0007170);
    path0.quadraticBezierTo(size.width * 0.9590972, size.height * 0.0455497,
        size.width * 0.9266007, size.height * 0.0539632);
    path0.cubicTo(
        size.width * 0.8730069,
        size.height * 0.0771112,
        size.width * 0.7551736,
        size.height * 0.0979766,
        size.width * 0.6952118,
        size.height * 0.1079411);
    path0.cubicTo(
        size.width * 0.6371458,
        size.height * 0.1173495,
        size.width * 0.5355729,
        size.height * 0.1276798,
        size.width * 0.4909722,
        size.height * 0.1359323);
    path0.cubicTo(
        size.width * 0.4331979,
        size.height * 0.1416388,
        size.width * 0.3330590,
        size.height * 0.1630602,
        size.width * 0.2956528,
        size.height * 0.1840573);
    path0.cubicTo(
        size.width * 0.2556458,
        size.height * 0.1984845,
        size.width * 0.1957083,
        size.height * 0.2332797,
        size.width * 0.1728368,
        size.height * 0.2627780);
    path0.cubicTo(
        size.width * 0.1533438,
        size.height * 0.2816242,
        size.width * 0.1244201,
        size.height * 0.3284030,
        size.width * 0.1136528,
        size.height * 0.3477613);
    path0.cubicTo(
        size.width * 0.0923854,
        size.height * 0.3871363,
        size.width * 0.0508472,
        size.height * 0.4510201,
        size.width * -0.0035729,
        size.height * 0.4556438);
    path0.close();

    canvas.drawPath(path0, paint0);

    Paint paint1 = Paint()
      ..color = const Color.fromARGB(255, 33, 150, 243)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path1 = Path();

    canvas.drawPath(path1, paint1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}

class Custompainteraatas2 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * 0.0016771, size.height * 0.4667788);
    path0.quadraticBezierTo(size.width * 0.0031354, size.height * 0.3236915,
        size.width * 0.0029410, size.height * 0.2758445);
    path0.quadraticBezierTo(size.width * 0.0015069, size.height * 0.1756877,
        size.width * 0.0021632, size.height * 0.1425606);
    path0.quadraticBezierTo(size.width * 0.0015069, size.height * 0.1069607,
        size.width * 0.0029410, size.height * -0.0001902);
    path0.lineTo(size.width * 0.2646632, size.height * -0.0001902);
    path0.lineTo(size.width * 0.5358403, size.height * -0.0001902);
    path0.lineTo(size.width * 0.7635104, size.height * -0.0001902);
    path0.lineTo(size.width * 1.0042326, size.height * 0.0002780);
    path0.quadraticBezierTo(size.width * 0.9954826, size.height * 0.0399457,
        size.width * 0.9284479, size.height * 0.0688294);
    path0.quadraticBezierTo(size.width * 0.8902396, size.height * 0.0837103,
        size.width * 0.7710938, size.height * 0.1101066);
    path0.lineTo(size.width * 0.5835035, size.height * 0.1381856);
    path0.quadraticBezierTo(size.width * 0.4461528, size.height * 0.1531982,
        size.width * 0.4079444, size.height * 0.1668060);
    path0.cubicTo(
        size.width * 0.3670139,
        size.height * 0.1772094,
        size.width * 0.2883125,
        size.height * 0.2016304,
        size.width * 0.2576875,
        size.height * 0.2287876);
    path0.cubicTo(
        size.width * 0.2358368,
        size.height * 0.2479849,
        size.width * 0.1867882,
        size.height * 0.2782734,
        size.width * 0.1716701,
        size.height * 0.3064110);
    path0.cubicTo(
        size.width * 0.1559201,
        size.height * 0.3252278,
        size.width * 0.1258299,
        size.height * 0.3659929,
        size.width * 0.1176146,
        size.height * 0.3908089);
    path0.cubicTo(
        size.width * 0.1043924,
        size.height * 0.4198537,
        size.width * 0.1048056,
        size.height * 0.4461915,
        size.width * 0.0016771,
        size.height * 0.4667788);
    path0.close();

    canvas.drawPath(path0, paint0);

    Paint paint1 = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path1 = Path();

    canvas.drawPath(path1, paint1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class Custompainterabawah2 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * 0.0000729, size.height * 1.0018457);
    path0.quadraticBezierTo(size.width * 0.2700833, size.height * 1.0036747,
        size.width * 0.3603542, size.height * 1.0008508);
    path0.lineTo(size.width * 0.6319444, size.height * 1.0008508);
    path0.lineTo(size.width * 0.8919653, size.height * 1.0008508);
    path0.lineTo(size.width * 1.0039410, size.height * 1.0018457);
    path0.lineTo(size.width * 1.0039410, size.height * 0.8182128);
    path0.lineTo(size.width * 1.0039410, size.height * 0.7028679);
    path0.quadraticBezierTo(size.width * 1.0039410, size.height * 0.6506898,
        size.width * 1.0039410, size.height * 0.6330288);
    path0.cubicTo(
        size.width * 0.9677500,
        size.height * 0.6335263,
        size.width * 0.9506632,
        size.height * 0.6954202,
        size.width * 0.9119444,
        size.height * 0.7391409);
    path0.cubicTo(
        size.width * 0.8817326,
        size.height * 0.7756041,
        size.width * 0.7979028,
        size.height * 0.8253386,
        size.width * 0.7439931,
        size.height * 0.8387709);
    path0.cubicTo(
        size.width * 0.7018958,
        size.height * 0.8512814,
        size.width * 0.6207396,
        size.height * 0.8822722,
        size.width * 0.5759201,
        size.height * 0.8873495);
    path0.quadraticBezierTo(size.width * 0.5345764, size.height * 0.8940949,
        size.width * 0.4141181, size.height * 0.9137019);
    path0.lineTo(size.width * 0.2733889, size.height * 0.9310702);
    path0.quadraticBezierTo(size.width * 0.2194792, size.height * 0.9383717,
        size.width * 0.1551910, size.height * 0.9476191);
    path0.cubicTo(
        size.width * 0.1026424,
        size.height * 0.9529013,
        size.width * 0.0115937,
        size.height * 0.9770736,
        size.width * 0.0000729,
        size.height * 1.0018457);
    path0.close();

    canvas.drawPath(path0, paint0);

    Paint paint1 = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path1 = Path();

    canvas.drawPath(path1, paint1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}

class Custompainterabawah23 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = Colors.green.withOpacity(0.2)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path0 = Path();
    path0.moveTo(size.width * -0.0123472, size.height * 1.0042454);
    path0.quadraticBezierTo(size.width * 0.2141076, size.height * 1.0024749,
        size.width * 0.2971111, size.height * 1.0030309);
    path0.lineTo(size.width * 0.6090972, size.height * 1.0018311);
    path0.lineTo(size.width * 0.8626042, size.height * 1.0041137);
    path0.lineTo(size.width * 1.0073437, size.height * 1.0030309);
    path0.lineTo(size.width * 1.0045000, size.height * 0.8256166);
    path0.lineTo(size.width * 1.0045000, size.height * 0.7134176);
    path0.quadraticBezierTo(size.width * 1.0047187, size.height * 0.6319022,
        size.width * 1.0067361, size.height * 0.6050669);
    path0.cubicTo(
        size.width * 0.9674340,
        size.height * 0.6053449,
        size.width * 0.9388021,
        size.height * 0.6491095,
        size.width * 0.9230764,
        size.height * 0.6711747);
    path0.cubicTo(
        size.width * 0.8988194,
        size.height * 0.7017120,
        size.width * 0.8758750,
        size.height * 0.7493102,
        size.width * 0.8430868,
        size.height * 0.7670882);
    path0.cubicTo(
        size.width * 0.8163264,
        size.height * 0.7838127,
        size.width * 0.7660139,
        size.height * 0.8119503,
        size.width * 0.7334687,
        size.height * 0.8241534);
    path0.cubicTo(
        size.width * 0.6894271,
        size.height * 0.8379369,
        size.width * 0.6021458,
        size.height * 0.8647429,
        size.width * 0.5579826,
        size.height * 0.8761413);
    path0.cubicTo(
        size.width * 0.5056042,
        size.height * 0.8881689,
        size.width * 0.4192222,
        size.height * 0.9010452,
        size.width * 0.3622500,
        size.height * 0.9075857);
    path0.quadraticBezierTo(size.width * 0.3206632, size.height * 0.9131313,
        size.width * 0.1965104, size.height * 0.9271196);
    path0.quadraticBezierTo(size.width * 0.0744236, size.height * 0.9422784,
        size.width * 0.0502882, size.height * 0.9546572);
    path0.cubicTo(
        size.width * 0.0295556,
        size.height * 0.9654557,
        size.width * -0.0056632,
        size.height * 0.9762103,
        size.width * -0.0123472,
        size.height * 1.0042454);
    path0.close();

    canvas.drawPath(path0, paint0);

    canvas.drawPath(path0, paint0);

    Paint paint1 = Paint()
      ..color = Colors.green.withOpacity(0.2)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    Path path1 = Path();

    canvas.drawPath(path1, paint1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}
