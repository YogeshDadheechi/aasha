
//@dart = 2.9
import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'package:http/http.dart'as http;

class AEPS2StatusCheck extends StatefulWidget {
  const AEPS2StatusCheck({Key key}) : super(key: key);

  @override
  State<AEPS2StatusCheck> createState() => _AEPS2StatusCheckState();
}

class _AEPS2StatusCheckState extends State<AEPS2StatusCheck> {

  TextEditingController MobileOTPController = TextEditingController();

  bool _isloading = false;
  String otpReffId ,hasId;

  Future<void> sendOtpMobile() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/AEPS/sendOtpForOutlet");
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var status = dataa["status"];
      var msz = dataa["message"];
      otpReffId = dataa["otpReferenceID"].toString();
      hasId = dataa["hash"].toString();

      if(status == true){

        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text("OTP Send SuccessFully",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }else{
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }

    } else {
      throw Exception('Failed to load themes');
    }


  }

  Future<void> verifyOtpMobile(String otp1,String otpReff1,String hashId1) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/AEPS/Aeps2VerifyOtp",{
      "otp":otp1,
      "otpReferenceID":otpReff1,
      "hash":hashId1,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {

      setState(() {
        _isloading=false;
      });
      var dataa = json.decode(response.body);
      var status = dataa["status"];
      var msz = dataa["message"];

      if(status == true){

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: "AEPS2 Verification Done",
          title: "Success",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => Dashboard()));
          },
        );

      }else{

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz.toString(),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }

    } else {
      throw Exception('Failed to load themes');
    }


  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    sendOtpMobile();

  }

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
                      Container(
                        height: 100,
                        width: 100,
                        padding: const EdgeInsets.all(0),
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
                        child: Icon(Icons.report_gmailerrorred_outlined,color: Colors.orange,size: 90,),
                      ),
                      SizedBox(height: 10,),
                      Text("AEPS 2 Registeration !",style: TextStyle(color: TextColor,fontSize: 22,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Container(
                        child: Text("Note:- Dear Business Partner Your AEPS2 Verification is due. For business purpose we need instant verification. Click to verify now if you want to stay with us.",
                          overflow: TextOverflow.clip,
                          textAlign: TextAlign.justify,
                          style: TextStyle(
                              color: Colors.orange,
                              fontSize: 12
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top:10,bottom: 0,),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InputTextField(
                               controller: MobileOTPController,
                               keyBordType: TextInputType.number,
                               maxLength: 6,
                               labelStyle: TextStyle(color: PrimaryColor),
                               label: "Enter OTP",
                               obscureText: false,
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                Column(
                  children: [
                    MainButtonSecodn(
                      color: SecondaryColor,
                      onPressed: () {
                        int mobileNumber = MobileOTPController.text.length;
                        if(mobileNumber < 6){
                          final snackBar2 = SnackBar(
                            backgroundColor: Colors.red[900],
                            content: Text("Enter Valid OTP.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                        }else{

                          setState(() {
                            _isloading = true;
                          });

                          verifyOtpMobile(MobileOTPController.text,otpReffId,hasId);
                        }

                      },
                      btnText:_isloading
                          ? Center(
                        child: SizedBox(
                          height: 20,
                          child: LinearProgressIndicator(
                            backgroundColor: PrimaryColor,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        ),
                      )
                          :Text("Verify Now",
                        style: TextStyle(
                          color: TextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 20,left: 5),
                      child: GestureDetector(
                        onTap: (){

                          final storage = new FlutterSecureStorage();
                          storage.deleteAll();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => LoginPage()),
                          );

                        },
                        child: Row(
                          children: [
                            Icon(Icons.arrow_back,color: Colors.black,),
                            Text("Logout",style: TextStyle(fontSize: 16),)
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
