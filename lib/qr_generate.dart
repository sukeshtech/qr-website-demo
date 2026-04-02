import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class QRGenerate extends StatelessWidget {
  final String email;
  const QRGenerate(this.email, {super.key});

  void saveQR() {
    FirebaseFirestore.instance.collection('qr_codes').add({
      'email': email,
      'data': email,
      'time': DateTime.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          QrImageView(data: email, size: 200),

          const SizedBox(height: 20),

          ElevatedButton(onPressed: saveQR, child: const Text("Save QR")),
        ],
      ),
    );
  }
}
