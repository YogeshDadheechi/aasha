import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';

class DataConnectionLost extends StatefulWidget {
  const DataConnectionLost({Key key}) : super(key: key);

  @override
  _DataConnectionLostState createState() => _DataConnectionLostState();
}

class _DataConnectionLostState extends State<DataConnectionLost> with SingleTickerProviderStateMixin {


   AnimationController _controller;
   Animation _animation;
   Path _path;

  @override
  void initState() {
    _controller = AnimationController(vsync: this,duration: Duration(milliseconds: 5000));
    super.initState();
    _animation = Tween(begin: 0.0,end: 1.0).animate(_controller)
      ..addListener((){
        setState(() {
        });
      });
    _controller.repeat(reverse: true);
    _path  = drawPath();
  }


  Future<String> dataconnection() async{

    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {

       /* Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => Dashboard()));*/
        Navigator.pop(context,true);
      }
    } on SocketException catch (_) {

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => DataConnectionLost()));


    }
  }
   _getRequests()async{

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
                                  SizedBox(height: 10,),
                                  Container(
                                      width: 100,
                                      height: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Transform.translate(
                                        offset: Offset(0,-5),
                                        child: Center(
                                          child:Image(
                                            width: 70,
                                            image: AssetImage('assets/complain.png'),
                                          ) ,
                                        ),
                                      )
                                  ),
                                  SizedBox(height: 10,),
                                  Column(
                                    children: [
                                      Text("Connection Lost !",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: Colors.white),),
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
                )
              ],

            ),
          ),

        ),
      ),
    );
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Path drawPath(){
    Size size = Size(300,180);
    Path path = Path();
    path.moveTo(0, size.height / 2);
    path.quadraticBezierTo(size.width / 2, size.height, size.width, size.height / 2);
    return path;
  }


  Offset calculate(value) {
    PathMetrics pathMetrics = _path.computeMetrics();
    PathMetric pathMetric = pathMetrics.elementAt(0);
    value = pathMetric.length * value;
    Tangent pos = pathMetric.getTangentForOffset(value);
    return pos.position;
  }

}