
import '../ThemeColor/Color.dart';
import 'first.dart';
import 'second.dart';
import 'package:flutter/material.dart';


class qrPage extends StatefulWidget {
  @override
  _qrPageState createState() => _qrPageState();
}

class _qrPageState extends State<qrPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: PrimaryColor,
        // bottom: const TabBar(
        //   tabs: [
            // Tab(
            //   icon: Icon(
            //     Icons.qr_code,
            //     size: 40,
            //   ),
            // ),
            // Tab(
            //   icon: Icon(
            //     Icons.qr_code_scanner,
            //     size: 40,
            //   ),
            // ),
          // ],
        // ),
        title: Text(
          '  QR / Barcode Scanner',
        ),
      ),
      body: Container(
        child: Second(),
          // First(),


      ),
    );
  }
}