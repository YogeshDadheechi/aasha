import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OtherServices extends StatefulWidget {
  const OtherServices({Key key}) : super(key: key);

  @override
  _OtherServicesState createState() => _OtherServicesState();
}

class _OtherServicesState extends State<OtherServices> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                alignment: Alignment.center,
                child: Text("Coming Soon ....",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),))
          ],
        ),
      ),
    );
  }
}
