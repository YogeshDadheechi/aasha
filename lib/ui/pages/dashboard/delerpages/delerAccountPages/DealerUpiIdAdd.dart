//@dart=2.9
import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:http/http.dart'as http;

import '../../../login/login.dart';


class DealerAddUpiIdPage extends StatefulWidget {
  const DealerAddUpiIdPage({Key key}) : super(key: key);

  @override
  State<DealerAddUpiIdPage> createState() => _DealerAddUpiIdPageState();
}

class _DealerAddUpiIdPageState extends State<DealerAddUpiIdPage> {

  List dealerAccountList = [];
  List dealerWalletList = [];

  String accountId = "";
  String walletId = "";

  bool editbtn = true;
  bool savebtn = false;
  bool editbtn2 = true;
  bool savebtn2 = false;
  TextEditingController upiIdController = TextEditingController();
  TextEditingController upiTypeController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  ScrollController listSlide = ScrollController();


  String  name1 = "";
  String firmName1 = "";
  String mobile1 = "";
  String pinCode1 = "";
  String email1  = "";
  String dobDate1  = "";
  String businessType1 = "";
  String businessTypeCode1 = "";

  String activeorNot;

  List dealerUpiList = [];



  Future<void> dealerUpidetails() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Status");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var upilist = data["DealerUpi_List"];

      setState(() {
        dealerUpiList = upilist;
      });




      /*for(int i=0; i < upilist.length;i++){

        String upiids = upilist[i]["DealerVPATYPE"];

        if(upiids == "1"){

          setState(() {
            paytmid  = upilist[i]["DealerVPAID"];
          });

        }else if(upiids == "2"){

          setState(() {
            phonepeid  = upilist[i]["DealerVPAID"];
          });

        }else if(upiids == "3"){

          setState(() {
            gpid  = upilist[i]["DealerVPAID"];
          });

        }else if(upiids == "4"){

          setState(() {
            amazonid  = upilist[i]["DealerVPAID"];
          });

        }else if(upiids == "5"){

          setState(() {
            whstid  = upilist[i]["DealerVPAID"];
          });

        }
      }*/


    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  Future<void> dealerUpiAddOtpSend() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/DealerSendOtp");
    final http.Response response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["msg"];

      if(status == "OTPSEND SUCCESSFULLY"){
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text("OTP Send SuccessFully" + " !!!",style: TextStyle(color: Colors.black),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }else{

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red,
          content: Text("Data Not Found" + " !!!",style: TextStyle(color: Colors.white),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }

    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> dealerUpiIdAdd(String upiName,String upiType,String otp1) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/DealerAddVpaID",{
      "upiid" : upiName,
      "paymenttype" : upiType,
      "otp" : otp1,


    });
    final http.Response response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["msg"];


      if (status == "SUCCESS") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: getTranslated(context, 'Added success'),
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
            //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DealerAddUpiIdPage()));
          },
        );
      } else {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: getTranslated(context, 'Not Add'),
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            setState(() {});
            Navigator.of(context).pop();

          },
        );
      }


    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> dealerDeleteUpiId(String delete) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/deleteSelefUpiSelf",{
      "upiid":delete,

    });
    final http.Response response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["msg"];


      if (status == "SUCCESSFULLY DELETE") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: getTranslated(context, 'DELETE success'),
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pop(context);
          },
        );
      } else {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: getTranslated(context, 'Not Delete'),
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            setState(() {
            });
            Navigator.of(context).pop();

          },
        );
      }
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> dealerActiveUpiId(String active) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/DealerActiveUpiSelf",{
      "upiid":active,

    });
    final http.Response response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["msg"];


      if (status == "SUCCESSFULLY ACTIVE") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: "Active",
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pop(context);
          },
        );
      } else {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: getTranslated(context, 'Not Delete'),
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            setState(() {
            });
            Navigator.of(context).pop();

          },
        );
      }
    } else {
      throw Exception('Failed to load themes');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    dealerUpidetails();

  }



  @override
  Widget build(BuildContext context) {
    return Material(
        child: SimpleAppBarWidget(
          title:Align(
              alignment:  Alignment(-.3, 0),
              child: Text("ADD UPI ID & Information",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Visibility(
                  visible: editbtn,
                  child:Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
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
                        padding: EdgeInsets.only(top: 5, bottom: 0, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: SecondaryColor,
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("UPI ID Information",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(4),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = false;
                                              savebtn = true;

                                              upiIdController.clear();
                                              upiTypeController.clear();
                                              otpController.clear();
                                              dealerUpiAddOtpSend();


                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_outlined,
                                                size: 14,
                                                color: TextColor,
                                              ),
                                              Text(getTranslated(context, 'Add'),style: TextStyle(fontSize: 12,color: TextColor),),
                                            ],
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            FutureBuilder(
                              builder: (context, projectSnap) {
                                if (projectSnap.connectionState ==
                                    ConnectionState.none &&
                                    projectSnap.hasData == null) {
                                  //print('project snapshot data is: ${projectSnap.data}');
                                  return Container();
                                }
                                return ListView.builder(
                                  controller: listSlide,
                                  shrinkWrap: true,
                                  itemCount: dealerUpiList.length,
                                  padding: EdgeInsets.zero,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (BuildContext context, int index) {
                                    return Stack(
                                      children: [

                                        Container(
                                          margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                          padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                          decoration: BoxDecoration(
                                              color: TextColor,
                                              border: Border.all(
                                                color: dealerUpiList[index]["Isdefault"] == true? Colors.green[900]:Colors.red,
                                                width: 1,
                                              )),
                                          child: Container(
                                            padding: EdgeInsets.only(top: 5, bottom: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  alignment: Alignment.center,
                                                  height: 30,
                                                  width: 70,
                                                  margin: EdgeInsets.only(top: 2),
                                                  child: FlatButton(
                                                    color: dealerUpiList[index]["Isdefault"] == true? Colors.green[800]:Colors.redAccent,
                                                    shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(4),),
                                                    padding: EdgeInsets.all(0),
                                                    onPressed: () {
                                                      setState(() {
                                                        String dealerupi = dealerUpiList[index]["idno"].toString();

                                                         dealerActiveUpiId(dealerupi);

                                                      });
                                                    },
                                                    child:Column(
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 1),
                                                          child:  dealerUpiList[index]["Isdefault"] == true?Text("",style: TextStyle(fontSize: 8,color: Colors.white),):
                                                          Text("Click To Change",style: TextStyle(fontSize: 8,color: Colors.white),)
                                                        ),
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            dealerUpiList[index]["Isdefault"] == true?Icon(
                                                              Icons.check_circle,
                                                              size: 14,
                                                              color: TextColor,
                                                            ):Icon(
                                                              Icons.cancel,
                                                              size: 14,
                                                              color: TextColor,
                                                            ),
                                                            dealerUpiList[index]["Isdefault"] == true?Text("Active",style: TextStyle(fontSize: 12,color: Colors.white),):
                                                            Text("Deactive",style: TextStyle(fontSize: 12,color: Colors.white),),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 10,
                                                ),

                                                Expanded(
                                                  child: Container(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text("VPA ID",
                                                          style: TextStyle(
                                                            fontSize: 10,),
                                                          textAlign: TextAlign.start,
                                                        ),
                                                        SizedBox(
                                                          height: 3,
                                                        ),
                                                        dealerUpiList[index]["DealerVPAID"] == null ? DoteLoader():  Text(dealerUpiList[index]["DealerVPAID"],
                                                          style: TextStyle(
                                                              fontSize: 14,fontWeight: FontWeight.bold),
                                                          textAlign: TextAlign.start,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),



                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 50,
                                                ),
                                                Container(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text("VPA TYPE",
                                                        style: TextStyle(
                                                          fontSize: 10,),
                                                        textAlign: TextAlign.right,
                                                      ),
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == null ? DoteLoader():
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == "1" ?
                                                      Text("PayTM",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ):
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == "2" ?
                                                      Text("PhonePe",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ):
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == "3" ?
                                                      Text("GooglePay",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ):
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == "4" ?
                                                      Text("Amazon",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ):
                                                      dealerUpiList[index]["DealerVPATYPE"].toString() == "5" ?
                                                      Text("WhatsApp",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ): Text("OtherApp",style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                        textAlign: TextAlign.right,
                                                        overflow: TextOverflow.clip,
                                                      ),

                                                    ],
                                                  ),
                                                ),


                                              ],
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: -0,
                                          right: -1,
                                          child: GestureDetector(
                                            child: Icon(
                                              Icons.cancel,
                                              size: 16,
                                              color: Colors.red,

                                            ),
                                            onTap: (){

                                              accountId = dealerUpiList[index]["idno"].toString();

                                              dealerDeleteUpiId(accountId);



                                            },
                                          ),
                                        )
                                      ],
                                    );
                                  },
                                );
                              },
                              future: dealerUpidetails(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Visibility(
                  visible: savebtn,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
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
                        padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("ADD UPI ID",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(4),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = true;
                                              savebtn = false;

                                              dealerUpiIdAdd(upiIdController.text,
                                                  upiTypeController.text,otpController.text);

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              /*Icon(
                                                Icons.save_rounded,
                                                size: 14,
                                                color: TextColor,
                                              ),*/
                                              Text(getTranslated(context, 'Save'),style: TextStyle(fontSize: 12,color: TextColor),),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: upiIdController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Enter UPI ID",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                controller: upiTypeController,
                                                maxLength: 1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Enter UPI Type",
                                                  isCollapsed: true,
                                                  counterText: "",
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: otpController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Enter OTP",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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

                SizedBox(
                  height: 10,
                ),


              ],
            ),
          ),
        )
    );
  }
}
