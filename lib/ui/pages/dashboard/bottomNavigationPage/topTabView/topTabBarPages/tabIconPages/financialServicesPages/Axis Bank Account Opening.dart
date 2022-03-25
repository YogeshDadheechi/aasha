import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';

import '../../../../../dashboard.dart';


class AxisAccountOpening extends StatefulWidget {
  @override
  _AxisAccountOpeningState createState() => _AxisAccountOpeningState();
}
Future<void> _launched;


class _AxisAccountOpeningState extends State<AxisAccountOpening> with SingleTickerProviderStateMixin {

  AnimationController animationController;

  @override

  Animatable<Color> background = TweenSequence<Color>([
    TweenSequenceItem(
      weight: 1.0,
      tween: ColorTween(
        begin: Colors.red,
        end: Colors.white,
      ),
    ),
    TweenSequenceItem(
      weight: 1.0,
      tween: ColorTween(
        begin: Colors.white,
        end: Colors.red,
      ),
    ),
  ]);
  void initState() {
    // TODO: implement initState
    super.initState();
  animationController = AnimationController(
  duration: const Duration(seconds: 2),
  vsync: this,
  )..repeat();
  }

  bool editbtn2 = true;
  bool savebtn2 = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10,top: 15,bottom: 15),
                  decoration: BoxDecoration(
                    color: PrimaryColor.withOpacity(0.9),
                  ),
                  child:Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                alignment: Alignment.center,
                                child: Column(
                                  children: [
                                    Container(
                                      height: 100,
                                      width: 100,
                                      padding: const EdgeInsets.all(15),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 1,
                                            color: TextColor,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            const Radius.circular(100),
                                          ),
                                          color: TextColor
                                      ),
                                      child:Image.asset('assets/pngImages/accountaxisbank.jpg',fit: BoxFit.fill,height: 50,),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            child:IconButton(
                              onPressed:(){
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));
                              },
                              icon: Icon(Icons.arrow_back,color: SecondaryColor,),

                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Text("Axis Bank Saving Account Opening",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      AnimatedBuilder(
                      animation: animationController,
                      builder: (context, child) {
                      return Container(
                      child: Text(
                        "Note:- Please enter correct information as per customer / consumer  KYC documents below",
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                            color: background.evaluate(
                                AlwaysStoppedAnimation(animationController.value)),
                            fontSize: 16.8
                        ),
                      ),
                    );
                  }
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),

                Visibility(
                  visible: editbtn2,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10,),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: TextColor.withOpacity(0.5),
                        padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 7, bottom: 7),

                              child: Column(
                                children: [
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Customer First Name",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                  SizedBox(height:10),
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: PrimaryColor,
                                        ),
                                        decoration: InputDecoration(
                                          labelText:"Customer Last Name",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 7, bottom: 7),

                              child: Column(
                                children: [
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Customer Email ID",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                  SizedBox(height:10),
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: PrimaryColor,
                                        ),
                                        decoration: InputDecoration(
                                          labelText:"Customer Mobile NO.",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 7, bottom: 7),
                              child: Column(
                                children: [
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Customer Date Of Birth",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                  SizedBox(height:10),
                                  Container(
                                      child: TextFormField(
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: PrimaryColor,
                                        ),
                                        decoration: InputDecoration(
                                          labelText:"Area Pin Code",
                                          isCollapsed: true,
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),


                MainButtonSecodn(
                    onPressed:() async{
                      setState(() {
                      });
                    },
                    color: SecondaryColor,
                    btnText:Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            child: Text("Submit",textAlign: TextAlign.center,style: TextStyle(color: TextColor,fontSize: 18,),)
                        ),
                      ],
                    )
                ),




              ],
            ),
          ),
        ),
      ),
    );

  }
}
