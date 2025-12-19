import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRScreen extends StatelessWidget {
  const QRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency QR Code')),
      body: Center(
        child: QrImageView(
          data: 'RESQRA_UNIQUE_USER_ID_001',
          size: 220,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
