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


class pancardverf extends StatefulWidget {
  final String aadharcard,pancard;
  const pancardverf({Key key, this.aadharcard, this.pancard}) : super(key: key);

  @override
  _pancardverfState createState() => _pancardverfState();
}

class _pancardverfState extends State<pancardverf> {



  TextEditingController aadharnumer = TextEditingController();


  bool _isloading = false;

  Future<void> verifypancard() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/Retailer/api/data/PanVerification",{
      "pancard":aadharnumer.text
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

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: "Pan Verification Done",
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
          content: Text("Invalid Pancard Number.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }



    } else {
      throw Exception('Failed to load themes');
    }


  }

  void adddata(){
    setState(() {
      aadharnumer.text = widget.pancard;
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
                                          Text("Pancard Verification",style: TextStyle(color: TextColor,fontSize: 18,),)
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
                child: Text("Dear User Your Pancard Verification is Not Done. So Firtly Enter Your Aadhar Number.",style: TextStyle(fontSize: 15),textAlign: TextAlign.justify,),
              ),
              Container(
                child: InputTextField(
                  checkenable: aadharnumer.text == ""? true:false,
                  controller: aadharnumer,
                  keyBordType: TextInputType.text,
                  label: "Enter Your Pan Number",
                  labelStyle: TextStyle(color: Colors.black),
                  maxLength: 10,
                  obscureText: false,

                ),
              ),
              MainButtonSecodn(
                color: SecondaryColor,
                onPressed: () {

                  int aadharnum = aadharnumer.text.length;

                  if(aadharnum < 10){

                    final snackBar2 = SnackBar(
                      backgroundColor: Colors.red[900],
                      content: Text("Enter Valid Pancard Number.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);


                  }else{

                    setState(() {
                      _isloading = true;
                    });

                    verifypancard();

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
            ],
          ),
        ),
      ),
    );
  }
}
