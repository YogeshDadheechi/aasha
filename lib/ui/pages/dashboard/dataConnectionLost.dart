import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';

class DataConnectionLost extends StatefulWidget {
  const DataConnectionLost({Key key}) : super(key: key);

  @override
  _DataConnectionLostState createState() => _DataConnectionLostState();
}

class _DataConnectionLostState extends State<DataConnectionLost> {

  Future<String> dataconnection() async{

    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {

       /* Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => Dashboard()));*/
        Navigator.pop(context);
      }
    } on SocketException catch (_) {

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => DataConnectionLost()));


    }
  }


  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image:AssetImage("assets/network_Error.gif"),
            fit: BoxFit.cover
          )
        ),
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                  child: Container(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Lost Network Connection",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    ],
                  ))),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                       Expanded(
                         child: MainButton(
                           onPressed: (){

                             dataconnection();

                           },
                           color: SecondaryColor,
                           btnText: "Retry",
                         ),
                       )
                      ],
                    ),
                  ),
                ],
              ),
            )
            ],

          ),
        ),

      ),
    );
  }
}
