import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:messageapp/bottomnavbar.dart';
import 'package:messageapp/firebaseconst.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/login.dart';

class Setupprofile extends StatefulWidget {
  const Setupprofile({super.key});

  @override
  State<Setupprofile> createState() => _SetupprofileState();
}

class _SetupprofileState extends State<Setupprofile> {
  String image = "";
  String? url;
  bool isupdate = false;
  final CollectionReference collectionReference =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebaseuser);
  TextEditingController aboutme = TextEditingController();
  TextEditingController userbaru = TextEditingController();
  Firebasesetting firebasesetting = Firebasesetting();
  Future updatefromauth({required String name, required String url2}) async {
    final update = Future.wait([
      firebasesetting.currentuser!.updateDisplayName(name),
      firebasesetting.currentuser!.updatePhotoURL(url2),
    ]);
    await update;
  }

  Future adduserdata() async {
    await collectionReference.doc(Firebasesetting().currentuser!.uid).set({
      "Status": aboutme.text,
      "namauser": userbaru.text,
      "Urlphotoprofile": image,
      "id": firebasesetting.currentuser!.uid,
      "lokasi": "",
      "fcm": "",
      "waktu daftar": Timestamp.now(),
    });
  }

  Future uploadimage() async {
    final pick = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pick != null) {
      final crop = await ImageCropper().cropImage(
        sourcePath: pick.path,
        cropStyle: CropStyle.circle,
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
        setState(() {
          image = url2;
          isupdate = !isupdate;
        });
        print(image);
      }
    }
  }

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
                left: size.width * 0.35,
                top: size.height * 0.25,
                child: const Text(
                  "Setup Profile",
                  style: TextStyle(
                      fontSize: 19,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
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
                  left: size.width * 0.3,
                  top: size.height * 0.37,
                  child: CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.green,
                    backgroundImage: isupdate
                        ? NetworkImage(image)
                        : AssetImage("lib/asset/image/user.png")
                            as ImageProvider,
                  )),
              Positioned(
                left: size.width * 0.23,
                top: size.height * 0.29,
                child: const Text(
                  "Please Setup Your Profile To ",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                top: size.height * 0.54,
                right: size.width * 0.33,
                child: GestureDetector(
                  onTap: () async => uploadimage(),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(Icons.camera),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: size.width * 0.17,
                top: size.height * 0.32,
                child: const Text(
                  "Complete Registration New Account ",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Positioned(
                left: 0,
                bottom: size.height * 0.15,
                child: Container(
                  height: 150,
                  width: size.width * 0.8,
                  decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      //boxShadow: [BoxShadow(blurRadius: 25)],
                      borderRadius: BorderRadius.only(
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
                          controller: userbaru,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter Your Profile Name",
                              icon: Icon(Icons.person)),
                        ),
                      ),
                      Divider(
                        color: Colors.black.withOpacity(0.4),
                        thickness: 1,
                      ),
                      SizedBox(
                        height: 13,
                      ),
                      Container(
                        height: 50,
                        width: size.width * 0.7,
                        child: TextField(
                          controller: aboutme,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter Your Status ",
                              icon: Icon(Icons.lock)),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                  right: size.width * 0.13,
                  bottom: size.height * 0.21,
                  child: GestureDetector(
                    onTap: () async => await Future.wait([
                      adduserdata(),
                      updatefromauth(name: userbaru.text, url2: image)
                    ]).then(
                        (value) => Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => Mainbottomnavbar(),
                            ))),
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
