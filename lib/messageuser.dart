import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import 'package:messageapp/firebaseconst.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/model/chatviewmodel.dart';

class IsiMessagesuer extends StatefulWidget {
  final String docid;
  final String toid;
  final String toname;
  final String toavatar;
  const IsiMessagesuer(
      {super.key,
      required this.docid,
      required this.toid,
      required this.toname,
      required this.toavatar});

  @override
  State<IsiMessagesuer> createState() => _IsiMessagesuerState();
}

class _IsiMessagesuerState extends State<IsiMessagesuer> {
  List<IsiPesanlengkapuser> pesanuser = [];
  String image = "";
  String? url;
  String docid = '';
  final CollectionReference collectionReference =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebasemessage);
  TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();
  StreamController<List<KontentMsg>> streamController = StreamController();
  final Firebasesetting firebasesetting = Firebasesetting();
  ScrollController scrollController = ScrollController();
  //String combinedDocId = "${fromUid}_${toUid}";
  Future<void> sendmessage() async {
    await collectionReference
        .doc(widget.docid)
        .collection(Firebaseconstant.firebasemessagelist)
        .add({
      'uid': widget.toid,
      'isipesan': controller.text,
      'jenispesan': "text",
      'waktu terkirim': Timestamp.now()
    });
  }

  Future<void> updatecontactmessage() async {
    await collectionReference
        .doc(widget.docid)
        .update({'last_time': Timestamp.now(), 'last_msg': controller.text});
  }

  List<Future<void>> futures = [];
  List<Future<void>> futures2 = [];
  Stream<List<KontentMsg>> getUserList() {
    collectionReference
        .doc(widget.docid)
        .collection(Firebaseconstant.firebasemessagelist)
        .orderBy("waktu terkirim", descending: true)
        .snapshots()
        .listen(
      (snapshot) {
        final kontentMsgList = snapshot.docs
            .map((document) => KontentMsg.fromfirestore(document))
            .toList();
        streamController.add(kontentMsgList);
      },
      onDone: () {
        streamController.close();
      },
    );

    return streamController.stream;
  }

  List<KontentMsg> kontent = [];
  Future<void> uploadimage() async {
    final pick = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pick != null) {
      final crop = await ImageCropper().cropImage(
        sourcePath: pick.path,
        cropStyle: CropStyle.rectangle,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
          ),
        ],
      );
      if (crop != null) {
        final FirebaseStorage firebaseStorage = FirebaseStorage.instance;
        var snapshot = await firebaseStorage
            .ref("image/${firebasesetting.currentuser!.uid}/${crop.path}")
            .putFile(File(crop.path));
        var url2 = await snapshot.ref.getDownloadURL();
        await sendpicture(url2);
        await updatepicturemessage(url2);
      }
    }
  }

  Future<void> sendpicture(String url2) async {
    await collectionReference
        .doc(widget.docid)
        .collection(Firebaseconstant.firebasemessagelist)
        .add({
      'uid': widget.toid,
      'isipesan': url2,
      'jenispesan': "image",
      'waktu terkirim': Timestamp.now()
    });
  }

  Future<void> updatepicturemessage(String url2) async {
    await collectionReference
        .doc(widget.docid)
        .update({'last_time': Timestamp.now(), 'last_msg': 'Gambar'});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserList();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    //streamController.close();
  }

  @override
  Widget build(BuildContext context) {
    // String format = DateFormat.Hm().format(widget.usermessagemain.dateTime);
    // final now = DateTime.now();
    // final today = DateTime(now.year, now.month, now.day);
    // final yesterday = DateTime(now.year, now.month, now.day - 1);
    // final tomorrow = DateTime(now.year, now.month, now.day + 1);

    // final dateToCheck = DateTime.now();
    // final aDate =
    //     DateTime(dateToCheck.year, dateToCheck.month, dateToCheck.day);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back)),
        title: InkWell(
          onTap: () => print("sdfs"),
          child: Container(
            width: 200,
            height: 70,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.blue,
                  backgroundImage: NetworkImage("${widget.toavatar}"),
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${widget.toname}",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
              onPressed: () => print("sdfs"),
              icon: const Icon(Icons.video_call)),
          IconButton(
              onPressed: () => print("sdf"),
              icon: const Icon(Icons.voice_chat)),
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                    value: 0,
                    onTap: () => print("sdf"),
                    child: const Text("Menu"))
              ];
            },
          )
        ],
      ),
      body: SafeArea(
        child: ConstrainedBox(
          constraints:
              BoxConstraints.expand(height: MediaQuery.of(context).size.height),
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 50),
                padding: const EdgeInsets.only(
                    top: 10, left: 15, right: 15, bottom: 10),
                color: Colors.blueAccent,
                child: StreamBuilder(
                  stream: getUserList(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                      kontent = snapshot.data!.reversed.toList();
                      print(kontent[0].tojson());
                      return ListView.builder(
                        itemCount: kontent.length,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Row(
                            mainAxisAlignment:
                                firebasesetting.currentuser?.uid !=
                                        kontent[index].uid
                                    ? MainAxisAlignment.end
                                    : MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                      maxWidth: 230, minHeight: 50),
                                  child: Container(
                                    margin: EdgeInsets.only(right: 10, top: 0),
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10))),
                                    child: kontent[index].jenispesan == "text"
                                        ? Text("${kontent[index].isipesan}")
                                        : ConstrainedBox(
                                            constraints:
                                                BoxConstraints(maxWidth: 90),
                                            child: GestureDetector(
                                              onTap: () => print("sdfsf"),
                                              child: kontent[index]
                                                      .isipesan
                                                      .isNotEmpty
                                                  ? CachedNetworkImage(
                                                      imageUrl:
                                                          "${kontent[index].isipesan}",
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          Icon(Icons.error),
                                                      placeholder: (context,
                                                              url) =>
                                                          CircularProgressIndicator(),
                                                    )
                                                  : SizedBox(),
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    } else if (snapshot.hasError && snapshot.data!.isEmpty) {
                      return Text("Belum Ada Percakapan");
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
              Positioned(
                bottom: 0,
                height: 60,
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 60,
                        width: MediaQuery.of(context).size.width - 100,
                        child: TextField(
                          controller: controller,
                          decoration: InputDecoration(hintText: "Type Message"),
                        ),
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        margin: EdgeInsets.only(left: 10),
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return SafeArea(
                                    child: Wrap(
                                  children: [
                                    ListTile(
                                      leading: Icon(Icons.photo_library),
                                      title: Text("Select From Gallery"),
                                      onTap: () async =>
                                          await uploadimage().then((value) {
                                        print("Foto Dikirim");
                                        Navigator.of(context).pop();
                                      }),
                                    ),
                                    ListTile(
                                      leading: Icon(Icons.photo_camera),
                                      title: Text("Select From Camera"),
                                      onTap: () => print("sdf"),
                                    )
                                  ],
                                ));
                              },
                            );
                          },
                          child: Icon(
                            Icons.photo,
                            size: 30,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                            color: Colors.blue, shape: BoxShape.circle),
                        margin: EdgeInsets.only(left: 10),
                        child: GestureDetector(
                          onTap: () async {
                            if (controller.text.isNotEmpty) {
                              await Future.wait([
                                sendmessage(),
                                updatecontactmessage(),
                              ]).then((value) {
                                print("Data Berhasil Ditambahkan");
                                controller.clear();
                              });
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Silahkan Isi Pesan"),
                                  duration: Duration(seconds: 1),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          },
                          child: Center(
                            child: Icon(
                              Icons.send,
                              size: 25,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
