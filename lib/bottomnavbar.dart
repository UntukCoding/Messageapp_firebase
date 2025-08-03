import 'package:flutter/material.dart';
import 'package:messageapp/contactuser.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/mainchatuser.dart';
import 'package:messageapp/settingapp.dart';
import 'package:messageapp/statususer.dart';

class Mainbottomnavbar extends StatefulWidget {
  const Mainbottomnavbar({super.key});

  @override
  State<Mainbottomnavbar> createState() => _MainbottomnavbarState();
}

class _MainbottomnavbarState extends State<Mainbottomnavbar> {
  List pages = const [
    Mainchatuser(),
    Contactuser(),
    Statususer(),
    Settingapp()
  ];
  int currentindex = 0;

  void ontap(int index) {
    setState(() {
      currentindex = index;
    });
  }

  List<IconData> data = [
    Icons.chat,
    Icons.contact_page,
    Icons.circle,
    Icons.settings
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print(Firebasesetting().currentuser);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Colors.blue,
          child: Stack(
            children: [
              Positioned(
                  bottom: 0,
                  child: Custombottomnavbar(
                      index: currentindex,
                      ontap: ontap,
                      backgroundiconcolor: Colors.orangeAccent,
                      iconcolorselect: Colors.white,
                      iconcolorunselect: Colors.grey,
                      backgroundcolornavbar: Colors.transparent,
                      data: data,
                      height: MediaQuery.of(context).size.height * 0.12,
                      width: MediaQuery.of(context).size.width)),
              AnimatedContainer(
                height: MediaQuery.of(context).size.height * 0.88,
                width: MediaQuery.of(context).size.width,
                duration: Duration(milliseconds: 600),
                decoration: const BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40))),
                child: pages[currentindex],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Custombottomnavbar extends StatefulWidget {
  final int index;
  final Function(int) ontap;
  final double height;
  final double width;
  final Color backgroundiconcolor;
  final Color iconcolorselect;
  final Color iconcolorunselect;
  final Color backgroundcolornavbar;
  final List<IconData> data;
  const Custombottomnavbar(
      {super.key,
      required this.index,
      required this.ontap,
      required this.backgroundiconcolor,
      required this.iconcolorselect,
      required this.iconcolorunselect,
      required this.backgroundcolornavbar,
      required this.data,
      required this.height,
      required this.width});

  @override
  State<Custombottomnavbar> createState() => _CustombottomnavbarState();
}

class _CustombottomnavbarState extends State<Custombottomnavbar> {
  @override
  Widget build(BuildContext context) {
    //Size size = MediaQuery.of(context).size;
    return Container(
      color: widget.backgroundcolornavbar,
      height: widget.height,
      width: widget.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(widget.data.length, (index) {
          return widget.index == index
              ? GestureDetector(
                  onTap: () => widget.ontap(index),
                  child: AnimatedContainer(
                    height: widget.index == index ? 50 : 40,
                    width: widget.index == index ? 50 : 40,
                    //curve: Curves.bounceIn,
                    decoration: BoxDecoration(
                        color: widget.index == index
                            ? widget.backgroundiconcolor
                            : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(
                            widget.index == index ? 30 : 0)),
                    duration: const Duration(milliseconds: 600),
                    child: Stack(
                      children: [
                        Positioned(
                            left: widget.index == index
                                ? widget.width * 0.03
                                : widget.width * 0.02,
                            top: widget.index == index
                                ? widget.height * 0.12
                                : widget.height * 0.08,
                            child: Center(
                              child: Icon(
                                widget.data[index],
                                color: widget.index == index
                                    ? widget.iconcolorselect
                                    : widget.iconcolorunselect,
                              ),
                            )),
                        Positioned(
                            left: widget.index == index
                                ? widget.width * 0.065
                                : widget.width * 0.055,
                            top: widget.index == index
                                ? widget.height * 0.03
                                : widget.height * 0.005,
                            child: Container(
                              height: 15,
                              width: 15,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.red),
                              child: const Center(
                                child: Text('2'),
                              ),
                            ))
                      ],
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: () => widget.ontap(index),
                  child: AnimatedContainer(
                    height: widget.index == index ? 50 : 40,
                    width: widget.index == index ? 50 : 40,
                    decoration: BoxDecoration(
                        color: widget.index == index
                            ? widget.backgroundiconcolor
                            : Colors.transparent,
                        //shape: BoxShape.circle),
                        borderRadius: BorderRadius.circular(
                            widget.index == index ? 30 : 0)),
                    duration: const Duration(milliseconds: 600),
                    child: Stack(
                      children: [
                        Positioned(
                            left: widget.index == index
                                ? widget.width * 0.03
                                : widget.width * 0.02,
                            top: widget.index == index
                                ? widget.height * 0.12
                                : widget.height * 0.08,
                            child: Icon(
                              widget.data[index],
                              color: widget.index == index
                                  ? widget.iconcolorselect
                                  : widget.iconcolorunselect,
                            )),
                        Positioned(
                            left: widget.index == index
                                ? widget.width * 0.065
                                : widget.width * 0.055,
                            top: widget.index == index
                                ? widget.height * 0.03
                                : widget.height * 0.005,
                            child: Container(
                              height: 15,
                              width: 15,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.red),
                              child: const Center(
                                child: Text('2'),
                              ),
                            ))
                      ],
                    ),
                  ),
                );
        }),
      ),
    );
  }
}
