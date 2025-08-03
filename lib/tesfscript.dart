import 'package:flutter/material.dart';

class Pinneditem extends StatefulWidget {
  const Pinneditem({super.key});

  @override
  State<Pinneditem> createState() => _PinneditemState();
}

class _PinneditemState extends State<Pinneditem> {
  List item = List.generate(50, (index) => Text('Item ${index + 1}'));
  int currentindex = 0;
  bool indexing = false;
  void ontap(int index) {
    setState(() {
      index = index;
    });
  }

  int panjangdata = 50;
  List<String> items = List.generate(50, (index) => 'Item ${index + 1}');
  List<String> pinnedItems = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Pinned Listview"),
        ),
        body: Center(
          child: Listdata(
              ontap: ontap, index: currentindex, panjandata: panjangdata),
        ));
  }
}

class Listdata extends StatefulWidget {
  final Function(int) ontap;
  final int index;
  final int panjandata;
  const Listdata(
      {super.key,
      required this.ontap,
      required this.index,
      required this.panjandata});

  @override
  State<Listdata> createState() => _ListdataState();
}

class _ListdataState extends State<Listdata> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(
            widget.panjandata,
            (index) => ListTile(
                onTap: () {
                  widget.ontap(index);
                  print(index);
                },
                title: widget.index == index
                    ? Text("Index $index")
                    : Text("Index ${index + 1}"))),
      ),
    );
  }
}
