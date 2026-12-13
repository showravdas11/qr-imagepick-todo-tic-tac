import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRCode extends StatefulWidget {
  const QRCode({super.key});

  @override
  State<QRCode> createState() => _QRCodeState();
}

class _QRCodeState extends State<QRCode> {
  // Text Controller
  TextEditingController controller = TextEditingController();
  // QR Data
  String qrData = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("QR Code Generator"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            SizedBox(height: 30),
            // Text Field
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter Text or URL",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            // Generate Button
            ElevatedButton(
              onPressed: () {
                setState(() {
                  qrData = controller.text;
                });
              },
              child: Text("Generate QR Code"),
            ),

            SizedBox(height: 30),

            // QR Code Display
            if (qrData.isNotEmpty)
              QrImageView(
                data: qrData,
                version: QrVersions.auto,
                size: 220,
                backgroundColor: const Color.fromARGB(255, 255, 0, 0),
              ),

            Text('hhghgjhghjg'),
          ],
        ),
      ),
    );
  }
}
