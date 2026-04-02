import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRHistory extends StatelessWidget {
  final String email;
  const QRHistory(this.email, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("QR History")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('qr_codes')
            .where('email', isEqualTo: email)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: QrImageView(data: docs[i]['data'], size: 100),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
