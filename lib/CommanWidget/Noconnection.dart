//@dart=2.9
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/login/login.dart';

import 'buttons.dart';

class DataConnectionLost extends StatefulWidget {
  const DataConnectionLost({Key key}) : super(key: key);

  @override
  _DataConnectionLostState createState() => _DataConnectionLostState();
}

class _DataConnectionLostState extends  State<DataConnectionLost> with SingleTickerProviderStateMixin {


  Future<String> dataconnection() async{

    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));

      }
    } on SocketException catch (_) {

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DataConnectionLost()));

    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {

    return Material(
      child: SafeArea(
        child: Container(
          color:PrimaryColor,
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: Row(
                    children: [
                      Expanded(
                          child:Container(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 10,),
                                  SizedBox(
                                    height: 10,),
                                  Column(
                                    children: [
                                      Text("Connection Lost !",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: TextColor),),
                                      SizedBox(height: 10,),
                                      Text("Please Re-Check Your Internet Connection",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: SecondaryColor),),
                                    ],
                                  )
                                ],
                              ))

                      )
                    ],
                  ),
                ),
                Expanded(
                    child: Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 10,right: 10),
                            width: MediaQuery.of(context).size.width,
                            child: Image(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/network.png"),
                            ),
                          ),
                        ],
                      ),
                    )
                ),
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
          ),

        ),
      ),
    );
  }

}