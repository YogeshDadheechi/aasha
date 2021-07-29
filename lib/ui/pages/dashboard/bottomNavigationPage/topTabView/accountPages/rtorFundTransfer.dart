import 'dart:convert';

import 'package:device_info/device_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/Account.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:http/http.dart'as http;

import '../../../DealerMainPage.dart';

class RToRFund extends StatefulWidget {
  const RToRFund({Key key}) : super(key: key);

  @override
  _RToRFundState createState() => _RToRFundState();
}

class _RToRFundState extends State<RToRFund> {

  TextEditingController mobileController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController reAmountController = TextEditingController();
  TextEditingController commentController = TextEditingController();


  String modelname,androidid,lat,long,city,address,postcode,netname,ipadd;
  String deviceToken = "token";

  bool btnclick = false;
  bool _isloading = false;
  bool _validate = false;

  String retailerFirm = "";
  String retailerEmail = "";
  String retailerMobile = "";
  String retailerName = "";




  Future<void> rtorFundTransfer(String retailer2, String amount1,String comment2,String ip2,
      String device2,String latitude2,String longitude2,String model2,String city2,String postal2,
      String internet2,String address2,String key1,String vii1) async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var uri = new Uri.http("api.vastwebindia.com", "/Retailer/api/data/rem_rem_fund_transfer", {
      "RetailerId":retailer2,
      "txtbal": amount1,
      "comment": comment2,
      "IP": ip2,
      "Devicetoken": device2,
      "Latitude": latitude2,
      "Longitude": longitude2,
      "ModelNo": model2,
      "City": city2,
      "PostalCode": postal2,
      "InternetTYPE": internet2,
      "Addresss": address2,
      "value1": key1,
      "value2": vii1,


    });
    final http.Response response = await http.post(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {
        _isloading = false;

      });
    });

    print(response);

    if (response.statusCode == 200) {

      _isloading = false;

      var data1 = json.decode(response.body);
      var status = data1["Response"];
      var msz = data1["Message"];

      if (status == "Success") {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText: "ok",
                color: Colors.green,
                description:msz,
                title: status,
                icon: Icons.check_circle,
                /*onpress: () => Navigator.of(context).pop(),*/
                onpress: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Account()));
                },
              );
            });
      } else {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText: "ok",
                color: Colors.red,
                description: msz,
                title: status,
                icon: Icons.dangerous,
                onpress: () {
                  setState(() {
                    _isloading = false;
                  });
                  Navigator.of(context).pop();
                },
              );
            });
      }
    }


    else {
      _isloading = false;


      throw Exception('Failed to load data from internet');
    }
  }





  Future<void> retailerInformation(String retailer) async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var uri = new Uri.http("api.vastwebindia.com", "/Retailer/api/data/rem_rem_Information", {
      "rememail":retailer,


    });
    final http.Response response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {
        _isloading = false;

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data1 = json.decode(response.body);
      var status = data1["sts"];
      var msz = data1["data"];

      if(status == "Success") {

        setState(() {

          retailerFirm  =  msz["Frm_Name"];
          retailerEmail = msz["Email"];
          retailerMobile = msz["Mobile"];
          retailerName = msz["RetailerName"];
          retailerDetailsdialog();

        });

      }


    }
    else {

      throw Exception('Failed to load data from internet');
    }
  }



  void retailerDetailsdialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.circular(5),
            ),
            alignment: Alignment.topLeft,
            child: AlertDialog(

              insetPadding: EdgeInsets.only(bottom: 0),
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.all(0),
              contentPadding: EdgeInsets.only(left: 10, right: 10),
              title: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: PrimaryColor,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(5),topRight: Radius.circular(5))
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                                top: 5, bottom: 5, left: 10, right: 10),
                            child: Text(
                              'Retailer Info',
                              style:
                              TextStyle(color: Colors.white, fontSize: 18),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(
                            Icons.clear,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),


              content: Container(
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Retailer Name : ",
                          style: TextStyle(fontSize: 14,),
                        ),
                        Container(
                          child: Expanded(
                            child: Text(retailerName == null ? "" :retailerName,
                              style: TextStyle(color: SecondaryColor,fontSize: 14,fontWeight: FontWeight.bold),
                              overflow: TextOverflow.clip,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Text(
                          "Firm Name : ",
                          style: TextStyle(fontSize: 14,),
                        ),
                        Expanded(
                          child: Text(retailerFirm == null ? "" : retailerFirm,
                            style: TextStyle(color: SecondaryColor,fontSize: 14,fontWeight: FontWeight.bold),
                            overflow: TextOverflow.clip,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Text(
                          "Mobile No. : ",
                          style: TextStyle(fontSize: 14,),
                        ),
                        Expanded(
                          child: Text(retailerMobile == null ? "" : retailerMobile,
                            style: TextStyle(color: SecondaryColor,fontSize: 14,fontWeight: FontWeight.bold),
                            overflow: TextOverflow.clip,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Text(
                          "Email Id : ",
                          style: TextStyle(fontSize: 14,),
                        ),
                        Expanded(
                          child: Text(retailerEmail == null ? "" : retailerEmail,
                            style: TextStyle(color: SecondaryColor,fontSize: 14,fontWeight: FontWeight.bold),
                            overflow: TextOverflow.clip,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            ),
          );
        });
  }



  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: CenterAppbarTitle(
        svgImage: 'assets/pngImages/BBPS.png',
        topText: "Selected Info",
        selectedItemName: "RToR Fund Transfer",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(10.0),
                ),
              ),
              child: InputTextField(
                obscureText: false,
                controller: mobileController,
                label: "Enter Retailer ID",
                onChange: (String val) {

                  if(val.length == 10) {

                    retailerInformation(mobileController.text);


                  }else{

                    /*String email =  mobileController.text;*/

                    /*bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
                    print(emailValid);*/

                    retailerInformation(mobileController.text);


                  }

                 },
                labelStyle: TextStyle(color: PrimaryColor),
                /*iButton: SizedBox(
                    height: 10,
                    width: 25,
                    child: Container(
                        margin: EdgeInsets.only(
                            top: 6,
                            left: 6,
                            right: 20,
                            bottom: 10),
                        *//* color: SecondaryColor,*//*
                        child: TextButton(
                          style: ButtonStyle(
                            shape:
                            MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    30),
                              ),
                            ),
                            padding:
                            MaterialStateProperty.all(
                                EdgeInsets.zero),
                          ),
                          child: Icon(
                            Icons.info,
                            color: SecondaryColor,
                            size: 35,
                          ),
                          onPressed: retailerDetailsdialog,
                        )))*/
              ),
            ),

            Container(
              child:InputTextField(
                keyBordType: TextInputType.number,
                controller: amountController,
                label: "Amount",
                obscureText: false,
                labelStyle: TextStyle(
                  color: PrimaryColor,
                ),
                borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                onChange: (String value) {

                },
              ),

            ),
            Container(
              child:InputTextField(
                keyBordType: TextInputType.number,
                controller: reAmountController,
                label: " ReEnter Amount",
                errorText:  _validate ? '' : null,
                obscureText: false,
                labelStyle: TextStyle(
                  color: PrimaryColor,
                ),
                borderSide: BorderSide(width: 2, style: BorderStyle.solid),

                onChange: (String val){

                  String enteramnt = amountController.text;
                  String reenteramntt = reAmountController.text;

                  if(enteramnt == reenteramntt){

                    setState(() {
                      btnclick =true;
                      _validate = false;
                    });
                  }else{

                    setState(() {
                      _validate = true;
                    });

                  }

                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "null";
                  }
                  return null;
                },

              ),

            ),
            Container(
              child:InputTextField(
                controller: commentController,
                label: "Comments",
                obscureText: false,
                labelStyle: TextStyle(
                  color: PrimaryColor,
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "null";
                  }
                  return null;
                },

                borderSide: BorderSide(width: 2, style: BorderStyle.solid),

              ),

            ),


            MainButtonSecodn(
                onPressed:btnclick == false ? null : () async {
                  String enteramnt = amountController.text;
                  String reenteramntt = reAmountController.text;

                  if (enteramnt == reenteramntt) {
                    setState(() {
                      _validate = false;
                      _isloading = true;
                    });

                    final prefs = await SharedPreferences.getInstance();
                    var dd = IpHelper().getCurrentLocation();
                    var hu = IpHelper().getconnectivity();
                    var hdddu = IpHelper().getLocalIpAddress();
                    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                    modelname = androidDeviceInfo.model;
                    androidid = androidDeviceInfo.androidId;

                    lat =     prefs.getString('lat2');
                    long =    prefs.getString('long2');
                    city =     prefs.getString('city2');
                    address = prefs.getString('add2');
                    postcode=prefs.getString('post2');
                    netname = prefs.getString('conntype');
                    ipadd =   prefs.getString('ipaddress');

                    retailerFundEncription(mobileController.text,commentController.text,
                    ipadd,deviceToken,lat,long,androidid,city,postcode,netname,address);

                  } else {
                    setState(() {
                      _validate = true;
                    });
                  }
                },
                color: SecondaryColor,
                btnText:Expanded(
                    child: _isloading ? Center(child: SizedBox(
                      height: 20,
                      child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                    ),) :
                    Text("Fund Transfer",style: TextStyle(color: Colors.white),)
                )
            ),


          ],


        ),



      ),
    );
  }

  void retailerFundEncription(String retailer, String comment,String ip, String device,
      String latitude,String longitude,String model,String city,String postal,
      String internet,String address) async{


    var uuid = Uuid();
    var keyst = uuid.v1().substring(0,16);
    var ivstr = uuid.v4().substring(0,16);

    String keySTR = keyst.toString(); //16 byte
    String ivSTR =  ivstr.toString(); //16 byte

    String keyencoded = base64.encode(utf8.encode(keySTR));
    String viencoded = base64.encode(utf8.encode(ivSTR));


    final key = encrypt.Key.fromUtf8(keySTR);
    final iv = encrypt.IV.fromUtf8(ivSTR);

    final encrypter = encrypt.Encrypter(encrypt.AES(key,mode: encrypt.AESMode.cbc,padding: 'PKCS7'));

    final encrypted1 =encrypter.encrypt(retailer, iv: iv);
    final encrypted2 =encrypter.encrypt(comment, iv: iv);
    final encrypted3 =encrypter.encrypt(ip, iv: iv);
    final encrypted4 =encrypter.encrypt(device, iv: iv);
    final encrypted5 =encrypter.encrypt(latitude, iv: iv);
    final encrypted6 =encrypter.encrypt(longitude, iv: iv);
    final encrypted7 =encrypter.encrypt(model, iv: iv);
    final encrypted8 =encrypter.encrypt(city, iv: iv);
    final encrypted9 =encrypter.encrypt(postal, iv: iv);
    final encrypted10 =encrypter.encrypt(internet, iv: iv);
    final encrypted11 =encrypter.encrypt(address, iv: iv);


    String amount = reAmountController.text;

    String retailer1 = encrypted1.base64;
    String comment1 = encrypted2.base64;
    String ip1 = encrypted3.base64;
    String device1 = encrypted4.base64;
    String latitude1 = encrypted5.base64;
    String longitude1 = encrypted6.base64;
    String model1 = encrypted7.base64;
    String city1 = encrypted8.base64;
    String postal1 = encrypted9.base64;
    String internet1 = encrypted10.base64;
    String address1 = encrypted11.base64;


    rtorFundTransfer(retailer1,amount,comment1,ip1,device1,latitude1,longitude1,model1,city1,
        postal1,internet1,address1,keyencoded,viencoded);

  }


}
