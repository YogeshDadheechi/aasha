//@dart = 2.9
import 'dart:convert';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/AxisAccount/Accountopeninhhistory.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../login/login.dart';
import '../../../../../dashboard.dart';


class AxisAccountOpening extends StatefulWidget {
  @override
  _AxisAccountOpeningState createState() => _AxisAccountOpeningState();
}

class _AxisAccountOpeningState extends State<AxisAccountOpening> with SingleTickerProviderStateMixin {


  _launchURL(String weburl) async {
    //const url = '$weburl';
    if (await canLaunch(weburl)) {
      await launch(weburl);
    } else {
      throw 'Could not launch $weburl';
    }
  }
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

  TextEditingController fstname = TextEditingController();
  TextEditingController lstname = TextEditingController();
  TextEditingController emailid = TextEditingController();
  TextEditingController mobilenum = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController pincode = TextEditingController();

  Future<void> Registeraccount() async {
    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var firmname = prefs.getString("firmname");


    Map map = {
      "fname":fstname.text,
      "lname":lstname.text,
      "email":emailid.text,
      "mobile":mobilenum.text,
      "dob":dob.text,
      "pincode":pincode.text,
      "firmname":firmname
    };

    String body = json.encode(map);

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/RegisterSavingAccount");

    final http.Response response = await http.post(url,
      headers: {
        "Content-type": "application/json",
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
        body: body
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      setState(() {
        _isloading = false;
      });
      var dataa = json.decode(response.body);
      print(dataa);
      var status = dataa["status"];
      var msz = dataa["message"];

      if(status == true){

        var url = dataa["url"];
        _launchURL(url);
        //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AxisAccountOpening()));

      }else {

        final snackBar3 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar3);

      }

    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  bool _isloading = false;
  GlobalKey _scaffold = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Material(
        child: SafeArea(
          child: Scaffold(
            key: _scaffold,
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
                          "Note:- Please enter correct information as per customer / consumer  KYC documents below.",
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
                                          controller: fstname,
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
                                          controller: lstname,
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
                                          controller: emailid,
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
                                          controller: mobilenum,
                                          keyboardType: TextInputType.number,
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
                                          controller: dob,
                                          keyboardType: TextInputType.number,
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Customer Date Of Birth YYYY-MM-DD",
                                            isCollapsed: true,
                                            labelStyle: TextStyle(color: PrimaryColor),
                                            contentPadding: EdgeInsets.only(top: 12,bottom: 12,left: 10,right: 10,),
                                          ),
                                        ),
                                      ),
                                    SizedBox(height:10),
                                    Container(
                                        child: TextFormField(
                                          controller: pincode,
                                          keyboardType: TextInputType.number,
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


                        if(fstname.text == "" || lstname.text == "" || emailid.text =="" || mobilenum.text.length < 10 || dob.text == "" || pincode.text.length < 6){


                          final snackBar2 = SnackBar(
                            backgroundColor: Colors.red[900],
                            content: Text("Please Enter ALL The Valid Details" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                        }else{

                          setState(() {
                            _isloading = true;
                          });

                          Registeraccount();

                        }

                      },
                      color: SecondaryColor,
                      btnText: _isloading
                          ? Center(
                        child: SizedBox(
                          height: 20,
                          child: LinearProgressIndicator(
                            backgroundColor: SecondaryColor,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        ),
                      )
                          :Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Text("Submit",textAlign: TextAlign.center,style: TextStyle(color: TextColor,fontSize: 18,),)
                          ),
                        ],
                      )
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Accopenhistory()));
                    },
                    child: Container(
                      margin: EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("Account Opening History",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                          Icon(Icons.double_arrow_rounded)
                        ],
                      ),
                    ),
                  )

                ],
              ),
            ),
          ),
        ),
      ),
      onWillPop: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => Dashboard()));
      },
    );

  }
}
