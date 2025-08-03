import 'package:cloud_firestore/cloud_firestore.dart';

class Usermessagemain {
  final String photourl;
  final String username;
  final String isipesan;
  final DateTime dateTime;
  final bool issent;

  Usermessagemain(
      {required this.photourl,
      required this.username,
      required this.isipesan,
      required this.dateTime,
      required this.issent});
}

class IsiPesanlengkapuser {
  final String isiusrchat;
  final String photourl;
  final String namauser;
  final DateTime dateTime;
  final bool issent;
  IsiPesanlengkapuser(
      {required this.isiusrchat,
      required this.photourl,
      required this.namauser,
      required this.dateTime,
      required this.issent});
}

class Datauser {
  final String id;
  final String status;
  final String url;
  final String? fcm;
  final String? lokasi;
  final String namauser;
  final Timestamp waktudaftar;
  const Datauser(
      {required this.status,
      required this.url,
      this.fcm,
      required this.id,
      this.lokasi,
      required this.namauser,
      required this.waktudaftar});
  factory Datauser.fromfirebase(DocumentSnapshot documentSnapshot) => Datauser(
      status: documentSnapshot['Status'],
      url: documentSnapshot['Urlphotoprofile'],
      fcm: documentSnapshot['fcm'],
      id: documentSnapshot['id'],
      lokasi: documentSnapshot['lokasi'],
      namauser: documentSnapshot['namauser'],
      waktudaftar: documentSnapshot['waktu daftar']);

  Map<String, dynamic> tojson() => {
        'Status': status,
        'Urlphotoprofile': url,
        'fcm': fcm,
        'id': id,
        'lokasi': lokasi,
        'namauser': namauser,
        'waktu daftar': waktudaftar,
      };
}

class Msg {
  final String? fromuid;
  final String? touid;
  final String? idoc;
  final String? fromname;
  final String? toname;
  final String? fromavatar;
  final String? toavatar;
  final String? lastmsgl;
  final Timestamp? timestamp;
  final int? msgnum;
  Msg(
      {required this.fromuid,
      required this.touid,
      // ignore: non_constant_identifier_names
      required this.idoc,
      required this.fromname,
      required this.toname,
      required this.fromavatar,
      required this.toavatar,
      required this.lastmsgl,
      required this.timestamp,
      required this.msgnum});
  factory Msg.fromfirestore(DocumentSnapshot documentSnapshot) => Msg(
      idoc: documentSnapshot.id,
      fromuid: documentSnapshot['from_uid'],
      touid: documentSnapshot['to_uid'],
      fromname: documentSnapshot['from_name'],
      toname: documentSnapshot['to_name'],
      fromavatar: documentSnapshot['from_avatar'],
      toavatar: documentSnapshot['to_avatar'],
      lastmsgl: documentSnapshot['last_msg'],
      timestamp: documentSnapshot['last_time'],
      msgnum: documentSnapshot['msg_num']);
  Map<String, dynamic> tojson() => {
        'iddoc': idoc,
        'from_uid': fromuid,
        'to_uid': touid,
        'from_name': fromname,
        'to_name': toname,
        'from_avatar': fromavatar,
        'to_avatar': toavatar,
        'last_msg': lastmsgl,
        'last_time': timestamp,
        'msg_num': msgnum
      };
}

class KontentMsg {
  final String uid;
  final String isipesan;
  final String jenispesan;
  final Timestamp timestamp;
  KontentMsg(
      {required this.uid,
      required this.isipesan,
      required this.jenispesan,
      required this.timestamp});
  factory KontentMsg.fromfirestore(DocumentSnapshot documentSnapshot) =>
      KontentMsg(
          uid: documentSnapshot['uid'],
          isipesan: documentSnapshot['isipesan'],
          jenispesan: documentSnapshot['jenispesan'],
          timestamp: documentSnapshot['waktu terkirim']);
  Map<String, dynamic> tojson() => {
        'uid': uid,
        'isipesan': isipesan,
        'jenispesan': jenispesan,
        'waktu terkirim': timestamp
      };
}
