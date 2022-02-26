import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:http/http.dart' as http;
import 'dashboard.dart';


class aadhrpanverify extends StatefulWidget {
  final String aadharcard,pancard;
  const aadhrpanverify({Key key, this.aadharcard, this.pancard}) : super(key: key);

  @override
  _aadhrpanverifyState createState() => _aadhrpanverifyState();
}

class _aadhrpanverifyState extends State<aadhrpanverify> {


  TextEditingController mobileotp1 = TextEditingController();
  TextEditingController mobileotp2 = TextEditingController();
  TextEditingController mobileotp3 = TextEditingController();
  TextEditingController mobileotp4 = TextEditingController();
  TextEditingController mobileotp5 = TextEditingController();
  TextEditingController mobileotp6 = TextEditingController();
  TextEditingController aadharnumer = TextEditingController();


  bool _isloading = false;
  String txnid,clientid;

  Future<void> sendotpaadhar() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/Retailer/api/data/AadharVerificationOtpSent",{
      "aadhar":aadharnumer.text
    });
    final http.Response response = await http.get(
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
        _isloading = false;
      });
      var dataa = json.decode(response.body);
      var dataa1 = dataa["data"];
      var status = dataa["Status"];


      if(status == true){


        setState(() {
          clientid = dataa["clientId"];
          txnid = dataa["txnid"];
          otpvisioff = false;
        });


      }else{

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Invalid Aadhar Number.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }



    } else {
      throw Exception('Failed to load themes');
    }


  }

  Future<void> verifyotpaadhar(String otp) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/Retailer/api/data/AadharVerificationOtpVerify",{
      "client_id":clientid,
      "otp":otp,
      "txnid":txnid,
      "aadhar":aadharnumer.text
    });
    final http.Response response = await http.get(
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
      var dataa1 = dataa["data"];
      var status = dataa["Status"];

      if(status == true){


        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: "Aadhar Verification Done",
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
          content: Text("Invalid OTP.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }


    } else {
      throw Exception('Failed to load themes');
    }


  }

  void adddata(){
    setState(() {
      aadharnumer.text = widget.aadharcard;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    adddata();
  }

  bool otpvisioff = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 15,bottom: 15,),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [const Color(0xFFda0828),const Color(0xff141414),],
                        begin: FractionalOffset.centerLeft,
                        end: FractionalOffset.bottomRight,
                        tileMode: TileMode.clamp
                    )),
                child:Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        child: Container(
                          child: Container(
                            child: Stack(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 120,
                                            width: 120,
                                            padding: const EdgeInsets.all(20),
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
                                            child: Icon(Icons.warning,color: Colors.orange,size: 75,),
                                          ),
                                          SizedBox(height: 5,),
                                          Text("Aadhar Verification",style: TextStyle(color: TextColor,fontSize: 18,),)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.only(left: 10,right: 10,bottom: 10),
                child: Text("Dear User Your Aadhar Verification is Not Done. So Firtly Enter Your Aadhar Number.",style: TextStyle(fontSize: 15),textAlign: TextAlign.justify,),
              ),
              Visibility(
                visible: otpvisioff,
                child: InputTextField(
                  checkenable: aadharnumer.text == ""? true:false,
                  controller: aadharnumer,
                  keyBordType: TextInputType.number,
                  label: "Enter Your Aadhar Number",
                  labelStyle: TextStyle(color: Colors.black),
                  maxLength: 12,
                  obscureText: false,

                ),
                replacement: Container(
                  padding: EdgeInsets.all(10),
                  child: Container(
                    padding: EdgeInsets.only(
                        left: 5, right: 6, top: 8, bottom: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: Colors.black
                        )
                    ),
                    child: Column(
                      children: [
                        Text(
                          "OTP received on your Registered Mobile Number.",
                          style: TextStyle(
                              fontSize: 11,color:Colors.red,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                            child:Container(
                              height: 60,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(child: TextField(
                                    controller: mobileotp1,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                    onChanged: (value){
                                      if(value.length == 1){
                                        FocusScope.of(context).nextFocus();
                                      }
                                      else if(value.length == 0){
                                        FocusScope.of(context).previousFocus();
                                      }
                                    },
                                  )),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(child: TextField(
                                    textAlign: TextAlign.center,
                                    controller: mobileotp2,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                    onChanged: (value){
                                      if(value.length == 1){
                                        FocusScope.of(context).nextFocus();
                                      }
                                      else if(value.length == 0){
                                        FocusScope.of(context).previousFocus();
                                      }
                                    },
                                  )),
                                  SizedBox(width: 10),
                                  Expanded(child: TextField(
                                    textAlign: TextAlign.center,
                                    controller: mobileotp3,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                    onChanged: (value){
                                      if(value.length == 1){
                                        FocusScope.of(context).nextFocus();
                                      }
                                      else if(value.length == 0){
                                        FocusScope.of(context).previousFocus();
                                      }
                                    },
                                  )),
                                  SizedBox(width: 10),
                                  Expanded(child: TextField(
                                    textAlign: TextAlign.center,
                                    controller: mobileotp4,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                    onChanged: (value){
                                      if(value.length == 1){
                                        FocusScope.of(context).nextFocus();
                                      }
                                      else if(value.length == 0){
                                        FocusScope.of(context).previousFocus();
                                      }
                                    },
                                  )),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(child: TextField(
                                    controller: mobileotp5,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                    onChanged: (value){
                                      if(value.length == 1){
                                        FocusScope.of(context).nextFocus();
                                      }
                                      else if(value.length == 0){
                                        FocusScope.of(context).previousFocus();
                                      }
                                    },
                                  )),
                                  SizedBox(width: 10),
                                  Expanded(child: TextField(
                                    textAlign: TextAlign.center,
                                    controller: mobileotp6,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    cursorColor: PrimaryColor,
                                    cursorHeight: 20,
                                    decoration: InputDecoration(
                                      hintText: "-",
                                      counterText: '',
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: PrimaryColor.withOpacity(0.4),width: 2),
                                        borderRadius: BorderRadius.circular(3),

                                      ),

                                    ),
                                  )),
                                ],
                              ),
                            )
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                  visible: otpvisioff,
                  child: MainButtonSecodn(
                    color: SecondaryColor,
                    onPressed: () {

                        int aadharnum = aadharnumer.text.length;
                        
                        if(aadharnum < 12){

                        final snackBar2 = SnackBar(
                          backgroundColor: Colors.red[900],
                          content: Text("Enter Valid Aadhar Number.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                      }else{

                          setState(() {
                            _isloading = true;
                          });

                        sendotpaadhar();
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
                        :Text("Submit",
                      style: TextStyle(
                        color: TextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  replacement: Column(
                    children: [
                      MainButtonSecodn(
                        color: SecondaryColor,
                        onPressed: () {

                          if(mobileotp4.text == ""){

                            final snackBar2 = SnackBar(
                              backgroundColor: Colors.red[900],
                              content: Text("Enter Valid OTP.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                          }else{

                            String otpp = mobileotp1.text+mobileotp2.text+mobileotp3.text+mobileotp4.text+mobileotp5.text+mobileotp6.text;
                            setState(() {
                              _isloading = true;
                            });

                            verifyotpaadhar(otpp);
                          }




                        },
                        btnText:  _isloading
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
                            : Text("Submit OTP",
                          style: TextStyle(
                            color: TextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 10,left: 5),
                        child:GestureDetector(
                          onTap: (){
                            setState(() {
                              otpvisioff = true;
                              _isloading = false;
                              mobileotp1.clear();
                              mobileotp2.clear();
                              mobileotp3.clear();
                              mobileotp4.clear();
                              mobileotp5.clear();
                              mobileotp6.clear();
                            });
                          },
                          child: Row(
                            children: [
                              Icon(Icons.arrow_back,color: Colors.black,),
                              Text("Back",style: TextStyle(fontSize: 16),)
                            ],
                          ),
                        ),
                      )
                    ],
                  ),)
            ],
          ),
        ),
      ),
    );
  }
}
