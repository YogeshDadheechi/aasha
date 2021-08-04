import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/dmtPages/AddnewBeneficary.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/dmtPages/numberRegister.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/dmtPages/payDmt.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:sticky_headers/sticky_headers.dart';

class RegisterSenderPage extends StatefulWidget {
  const RegisterSenderPage({Key key}) : super(key: key);

  @override
  _RegisterSenderPageState createState() => _RegisterSenderPageState();
}

class _RegisterSenderPageState extends State<RegisterSenderPage> {
  bool editText = false;
  bool loader = false;


  String sendnum = "";
  String sendname = "";
  String consumelimit = "";
  String remainlimit = "";
  List benificiarylist = [];
  var benelist,mode;
  var remid, benefid;

  TextEditingController editsennumber = TextEditingController();
  ScrollController scollable = new ScrollController();

  Future<void> remeterdetails(String number) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    final prefs = await SharedPreferences.getInstance();

    var url1 = new Uri.http(
        "api.vastwebindia.com", "/Money/api/Money/GetBeneficiaryList", {
      "sender_number": number,
    });

    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var addinfo = data["ADDINFO"];
      var status = addinfo["statuscode"];

      if (status == "TXN") {
        benelist = addinfo["data"]["beneficiary"];
        remid = addinfo["data"]["remitter"]["id"];

        setState(() {
          benificiarylist = benelist;
        });
      } else if (status == "RNF") {
        prefs.setString('sendnum', number);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NumberRegister()),
        );
      }
    } else {
      throw Exception('Failed to load themes');
    }
  }

  void getnum() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      sendnum = prefs.getString("sendnum");
      sendname = prefs.getString("sendname");
      remid  = prefs.getString("remidd");
      consumelimit = prefs.getString("consumelim");
      remainlimit = prefs.getString("remainlim");


      remeterdetails(sendnum);
    });
  }

  Future<void> checksendernumber(String number) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    final prefs = await SharedPreferences.getInstance();

    var url1 = new Uri.http(
        "api.vastwebindia.com", "/Money/api/Money/GetBeneficiaryList", {
      "sender_number": number,
    });

    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      loader = false;
      var data = json.decode(response.body);
      var addinfo = data["ADDINFO"];
      var status = addinfo["statuscode"];

      if (status == "TXN") {
        var remmname = addinfo["data"]["remitter"]["name"];
        var consumelimit =
            addinfo["data"]["remitter"]["consumedlimit"].toString();
        var remainlimit =
            addinfo["data"]["remitter"]["remaininglimit"].toString();
        prefs.setString('sendnum', number);
        prefs.setString('sendname', remmname);
        prefs.setString('consumelim', consumelimit);
        prefs.setString('remainlim', remainlimit);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RegisterSenderPage()),
        );
      } else if (status == "RNF") {
        prefs.setString('sendnum', number);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NumberRegister()),
        );
      }
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> deletebeneficiary(String number, String ifsc, String remid, String benid) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url1 = new Uri.http(
        "api.vastwebindia.com", "/Money/api/Money/DeleteReceipent", {
      "mobile": number,
      "ifsc": ifsc,
      "code": "",
      "remitterid": remid,
      "beneficiaryid": benid,
    });

    final http.Response response = await http.post(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var result = data["RESULT"];
      var status = data["ADDINFO"];

      if (result == "0") {

        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => RegisterSenderPage()));

      } else {}
    } else {
      throw Exception('Failed to load themes');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getnum();
  }
  bool buttonFirst = true;
  bool buttonSecond = false;

  @override
  Widget build(BuildContext context) {
    Color colorWhite = Colors.white;
    TextStyle labelStyle = TextStyle(
      color: Colors.white,
      fontSize: 17,
    );
    Color color = PrimaryColor;
    return Material(
      child: Container(
        child: Container(
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  StickyHeader(
                    header: Container(
                      color: Colors.white,
                      child: Container(
                        color: PrimaryColor.withOpacity(0.9),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border:
                                    Border.all(width: 1, color: PrimaryColor),
                                color: PrimaryColor.withOpacity(0.5),
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(2),
                                  bottomLeft: Radius.circular(2),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      child: TextButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 16,
                                                    child: Image(image: AssetImage("assets/pngImages/back.png"))),
                                                SizedBox(
                                                  width: 3,
                                                ),
                                                Text(
                                                  "Hi",
                                                  style: TextStyle(
                                                      color: SecondaryColor,
                                                      fontSize: 14,fontWeight: FontWeight.bold),
                                                )
                                              ],
                                            ),
                                            Container(
                                              width: 160,
                                              child: Text(
                                                sendname,
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 1,
                                          height: 48,
                                          color: color,
                                        ),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.only(
                                              top: 10,
                                              bottom: 0,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  "Monthly Limit".toUpperCase(),
                                                  style: TextStyle(
                                                      color: colorWhite,
                                                      fontSize: 9),
                                                ),
                                                Text(consumelimit,
                                                    style: TextStyle(
                                                        color: colorWhite,
                                                        fontSize: 18))
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: 1,
                                          height: 48,
                                          color: color,
                                        ),
                                        Expanded(
                                          child: Container(
                                            alignment: Alignment.centerRight,
                                            padding: EdgeInsets.only(
                                              top: 10,
                                              bottom: 0,
                                            ),
                                            margin: EdgeInsets.only(right: 10),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Remain Limit".toUpperCase(),
                                                  style: TextStyle(
                                                      color: colorWhite,
                                                      fontSize: 9),
                                                ),
                                                Text(remainlimit,
                                                    style: TextStyle(
                                                        color: colorWhite,
                                                        fontSize: 18))
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            /*Container(
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.only(top: 10,left: 10, right: 10),
                            child: Text(
                              "Hi " + "Ramniwas",
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),*/
                            Container(
                              child: Column(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(
                                        left: 10, right: 10, top: 20),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: editText
                                              ? Container(
                                                  color: PrimaryColor,
                                                  child: TextFormField(
                                                    maxLength: 10,
                                                    controller: editsennumber,
                                                    cursorColor: Colors.white,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    buildCounter: (BuildContext
                                                                context,
                                                            {int currentLength,
                                                            int maxLength,
                                                            bool isFocused}) =>
                                                        null,
                                                    textCapitalization:
                                                        TextCapitalization
                                                            .words,
                                                    decoration: InputDecoration(
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            width: 1,
                                                            color: color),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2),
                                                      ),
                                                      border:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            width: 1,
                                                            color: color),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2),
                                                      ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            width: 1,
                                                            color: color),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2),
                                                      ),
                                                      disabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            width: 1,
                                                            color: color),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2),
                                                      ),
                                                      contentPadding:
                                                          EdgeInsets.only(
                                                              left: 10,
                                                              right: 16,
                                                              top: 15,
                                                              bottom: 15),
                                                      hintText:
                                                          "Enter Mobile No",
                                                      labelStyle: labelStyle,
                                                      fillColor: Colors.white,
                                                      hintStyle: labelStyle,
                                                      suffixIcon: SizedBox(
                                                        height: 20,
                                                        width: 30,
                                                        child: Container(
                                                          margin:
                                                              EdgeInsets.only(
                                                                  right: 10,
                                                                  top: 10,
                                                                  bottom: 10,
                                                                  left: 5),
                                                          color: Colors.white
                                                              .withOpacity(0.3),
                                                          child: TextButton(
                                                            style: ButtonStyle(
                                                              shape: MaterialStateProperty
                                                                  .all<
                                                                      RoundedRectangleBorder>(
                                                                RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30),
                                                                ),
                                                              ),
                                                              padding:
                                                                  MaterialStateProperty.all(
                                                                      EdgeInsets
                                                                          .zero),
                                                            ),
                                                            child: loader
                                                                ? SizedBox(
                                                                    width: 15,
                                                                    height: 15,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<Color>(
                                                                              SecondaryColor),
                                                                      strokeWidth:
                                                                          2,
                                                                    ),
                                                                  )
                                                                : Icon(
                                                                    Icons
                                                                        .swap_horiz_outlined,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 30,
                                                                  ),
                                                            onPressed: () {
                                                              setState(() {
                                                                editText =
                                                                    false;
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    onChanged: (value) {
                                                      if (value.length == 10) {
                                                        setState(() {
                                                          loader = true;
                                                        });
                                                        checksendernumber(
                                                            editsennumber.text);
                                                      } else {
                                                        setState(() {
                                                          loader = false;
                                                        });
                                                      }
                                                    },
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16,
                                                        letterSpacing: 1),
                                                  ),
                                                )
                                              : Container(
                                                  padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 0,
                                                      top: 1,
                                                      bottom: 1),
                                                  color: PrimaryColor,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                          child: Text(
                                                        sendnum,
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 16,
                                                            letterSpacing: 1),
                                                      )),
                                                      Container(
                                                        margin: EdgeInsets.only(
                                                            right: 10,
                                                            top: 10,
                                                            bottom: 10),
                                                        child: Container(
                                                          height: 28,
                                                          width: 33,
                                                          color: Colors.white
                                                              .withOpacity(0.2),
                                                          child: TextButton(
                                                            style: ButtonStyle(
                                                              shape: MaterialStateProperty
                                                                  .all<
                                                                      RoundedRectangleBorder>(
                                                                RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30),
                                                                ),
                                                              ),
                                                              padding:
                                                                  MaterialStateProperty.all(
                                                                      EdgeInsets
                                                                          .zero),
                                                            ),
                                                            child: Icon(
                                                              Icons
                                                                  .swap_horiz_outlined,
                                                              color:
                                                                  Colors.white,
                                                              size: 30,
                                                            ),
                                                            onPressed: () {
                                                              setState(() {
                                                                editText = true;
                                                                loader = false;
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                        ),
                                        SizedBox(
                                          width: 8,
                                        ),
                                        Container(
                                            color: SecondaryColor,
                                            child: TextButton(
                                              style: ButtonStyle(
                                                shape:
                                                    MaterialStateProperty.all<
                                                        RoundedRectangleBorder>(
                                                  RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.zero,
                                                      side: BorderSide(
                                                          width: 0,
                                                          color: Colors
                                                              .transparent)),
                                                ),
                                                padding:
                                                    MaterialStateProperty.all(
                                                        EdgeInsets.zero),
                                              ),
                                              child: Visibility(
                                                maintainSize: false,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Icon(
                                                          Icons.add_box_sharp,
                                                          color: Colors.white,
                                                          size: 14,
                                                        ),
                                                        SizedBox(
                                                          width: 1,
                                                        ),
                                                        Text(
                                                          "Add".toUpperCase(),
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ],
                                                    ),
                                                    Text(
                                                      "Account".toUpperCase(),
                                                      style: TextStyle(
                                                          fontSize: 9,
                                                          color: Colors.white),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Addnewbeneficiary()),
                                                );
                                              },
                                            )),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            )
                          ],
                        ),
                      ),
                    ),
                    content: Container(
                        margin: EdgeInsets.only(top: 10),
                        child: Container(
                          child: ListView.builder(
                              padding: EdgeInsets.all(0),
                              shrinkWrap: true,
                              controller: scollable,
                              itemCount: benificiarylist.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: PrimaryColor.withOpacity(0.08),
                                        blurRadius: .5,
                                        spreadRadius: 1,
                                        offset: Offset(.0,
                                            .0), // shadow direction: bottom right
                                      )
                                    ],
                                  ),
                                  margin: EdgeInsets.only(
                                      left: 10, right: 10, top: 0, bottom: 10),
                                  child: Container(
                                    margin: EdgeInsets.only(
                                        left: 0.5,
                                        right: 0.5,
                                        top: 0.5,
                                        bottom: 0.5),
                                    child: Container(
                                      color: Colors.white.withOpacity(0.5),
                                      padding: EdgeInsets.only(
                                          top: 5, bottom: 0, left: 5, right: 5),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 45,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        benificiarylist[index]["isverified"] == false ? Text(
                                                          "Name",
                                                          style: TextStyle(
                                                              fontWeight: FontWeight.bold),
                                                          textAlign: TextAlign.left,
                                                        )
                                                        :Row(
                                                          children: [
                                                            Icon(Icons.check_circle,color: Colors.green,size: 18,),
                                                            SizedBox(width: 5,),
                                                            Text(
                                                              "Verified",
                                                              style: TextStyle(
                                                                  color: Colors.green,
                                                                  fontSize: 14),
                                                            )
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: 5,
                                                    ),
                                                    Text(benificiarylist[index]
                                                        ["name"]),
                                                  ],
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text("Bank A/C No",
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),textAlign: TextAlign.right,),
                                                    SizedBox(
                                                      height: 5,
                                                    ),
                                                    Text(benificiarylist[index]
                                                        ["account"]),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            height: 1,
                                            color:
                                                PrimaryColor.withOpacity(0.1),
                                          ),
                                          SizedBox(
                                            height: 40,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text("Bank",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                Expanded(
                                                    child: Text(
                                                  benificiarylist[index]
                                                      ["bank"],
                                                  textAlign: TextAlign.right,
                                                )),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            height: 1,
                                            color:
                                                PrimaryColor.withOpacity(0.1),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text("IFS Code",
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold)),
                                                  Text(benificiarylist[index]
                                                      ["ifsc"]),
                                                ],
                                              ),
                                              TextButton(
                                                style: ButtonStyle(
                                                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                                        RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.zero,
                                                            side: BorderSide(color:PrimaryColor)
                                                        )
                                                    ),
                                                  padding: MaterialStateProperty.all(EdgeInsets.zero),
                                                  backgroundColor: MaterialStateProperty.all(Colors.white)
                                                ),
                                                onPressed: () {

                                                  mode = "IMPS";
                                                  String name = benificiarylist[index]["name"];
                                                  String bnkname = benificiarylist[index]["bank"];
                                                  String acn = benificiarylist[index]["account"];
                                                  String ifccode = benificiarylist[index]["ifsc"];
                                                  String remid = benificiarylist[index]["id"];

                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            DmtPay(
                                                              name: name,
                                                              bankname: bnkname,
                                                              accnum: acn,
                                                              ifscc: ifccode,
                                                              remid: remid,
                                                              mode: mode,
                                                            ),
                                                    ),
                                                  );
                                                },
                                                child: Column(
                                                  children: [
                                                    SizedBox(
                                                        width: 16,
                                                        child: Image(
                                                            image: AssetImage("assets/pngImages/UPI.png",),
                                                        ),
                                                    ),
                                                    Text(
                                                      "IMPS",
                                                      style: TextStyle(
                                                          color: color,
                                                          fontSize: 12),
                                                    )
                                                  ],
                                                ),
                                              ),
                                              TextButton(
                                                style: ButtonStyle(
                                                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                                        RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.zero,
                                                            side: BorderSide(color:PrimaryColor)
                                                        )
                                                    ),
                                                    padding: MaterialStateProperty.all(EdgeInsets.zero),
                                                    backgroundColor: MaterialStateProperty.all(Colors.white)
                                                ),
                                                onPressed: () {

                                                  mode = "NEFT";
                                                  String name = benificiarylist[index]["name"];
                                                  String bnkname = benificiarylist[index]["bank"];
                                                  String acn = benificiarylist[index]["account"];
                                                  String ifccode = benificiarylist[index]["ifsc"];
                                                  String remid = benificiarylist[index]["id"];

                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            DmtPay(
                                                              name: name,
                                                              bankname: bnkname,
                                                              accnum: acn,
                                                              ifscc: ifccode,
                                                              remid: remid,
                                                              mode: mode,
                                                            )),
                                                  );

                                                },
                                                child: Column(
                                                  children: [
                                                    SizedBox(
                                                      width: 16,
                                                      child: Icon(
                                                        Icons.account_balance_sharp,
                                                        color: Colors.black,size: 16,),
                                                    ),
                                                    Text(
                                                      "NEFT",
                                                      style: TextStyle(
                                                          color: color,
                                                          fontSize: 12),
                                                    )
                                                  ],
                                                ),
                                              ),
                                              Visibility(
                                                replacement: TextButton(
                                                  style: ButtonStyle(
                                                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                                          RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.zero,
                                                              side: BorderSide(color:Colors.red)
                                                          )
                                                      ),
                                                      padding: MaterialStateProperty.all(EdgeInsets.zero),
                                                      backgroundColor: MaterialStateProperty.all(Colors.red)
                                                  ),
                                                  onPressed: () {

                                                    String ifccode = benificiarylist[index]["ifsc"];
                                                    benefid = benificiarylist[index]["id"];
                                                    deletebeneficiary(sendnum, ifccode, remid, benefid);


                                                  },
                                                  child: Column(
                                                    children: [
                                                      SizedBox(
                                                          width: 16,
                                                          child: Icon(
                                                            Icons.delete_outline_outlined,
                                                            size: 16,
                                                            color: Colors.white,
                                                          )),
                                                      Text(
                                                        "SURE ?",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                maintainSize: false,
                                                visible: buttonFirst,
                                                child: TextButton(
                                                  style: ButtonStyle(
                                                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                                          RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.zero,
                                                              side: BorderSide(color:Colors.red)
                                                          )
                                                      ),
                                                      padding: MaterialStateProperty.all(EdgeInsets.zero),
                                                      backgroundColor: MaterialStateProperty.all(Colors.white)
                                                  ),
                                                  onPressed: () {
                                                    setState(() {

                                                      String aa = index.toString();
                                                      buttonSecond = true;
                                                      buttonFirst = false;
                                                    });

                                                  },
                                                  child: Column(
                                                    children: [
                                                      SizedBox(
                                                          width: 16,
                                                          child: Icon(
                                                            Icons.delete,
                                                            size: 16,
                                                            color: Colors.red,
                                                          )),
                                                      Text(
                                                        "DELETE",
                                                        style: TextStyle(
                                                            color: Colors.red,
                                                            fontSize: 12),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              /*Visibility(
                                                maintainSize: false,
                                                visible: buttonSecond,
                                                child:
                                              )*/
                                            ],
                                          ),
                                          Container(
                                            height: 1,
                                            color:
                                                PrimaryColor.withOpacity(0.1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                        )),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
