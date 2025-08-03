import 'package:animate_do/animate_do.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:messageapp/checklogin.dart';
import 'package:messageapp/firebaseconst.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/messageuser.dart';

import 'package:messageapp/model/chatviewmodel.dart';

class Mainchatuser extends StatefulWidget {
  const Mainchatuser({super.key});

  @override
  State<Mainchatuser> createState() => _MainchatuserState();
}

class _MainchatuserState extends State<Mainchatuser> {
  int index = 0;
  List<bool> onappbar = [false, false, false];
  bool isklik = false;
  final Firebasesetting firebasesetting = Firebasesetting();
  bool unpin = false;
  String docid = '';
  String docid2 = '';
  String doci3 = '';
  String doci4 = '';
  List<bool> pinnedItems = [false];
  final CollectionReference collectionReference =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebasemessage);
  List<Datauser> contact = [];
  List<Msg> msg = [];
  final CollectionReference collectionReference3 =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebaseuser);
  final CollectionReference collectionReference2 =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebasemessage);
  Stream<List<Msg>> getUserList() {
    return collectionReference2
        .snapshots()
        .map((event) => event.docs.map((e) => Msg.fromfirestore(e)).toList());
  }

  String formattime(DateTime dateTime) {
    var now = DateTime.now();
    var berbeda = now.difference(dateTime);
    if (berbeda.inMinutes < 60) {
      return "${berbeda.inMinutes} M Ago";
    } else if (berbeda.inHours < 24) {
      return "${berbeda.inHours} H Ago";
    } else if (berbeda.inDays < 30) {
      return "${berbeda.inDays} D Ago";
    } else if (berbeda.inDays < 365) {
      final format = DateFormat('MM-dd');
      return format.format(dateTime);
    } else {
      final format = DateFormat('yyyy-MM-dd');
      var data = format.format(dateTime);
      return data;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40))),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            SizedBox(
              height: 140,
              width: MediaQuery.of(context).size.width,
              child: isklik
                  ? AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      height: isklik ? 140 : 0,
                      width: isklik ? MediaQuery.of(context).size.width : 0,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(20)),
                      child: FadeInLeft(
                        delay: const Duration(milliseconds: 600),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            IconButton(
                                onPressed: () {
                                  setState(() {
                                    isklik = !isklik;
                                  });
                                },
                                icon: const Icon(Icons.arrow_back_ios)),
                            Row(
                              children: [
                                IconButton(
                                    onPressed: () {
                                      setState(() {
                                        unpin = !unpin;
                                      });
                                    },
                                    icon: unpin
                                        ? const Icon(Icons.push_pin)
                                        : const Icon(Icons.pin_drop)),
                                IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.edit)),
                                IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.delete))
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  : AnimatedContainer(
                      height: isklik ? 0 : 140,
                      width: isklik ? 0 : MediaQuery.of(context).size.width,
                      duration: const Duration(milliseconds: 600),
                      child: FadeInDown(
                        delay: const Duration(milliseconds: 600),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Chats",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold),
                                ),
                                PopupMenuButton(
                                  itemBuilder: (context) {
                                    return [
                                      PopupMenuItem<int>(
                                        value: 0,
                                        child: Text("Logout"),
                                        onTap: () async => await firebasesetting
                                            .logout()
                                            .then((value) =>
                                                Navigator.of(context)
                                                    .pushReplacement(
                                                        MaterialPageRoute(
                                                  builder: (context) =>
                                                      Checklogin(),
                                                ))),
                                      ),
                                    ];
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              height: 50,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(10)),
                              child: const TextField(
                                decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Search",
                                    prefixIcon: Icon(Icons.search)),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            Row(
              children: [
                Icon(
                  Icons.message,
                  color: Colors.grey.shade500,
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "All Message",
                  style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 15,
                      fontWeight: FontWeight.w300),
                )
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: StreamBuilder(
                  stream: getUserList(),
                  builder: (context, snapshot) {
                    msg = snapshot.data!;
                    if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                      return RefreshIndicator(
                        onRefresh: () async => getUserList(),
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          itemCount: msg.length,
                          itemBuilder: (context, index) {
                            print(msg[index].idoc);
                            docid =
                                "${msg[index].fromuid.hashCode}-${firebasesetting.currentuser!.uid.hashCode}";
                            docid2 =
                                "${msg[index].touid.hashCode}-${firebasesetting.currentuser!.uid.hashCode}";
                            doci3 =
                                "${firebasesetting.currentuser!.uid.hashCode}-${msg[index].fromuid.hashCode}";
                            doci4 =
                                "${firebasesetting.currentuser!.uid.hashCode}-${msg[index].touid.hashCode}";
                            return Container(
                              height: 70,
                              width: MediaQuery.of(context).size.width,
                              child: InkWell(
                                onTap: () async {
                                  if (msg[index].idoc == docid) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => IsiMessagesuer(
                                          docid: msg[index].idoc ?? "",
                                          toid: msg[index].fromuid ?? "",
                                          toname: msg[index].fromname ?? "",
                                          toavatar:
                                              msg[index].fromavatar ?? ""),
                                    ));
                                  } else if (msg[index].idoc == docid2) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => IsiMessagesuer(
                                          docid: msg[index].idoc ?? "",
                                          toid: msg[index].touid ?? "",
                                          toname: msg[index].toname ?? "",
                                          toavatar: msg[index].toavatar ?? ""),
                                    ));
                                  } else if (msg[index].idoc == doci3) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => IsiMessagesuer(
                                          docid: msg[index].idoc ?? "",
                                          toid: msg[index].fromuid ?? "",
                                          toname: msg[index].fromname ?? "",
                                          toavatar:
                                              msg[index].fromavatar ?? ""),
                                    ));
                                  } else if (msg[index].idoc == doci4) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => IsiMessagesuer(
                                          docid: msg[index].idoc ?? "",
                                          toid: msg[index].touid ?? "",
                                          toname: msg[index].toname ?? "",
                                          toavatar: msg[index].toavatar ?? ""),
                                    ));
                                  } else {
                                    print("Data Tidak Ditemukan");
                                  }
                                },
                                onLongPress: () {
                                  setState(() {
                                    isklik = !isklik;
                                  });
                                },
                                child: Stack(
                                  children: [
                                    Positioned(
                                        left:
                                            MediaQuery.of(context).size.width *
                                                0.02,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        child: CircleAvatar(
                                          radius: 30,
                                          backgroundImage: NetworkImage(
                                              msg[index].idoc == docid
                                                  ? "${msg[index].fromavatar}"
                                                  : "${msg[index].toavatar}"),
                                        )),
                                    Positioned(
                                        left:
                                            MediaQuery.of(context).size.width *
                                                0.2,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              msg[index].idoc == docid
                                                  ? "${msg[index].fromname}"
                                                  : "${msg[index].toname}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Text(
                                              "${msg[index].lastmsgl}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 13),
                                            )
                                          ],
                                        )),
                                    Positioned(
                                        right: 0,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        child: Text(
                                          formattime((msg[index].timestamp
                                                  as Timestamp)
                                              .toDate()),
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                          ),
                                        )),
                                    Positioned(
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.05,
                                        left:
                                            MediaQuery.of(context).size.width *
                                                0.1,
                                        child: Container(
                                            height: 25,
                                            width: 25,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(15)),
                                            child: Center(
                                              child: Container(
                                                height: 20,
                                                width: 20,
                                                decoration: BoxDecoration(
                                                    color: Colors.green,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10)),
                                                child: isklik
                                                    ? Icon(
                                                        Icons.done,
                                                        size: 15,
                                                        color: Colors.white,
                                                      )
                                                    : SizedBox(),
                                              ),
                                            )))
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    } else if (snapshot.data!.isEmpty) {
                      return Center(
                        child: Text("Percakapan Belum ada"),
                      );
                    } else if (snapshot.hasError) {
                      return Text("Seperti Ada Error ${snapshot.error}");
                    }
                    return const Center(child: CircularProgressIndicator());
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
