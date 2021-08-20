import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/IntroSliderPages/AppSignUpButton.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/dmtPages/registerSender.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class Addnewupid extends StatefulWidget {
  const Addnewupid({Key key}) : super(key: key);

  @override
  _AddnewupidState createState() => _AddnewupidState();
}

class _AddnewupidState extends State<Addnewupid> {

  String bankhint = "Select Your Bank";
  String ifschint = "IFSC Code";
  bool _isloading = false;
  List Banklist = [];
  var sendnum,remmid;
  bool verifybtn = true;
  bool reverifybtn = false;
  bool addaccbtn = false;
  bool ifsccodr = false;
  bool btnclick = false;
  bool banklistttt = false;
  bool accnovis = false;
  bool verfybtnnn = false;
  var unqid,androidid;

  bool _validate = false;



  Future<void> addbeneficiary(String name, String accno, String ifsc, String sendnum, String remid) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/Money/api/Money/AddNewRecipient", {
      "Name": name,
      "AccountNo": accno,
      "IFSC":ifsc,
      "Mobile": "",
      "SenderNo": sendnum,
      "remitterid": remid,
      "ifscoriginal": ifsc,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        _isloading = false;

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      _isloading = false;
      var data = json.decode(response.body);
      var result = data["RESULT"];
      var msz = data["ADDINFO"];

      if(result == "0"){

        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText:getTranslated(context, 'ok'),
                color: Colors.green,
                description: getTranslated(context, 'Beneficiary Add Successfully'),
                title: getTranslated(context, 'Success'),
                icon: Icons.check_circle,
                onpress: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RegisterSenderPage()));},
              );

            });

      }else{

        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                  buttonText:getTranslated(context, 'ok'),
                  color: Colors.red,
                  description: msz,
                  title: result,
                  icon: Icons.dangerous,
                  onpress: () {
                    Navigator.of(context).pop();
                  }
              );

            });
      }

    } else {
      throw Exception('Failed');
    }
  }

  Future<void> verifyaccount(String number, String ifsc, String accno, String bankname, String uniqueid, String imei) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var userid = await storage.read(key: "userId");

    var url = new Uri.http("api.vastwebindia.com", "/Money/api/Money/mmmn2", {
      "mb": number,
      "iff": ifsc,
      "cd":"",
      "bno": accno,
      "mal": userid,
      "sk": uniqueid,
      "pi": imei,
      "kk": "RJUPM12131",
      "bankName": bankname,
      "kyc": "",
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        _isloading = false;

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      _isloading = false;
      var data = json.decode(response.body);
      var result = data["RESULT"];
      var addinfo = data["ADDINFO"];

      if(result == "0"){

        var bename = data["ADDINFO"]["data"]["benename"];
        var verify = data["ADDINFO"]["data"]["verification_status"];
        var local = data["ADDINFO"]["Local"];

        if(verify == "VERIFIED"){

          setState(() {
            verfybtnnn = true;
          });

        }else{
          setState(() {
            verfybtnnn = false;
          });

        }

        if(local == "Local"){

          setState(() {
            reverifybtn = true;
            verifybtn = false;
            addaccbtn = false;
          });

        }else{

          setState(() {
            namecontroller.text = bename;
            _isloading = false;
            verifybtn = false;
            addaccbtn = true;
          });

          /* showDialog(
              context: context,
              builder: (BuildContext context) {
                return CustomDialog(
                  buttonText:getTranslated(context, 'ok'),
                  color: Colors.green,
                  description: "Account Verify Successfully",
                  title: getTranslated(context, 'Success'),
                  icon: Icons.check_circle,
                  onpress: (){
                    setState(() {
                      _isloading = false;
                      verifybtn = false;
                      addaccbtn = true;
                    });
                    Navigator.of(context).pop();
                    },
                );

              });*/
        }




      }else{

        setState(() {
          _isloading = false;
        });

        var msz = addinfo["status"];
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                  buttonText:getTranslated(context, 'ok'),
                  color: Colors.red,
                  description: msz,
                  title: getTranslated(context, 'Failed'),
                  icon: Icons.dangerous,
                  onpress: () {
                    Navigator.of(context).pop();
                  }
              );

            });
      }

    } else {
      throw Exception('Failed');
    }
  }


  TextEditingController _textController = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController vpaidcont = TextEditingController();
  TextEditingController reaccnocont = TextEditingController();
  TextEditingController ifsccontroler = TextEditingController();
  ScrollController listSlide = ScrollController();

  void banklistdialog(){
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee){
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10,right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color:PrimaryColor,
                        padding: EdgeInsets.only(top: 8,),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8,left: 8,right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(getTranslated(context, 'Select Your Bank'),
                                  style: TextStyle(color: Colors.white,fontSize: 20),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),

                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 8,bottom: 8,left: 10,right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {

                            });
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText:getTranslated(context, 'Search'),
                            hintText:getTranslated(context, 'Search'),
                            labelStyle: TextStyle(color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon:Icon(Icons.search,color: Colors.white,) ,
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            focusedBorder:  OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                          ),
                          style: TextStyle(color: Colors.white,fontSize: 20),
                          cursorColor: Colors.white,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(// Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: Banklist.length,
                          itemBuilder: (context,  index) {
                            if (_textController.text.isEmpty) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: TextButton(
                                          style: ButtonStyle(
                                            overlayColor: MaterialStateProperty.all(Colors.transparent) ,
                                            shadowColor: MaterialStateProperty.all(Colors.transparent),
                                            backgroundColor:MaterialStateProperty.all(Colors.transparent) ,
                                            padding: MaterialStateProperty.all(EdgeInsets.all(0)),
                                          ),
                                          onPressed: (){

                                            setState(() {
                                              bankhint = Banklist[index]["bank_name"];
                                              ifsccontroler.text = Banklist[index]["branch_ifsc"];
                                              ifsccodr = true;
                                              btnclick = true;
                                            });
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["bank_name"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else if (Banklist[index]["bank_name"]
                                .toLowerCase()
                                .contains(_textController.text) || Banklist[index]["bank_name"]
                                .toUpperCase()
                                .contains(_textController.text)) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: TextButton(
                                          style: ButtonStyle(
                                            padding: MaterialStateProperty.all(EdgeInsets.all(0)),
                                          ),
                                          onPressed: (){

                                            setState(() {
                                              bankhint = Banklist[index]["bank_name"];
                                              ifsccontroler.text = Banklist[index]["branch_ifsc"];
                                              ifsccodr = true;
                                              btnclick = true;
                                            });
                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["bank_name"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else {
                              return Container(
                              );
                            }

                          },
                        ),),
                    )
                ),
              ),
            );
          });
        });

  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: SafeArea(
              child: Column(
                children: [
                  Container(
                    color: PrimaryColor.withOpacity(0.9),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 10,bottom: 10),
                          decoration: BoxDecoration(
                            border: Border.all(width: 1,color: PrimaryColor),
                            color: PrimaryColor.withOpacity(0.5),
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(2),
                              bottomLeft: Radius.circular(2),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_box_sharp,size: 20,color: Colors.white,),
                              SizedBox(width: 5,),
                              Text("ADD VPA ID",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10 ,
                  ),
                  Container(
                    child: InputTextField(
                      label: "Enter VPA ID",
                      controller: vpaidcont,
                      obscureText: false,
                      labelStyle: TextStyle(
                        color: PrimaryColor,
                      ),
                      borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                      onChange: (String val){

                      },
                    ),
                  ),
                  Container(
                    child: InputTextField(
                      inputFormatter: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                      label: "Enter Name",
                      controller: namecontroller,
                      keyBordType: TextInputType.text,
                      obscureText: true,
                      labelStyle: TextStyle(
                        color: PrimaryColor,
                      ),
                      borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                      onChange: (String val){

                      },

                    ),
                  ),
                  Visibility(
                    visible: addaccbtn,
                    child: MainButtonSecodn(
                        onPressed: btnclick == false ? null : () {


                        },
                        color: SecondaryColor,
                        btnText:Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                                child: _isloading ? Center(child: SizedBox(
                                  height: 20,
                                  child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                ),) : Text("Add VPAID",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,)
                            ),
                          ],
                        )
                    ),),
                  Visibility(
                    visible: verifybtn,
                    child: MainButtonSecodn(
                        onPressed:btnclick == false ? null : ()async{


                        },
                        color: SecondaryColor,
                        btnText:Expanded(
                            child: _isloading ? Center(child: SizedBox(
                              height: 20,
                              child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                            ),) : Text("Verify VPA ID",style: TextStyle(color: Colors.white),)
                        )
                    ),),
                  SizedBox(height: 10,),
                  Container(
                    margin: EdgeInsets.only(right: 15,left: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BackButtons(
                          btnText: getTranslated(context, 'back'),
                        ),
                        Visibility(
                          visible: verifybtn,
                          child: TextButtons(
                            onPressed: ()async{

                              setState(() {
                                verifybtn = false;
                                addaccbtn = true;
                                reverifybtn = false;
                              });

                            },
                            textButtonStyle: TextStyle(color: SecondaryColor,fontSize: 14),
                            buttonText: getTranslated(context, 'Skip Verify'),
                            textButtonText:"" ,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              )
          ),
        ),
      ),
    );
  }
}
