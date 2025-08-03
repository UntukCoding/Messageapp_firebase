import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:messageapp/firebaseconst.dart';
import 'package:messageapp/firebasesetting.dart';
import 'package:messageapp/messageuser.dart';
import 'package:messageapp/model/chatviewmodel.dart';

class Contactuser extends StatefulWidget {
  const Contactuser({super.key});

  @override
  State<Contactuser> createState() => _ContactuserState();
}

class _ContactuserState extends State<Contactuser> {
  List<Datauser> contact = [];
  List<Msg> msg = [];
  String docid = '';
  Firebasesetting firebasesetting = Firebasesetting();
  final CollectionReference collectionReference =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebaseuser);
  final CollectionReference collectionReference2 =
      FirebaseFirestore.instance.collection(Firebaseconstant.firebasemessage);
  Stream<List<Datauser>> getUserList() {
    return collectionReference
        .where('id', isNotEqualTo: firebasesetting.currentuser?.uid)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => Datauser.fromfirebase(e)).toList());
  }

  Future<void> getaddmessage({
    required String fromuid,
    required String touid,
    required String fromname,
    required String toname,
    required String fromavatar,
    required String toavatar,
    required String lastmsgl,
    required Timestamp timestamp,
    required int msgnum,
  }) async {
    await collectionReference2.doc().set({
      'from_uid': fromuid,
      'to_uid': touid,
      'from_name': fromname,
      'to_name': toname,
      'from_avatar': fromavatar,
      'to_avatar': toavatar,
      'last_msg': lastmsgl,
      'last_time': timestamp,
      'msg_num': msgnum
    });
  }

  Future<void> readandsenddata() async {}
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40))),
      child: Column(
        children: [
          Container(
            height: 80,
            width: MediaQuery.of(context).size.width,
            color: Colors.purpleAccent,
            child: const Center(
              child: Text(
                "Contact",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: getUserList(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  contact = snapshot.data!;
                  print(contact[0].tojson());
                  return RefreshIndicator(
                    onRefresh: () async => getUserList(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 2.4, vertical: 0.2),
                      child: ScrollConfiguration(
                        behavior:
                            const ScrollBehavior().copyWith(overscroll: false),
                        child: ListView.separated(
                          itemCount: contact.length,
                          //shrinkWrap: true,
                          physics: AlwaysScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () async {
                                QuerySnapshot querySnapshot =
                                    await collectionReference2.get();
                                if (querySnapshot.docs.isNotEmpty &&
                                    firebasesetting.currentuser!.uid.hashCode >=
                                        contact[index].id.hashCode) {
                                  docid =
                                      "${contact[index].id.hashCode}-${firebasesetting.currentuser!.uid.hashCode}";
                                  print(docid);
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => IsiMessagesuer(
                                        docid: docid,
                                        toid: contact[index].id,
                                        toname: contact[index].namauser,
                                        toavatar: contact[index].url),
                                  ));
                                } else {
                                  docid =
                                      "${firebasesetting.currentuser!.uid.hashCode}-${contact[index].id.hashCode}";
                                  await collectionReference2.doc(docid).set({
                                    'iddoc': docid,
                                    'from_uid':
                                        firebasesetting.currentuser!.uid,
                                    'to_uid': contact[index].id,
                                    'from_name': firebasesetting
                                        .currentuser!.displayName,
                                    'to_name': contact[index].namauser,
                                    'from_avatar':
                                        firebasesetting.currentuser!.photoURL,
                                    'to_avatar': contact[index].url,
                                    'last_msg': "",
                                    'last_time': Timestamp.now(),
                                    'msg_num': 0
                                  }).then((value) {
                                    // ignore: use_build_context_synchronously
                                    print(docid);
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => IsiMessagesuer(
                                          docid: docid,
                                          toid: contact[index].id,
                                          toname: contact[index].namauser,
                                          toavatar: contact[index].url),
                                    ));
                                  });
                                }
                              },
                              child: ListTile(
                                leading: CircleAvatar(
                                  radius: 20,
                                  backgroundImage:
                                      NetworkImage(contact[index].url),
                                ),
                                tileColor: Colors.green,
                                title: Text(contact[index].namauser),
                                subtitle: Text(contact[index].status),
                                //onTap: () => print("sfduydhf"),
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Divider(
                              thickness: 0.2,
                              color: Colors.black,
                            );
                          },
                        ),
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Text("got error ${snapshot.error}");
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
