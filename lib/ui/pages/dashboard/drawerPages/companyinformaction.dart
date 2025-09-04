//@dart =2.9
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:url_launcher/url_launcher.dart';
import '../dashboard.dart';

class CompanyInformation extends StatefulWidget {
  @override
  _CompanyInformationState createState() => _CompanyInformationState();
}

class _CompanyInformationState extends State<CompanyInformation> {
  String name = "";
  String firmname = "";
  String mobile = "";
  String pinCode = "";
  String email = "";
  String address = "";
  String district = "";
  String state = "";
  String gst = "";
  String cityName = "";
  String registerNo = "";

  List bankinforeport = [];
  List walletinforeport = [];

  Future<void> companyinform() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/Common/api/Data/AdminInfo");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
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
      var dataa = json.decode(response.body);
      var result = dataa["Response"];
      var msz = dataa["Message"];
      name = msz["Name"];
      firmname = msz["firmName"];
      mobile = msz["Mobile"];
      pinCode = msz["PINCode"];
      email = msz["Email"];
      address = msz["Address"];
      district = msz["District"];
      state = msz["State"];
      gst = msz["GST"];
      registerNo = msz["registrationno"];

      setState(() {
        name;
        firmname;
        mobile;
        pinCode;
        email;
        address;
        district;
        state;
        gst;
      });
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> adminbankwalletinfo() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/AdminDealerBankList", {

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
      var bindwallet = data["bindALLWallet"];
      var channelbind = bindwallet["channel"];
      var bankinfolist = channelbind["Adminbanklist"];
      var walletinfolist = channelbind["Adminwalletlist"];

      setState(() {
        bankinforeport = bankinfolist;
        walletinforeport = walletinfolist;
      });
    } else {
      throw Exception('Failed to load themes');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    companyinform();
    adminbankwalletinfo();
  }
  ScrollController _controllerList = new ScrollController();
  bool notLaunchUrl = false;

  Future<void> _launched;

  Future<void> _openUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      notLaunchUrl = true;
      throw 'Could not launch $url';
    }
  }

  bool dataload = false;

  @override
  Widget build(BuildContext context) {

    return Material(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(
                  5,
                ),
                decoration: BoxDecoration(
                  color: PrimaryColor.withOpacity(0.8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.only(
                            top: 0,
                            left: 0,
                            bottom: 10,
                            right: 0,
                          ),
                          decoration: BoxDecoration(),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width:50,
                                margin: EdgeInsets.only(top: 0),
                                child: IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: SecondaryColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      margin: EdgeInsets.only(right: 45),
                                      padding: const EdgeInsets.all(15),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 1,
                                            color: TextColor,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            const Radius.circular(50.0),
                                          ),
                                          color: TextColor),
                                      child: Icon(
                                        Icons.apartment,
                                        color: SecondaryColor,
                                        size: 50,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          getTranslated(context, 'Company Information'),
                          style: TextStyle(
                            color: TextColor,
                            fontSize: 18,
                          ),
                        ),
                        Container(
                          child: Container(
                            padding: const EdgeInsets.only(
                              top: 0,
                              left: 10,
                              bottom: 0,
                              right: 10,
                            ),
                            margin: const EdgeInsets.only(
                              top: 10,
                              left: 10,
                              bottom: 0,
                              right: 10,
                            ),
                            decoration: BoxDecoration(
                              color: SecondaryColor,
                              border: Border.all(
                                width: 2,
                                color: PrimaryColor,
                              ),
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(50.0),
                              ),
                            ),
                            child:firmname.length < 1 ? Align(alignment: Alignment.center,child: DoteLoaderWhiteColor()): TextButton(
                              style: ButtonStyle(
                                  padding:
                                  MaterialStateProperty.all(EdgeInsets.zero)),
                              onPressed: () {
                                setState(() {
                                  _launched = _openUrl(notLaunchUrl
                                      ? 'http://' + firmname
                                      : 'https://' + firmname);
                                });
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(
                                    CupertinoIcons.globe,
                                    color: TextColor,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        alignment: Alignment.centerLeft,
                                        padding:
                                        EdgeInsets.only(left: 5, right: 5),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                            color: SecondaryColor),
                                        child: Text(
                                          getTranslated(context, 'Click To Visit Website'),
                                          textScaleFactor: 1,
                                          style: TextStyle(
                                            color: TextColor,
                                            fontSize: 8,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        child: Text(firmname.toUpperCase(),
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              color: TextColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                margin: EdgeInsets.only(
                  left: 10,
                  right: 10,
                ),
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
                  child:address.length <2  ?  DoteLoader(): TextButton(
                    style: ButtonStyle(
                        padding: MaterialStateProperty.all(EdgeInsets.zero)),
                    onPressed: () {
                      setState(() {
                        _launched =
                            _openUrl('google.navigation:q=$address&mode=d');
                      });
                    },
                    child: Container(
                      color: TextColor.withOpacity(0.5),
                      padding:
                      EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                      child: Column(
                        children: [
                          Container(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 25,
                                  color: SecondaryColor,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width/1.3,
                                      child: Text(
                                        getTranslated(context, 'Corporate Office Address'),
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.only(top: 0, bottom: 0),
                                      child:address == null ? DoteLoader(): SizedBox(
                                        width: 300,
                                        child: Text(address,
                                          style:
                                          TextStyle(fontSize: 15, color: PrimaryColor),
                                          overflow: TextOverflow.clip,
                                        ),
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
              Container(
                margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                  margin: EdgeInsets.only(left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                  child: Container(
                    color: TextColor.withOpacity(0.5),
                    padding:
                    EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 5, bottom: 10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: 120,
                                  child: Text(
                                    getTranslated(context, 'Registration No'),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Container(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    registerNo.toString() == "" || registerNo.toString() == null || registerNo.toString() == "null"? "No Data":registerNo.toString(),
                                    style: TextStyle(fontSize: 17),
                                    textAlign: TextAlign.right,
                                  ))
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 10, bottom: 10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: 120,
                                  child: Text(
                                    getTranslated(context, 'GST IN'),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Container(
                                  alignment: Alignment.centerRight,
                                  child: Text(gst== null ?"No Data Found": gst,
                                    style: TextStyle(fontSize: 17),
                                    textAlign: TextAlign.right,
                                  ))
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 10, bottom: 10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: 120,
                                  child: Text(
                                    getTranslated(context, 'State'),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Container(
                                  alignment: Alignment.centerRight,
                                  child: state.length <2 ? DoteLoader(): Text(state,
                                    style: TextStyle(fontSize: 17),
                                    textAlign: TextAlign.right,
                                  ))
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 10, bottom: 10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: 120,
                                  child: Text(
                                    getTranslated(context, 'City'),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Container(
                                  alignment: Alignment.centerRight,
                                  child: district.length <3 ? DoteLoader(): Text(district,
                                    style: TextStyle(fontSize: 15),
                                    textAlign: TextAlign.right,
                                  ))
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 10, bottom: 10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: 120,
                                  child: Text(
                                    getTranslated(context, 'Pin'),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Container(
                                  alignment: Alignment.centerRight,
                                  child: pinCode.length <3 ? DoteLoader():Text(pinCode,
                                    style: TextStyle(fontSize: 17),
                                    textAlign: TextAlign.right,
                                  ))
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    color: PrimaryColor.withOpacity(0.1),
                                    width: 1,
                                  ))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  getTranslated(context, 'Contact No'),
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                child:mobile.length <3 ? DoteLoader(): TextButton(
                                  style: ButtonStyle(
                                    padding: MaterialStateProperty.all(
                                        EdgeInsets.all(0)),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _launched = _openUrl('tel:$mobile}');
                                    });
                                  },
                                  child:Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        alignment: Alignment.centerLeft,
                                        padding:
                                        EdgeInsets.only(left: 5, right: 5,top: 2,bottom: 2),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                            color: SecondaryColor),
                                        child: Text(
                                          "Click To call",
                                          textScaleFactor: 1,
                                          style: TextStyle(
                                            color: TextColor,
                                            fontSize: 8,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 2,),
                                      Text( mobile,
                                        style: TextStyle(fontSize: 14,color: PrimaryColor),
                                        textAlign: TextAlign.right,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Text(
                                  getTranslated(context, 'Email Id'),
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                child: TextButton(
                                  style: ButtonStyle(
                                      padding: MaterialStateProperty.all(
                                          EdgeInsets.zero)),
                                  onPressed: () {
                                    setState(() {
                                      _launched = _openUrl('mailto:$email}');
                                    });
                                  },
                                  child:email.length <3 ? DoteLoader(): Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        alignment: Alignment.centerLeft,
                                        padding:
                                        EdgeInsets.only(left: 5, right: 5,top: 2,bottom: 2),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                            color: SecondaryColor),
                                        child: Text(
                                          "Click To Send Email",
                                          textScaleFactor: 1,
                                          style: TextStyle(
                                            color: TextColor,
                                            fontSize: 8,
                                          ),
                                        ),
                                      ),
                                      Text( email,
                                        style: TextStyle(
                                            fontSize: 14, color: PrimaryColor),
                                        textAlign: TextAlign.right,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
//bank info
              Container(
                  padding: EdgeInsets.only(top: 5, bottom: 5,left: 20,right: 20),
                  decoration: BoxDecoration(
                      color: PrimaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: PrimaryColor,
                          width: 2
                      )
                  ),
                  child: Text("Company Bank Information",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  )),
              SizedBox(
                height: 5,
              ),
              Container(
                margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    bankinforeport.length == 0 ? Container(
                      padding: EdgeInsets.all(5),
                      child: Text("No DATA",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),))
                        : ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:bankinforeport.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            children: [
                              Card(
                                elevation: 5,
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: PrimaryColor,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: PrimaryColor.withOpacity(0.08),
                                          blurRadius: .5,
                                          spreadRadius: 1,
                                          offset:
                                          Offset(.0, .0), // shadow direction: bottom right
                                        )
                                      ],
                                  ),
                                  margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                                  child: Container(
                                    color:Colors.white.withOpacity(0.5),
                                    padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Bank Name",style: TextStyle(fontSize: 15,),),
                                            Text("Account No.",style: TextStyle(fontSize: 15,),),
                                          ],
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(bankinforeport[index]["banknm"].toString(),
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:SecondaryColor),
                                              ),
                                              Text(bankinforeport[index]["acno"].toString(),
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:SecondaryColor),
                                              ),
                                              /*Text(inforeport[index]["Link"] == null ? "" :inforeport[index]["Link"],style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: _colorAnim.value),)*/
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              )
                            ],
                          );

                        }
                    ),
                  ],
                ),
              ),
              //wallet info
              Container(
                  padding: EdgeInsets.only(top: 5, bottom: 5,left: 20,right: 20),
                  decoration: BoxDecoration(
                      color: PrimaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: PrimaryColor,
                          width: 2
                      )
                  ),
                  child: Text("Company Wallets Information",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  )),
              SizedBox(
                height: 5,
              ),
              Container(
                margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    walletinforeport.length == 0 ? Container(
                        padding: EdgeInsets.all(5),
                        child: Text("No DATA",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),))
                        : ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:walletinforeport.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            children: [
                              Card(
                                elevation: 5,
                                child: Container(
                                  decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: PrimaryColor.withOpacity(0.08),
                                          blurRadius: .5,
                                          spreadRadius: 1,
                                          offset:
                                          Offset(.0, .0), // shadow direction: bottom right
                                        )
                                      ],
                                      border: Border.all(
                                        color: PrimaryColor,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                                  child: Container(
                                    color:Colors.white.withOpacity(0.5),
                                    padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Wallet Name",style: TextStyle(fontSize: 15,),),
                                            Text("Wallet No.",style: TextStyle(fontSize: 15,),),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(walletinforeport[index]["walletname"].toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:SecondaryColor),
                                            ),
                                            Text(walletinforeport[index]["walletno"].toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:SecondaryColor),
                                            ),
                                            /*Text(inforeport[index]["Link"] == null ? "" :inforeport[index]["Link"],style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: _colorAnim.value),)*/
                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              )
                            ],
                          );

                        }
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
