import 'package:flutter/material.dart';
import 'qr_generate.dart';
import 'qr_history.dart';

class StudentPage extends StatelessWidget {
  final String email;
  const StudentPage(this.email, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            child: const Text("Generate QR"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QRGenerate(email)),
              );
            },
          ),

          ElevatedButton(
            child: const Text("View QR History"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QRHistory(email)),
              );
            },
          ),
        ],
      ),
    );
  }
}
