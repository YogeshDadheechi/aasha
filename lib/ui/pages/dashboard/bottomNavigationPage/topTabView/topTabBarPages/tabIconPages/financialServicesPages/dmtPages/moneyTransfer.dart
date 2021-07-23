import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/dmtPages/moneyTest.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../dashboard.dart';
import 'numberRegister.dart';
import 'registerSender.dart';
import 'package:http/http.dart' as http;

class MoneyTransferPage extends StatefulWidget {
  const MoneyTransferPage({Key key}) : super(key: key);

  @override
  _MoneyTransferPageState createState() => _MoneyTransferPageState();
}



class _MoneyTransferPageState extends State<MoneyTransferPage> {

  bool onTap = true;
  bool onTap1 = false;
  bool nxtbtn = false;
  List benificiary = [];


  Future<void> checksendernumber(String number) async {


    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    final prefs = await SharedPreferences.getInstance();

    var url1 = new Uri.http("api.vastwebindia.com", "/Money/api/Money/GetBeneficiaryList", {
      "sender_number": number,
    });

    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 12), onTimeout: (){
      setState(() {
        onTap1 = false;
        onTap = true;
        nxtbtn = true;
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var addinfo = data["ADDINFO"];
      var status = addinfo["statuscode"];

      if(status == "TXN"){
        var remmname = addinfo["data"]["remitter"]["name"];
        var consumelimit = addinfo["data"]["remitter"]["consumedlimit"].toString();
        var remainlimit = addinfo["data"]["remitter"]["remaininglimit"].toString();
        var benificiary = addinfo["data"]["beneficiary"];
        var remid = addinfo["data"]["remitter"]["id"];
        prefs.setString('sendnum', number);
        prefs.setString('sendname', remmname);
        prefs.setString('consumelim', consumelimit);
        prefs.setString('remainlim', remainlimit);
        prefs.setString('remidd', remid);
        setState(() {
          sendernum.clear();
          onTap1 = false;
          onTap = true;
        });
        Navigator.push(
          context, MaterialPageRoute(builder: (context) => RegisterSenderPage()),);


      }else if(status == "RNF"){
        prefs.setString('sendnum', number);
        setState(() {
          sendernum.clear();
          onTap1 = false;
          onTap = true;
        });
        Navigator.push(
          context, MaterialPageRoute(builder: (context) => NumberRegister()),);

      }





    } else {
      throw Exception('Failed to load themes');
    }


  }

  final TextEditingController sendernum = TextEditingController();

  @override
  Widget build(BuildContext context) {

    TextStyle style = TextStyle(color: Colors.white, fontSize: 16);
    TextStyle labelStyle = TextStyle(
      color: PrimaryColor,
      fontSize: 14,
    );
    Color color = PrimaryColor;
    return AppBarWidget(
      title: CenterAppbarTitle(
        svgImage: 'assets/pngImages/BBPS.png',
        topText: "Selected Info",
        selectedItemName: "Money Transfer",
      ),
      body: Container(
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(bottom: 10),
                  color: PrimaryColor.withOpacity(0.8),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 20, left: 10, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text("Enter Remitter Registered Number",
                                  style: style),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        clipBehavior: Clip.none,
                        margin: EdgeInsets.only(
                            left: 10, right: 10, top: 10, bottom: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                maxLength: 10,
                                controller: sendernum,
                                buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                                inputFormatters: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  filled: true,
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(width: 2, color: color),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(width: 2, color: color),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(width: 2, color: color),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(width: 2, color: color),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  contentPadding: EdgeInsets.only(
                                      left: 10,
                                      right: 16,
                                      top: 14.5,
                                      bottom: 14.5),
                                  hintText: "Enter 10 Digit Mobile Number",
                                  labelStyle: labelStyle,
                                  fillColor: Colors.white,
                                  hintStyle: labelStyle,
                                ),
                                style: TextStyle(
                                  color: PrimaryColor,
                                  fontSize: 18,
                                  letterSpacing: 1.2,
                                ),
                                onChanged: (value){

                                  if(value.length == 10){

                                    FocusScopeNode currentFocus = FocusScope.of(context);
                                    currentFocus.unfocus();

                                    setState(() {
                                      nxtbtn = true;
                                      onTap = false;
                                      onTap1 = true;
                                    });

                                    checksendernumber(sendernum.text);

                                  }else{

                                    setState(() {
                                      nxtbtn = false;
                                      onTap = true;
                                      onTap1 = false;
                                    });
                                  }

                                },
                              ),
                            ),
                            Container(
                                margin: EdgeInsets.only(
                                  right: 2,
                                  top: 1,
                                  bottom: 1,
                                ),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 1, color: PrimaryColor),
                                  color: PrimaryColor.withOpacity(0.9),
                                ),
                                child: TextButton(
                                  style: ButtonStyle(
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          borderRadius: BorderRadius.zero,
                                          side: BorderSide(
                                              width: 0,
                                              color: Colors.transparent)),
                                    ),
                                    padding: MaterialStateProperty.all(
                                        EdgeInsets.zero),
                                  ),
                                  child: onTap1
                                      ? Visibility(
                                          visible: onTap1,
                                          maintainSize: false,
                                          child: SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                      Colors.white),
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        )
                                      : Visibility(
                                          visible: onTap,
                                          maintainSize: false,
                                          child: Text(
                                            "Next".toUpperCase(),
                                            style: TextStyle(color: Colors.white),
                                          ),
                                        ),
                                  onPressed: nxtbtn == false ? null :() {
                                    setState(() {
                                      if (onTap == true) {
                                        onTap1 = true;
                                        checksendernumber(sendernum.text);
                                        onTap1 = false;
                                      }
                                    });
                                  },
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 20, left: 10, right: 10),
                  child: Row(
                    children: [
                      Expanded(
                          child: Container(
                        height: 1,
                        color: SecondaryColor,
                      )),
                      Text(
                        " Very Important Notice ",
                        style: TextStyle(color: Colors.red, fontSize: 18),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: SecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 20, left: 10, right: 10),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.red,
                            ),
                            height: 10,
                            width: 10,
                            margin: EdgeInsets.only(right: 5, top: 5),
                          ),
                          Flexible(
                            child: Text(
                              " You can transfer money to any bank account through NEFT (National Electronic Funds Transfer) or IMPS (Immediate Fund Transfer Service) for your business purpose, Salaries and Others.",
                              style:
                                  TextStyle(color: PrimaryColor, fontSize: 15),
                              overflow: TextOverflow.clip,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.red,
                            ),
                            height: 10,
                            width: 10,
                            margin: EdgeInsets.only(right: 5, top: 5),
                          ),
                          Flexible(
                            child: Text(
                              " Please note, re-verify the account number before payment transfer, otherwise choose the account verification system as it is not possible to refund the wrong transfer amount.",
                              style:
                                  TextStyle(color: PrimaryColor, fontSize: 15),
                              overflow: TextOverflow.clip,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.red,
                            ),
                            height: 10,
                            width: 10,
                            margin: EdgeInsets.only(right: 5, top: 5),
                          ),
                          Flexible(
                            child: Text(
                              " About 0.5% to 5.00% of transactions are pending due to some banking failure. Normally the pending transactions are settled by the bank within three banking days but some transactions are successful but not credited to the beneficiary bank sub wallet (customer account) then the beneficiary has to visit the bank branch and showing the UTR number and confirmation Mail, please inform the beneficiary about it in advance.",
                              style:
                                  TextStyle(color: PrimaryColor, fontSize: 15),
                              overflow: TextOverflow.clip,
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
    );
  }
}
