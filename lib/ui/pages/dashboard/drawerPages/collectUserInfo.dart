//@dart =2.9
import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart'as http;
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:uuid/uuid.dart';

class CollectuserInfo extends StatefulWidget {
  const CollectuserInfo({Key key}) : super(key: key);

  @override
  State<CollectuserInfo> createState() => _CollectuserInfoState();
}

class _CollectuserInfoState extends State<CollectuserInfo> {

  bool showvalue1 = false;
  bool showvalue2 = false;
  bool showvalue3 = false;
  bool showvalue4 = false;
  bool showvalue5 = false;
  String name5 = "NotSelect";
  String email5 = "NotSelect";
  String address5 = "NotSelect";
  String mobile5 = "NotSelect";
  var obj = {};
  Position _currentPosition;
  String netname, ipadd, modelname, androidid, lat, long, city, address, postcode;
  bool _isloading = false;

  String firmname = "";
  String adminfirmname = "";
  String balance = "";
  String photo = "";
  String header = "";

  String userid1 = "";
  String  name1 = "";
  String firmName1 = "";
  String mobile1 = "";
  String pinCode1 = "";
  String email1  = "";
  String address1 = "";
  String district1 = "";
  String districtId1 = "";
  String state1 = "";
  String stateId1 = "";
  String cityName1 = "";
  String aadharNumber1 =  "";
  String panNumber1 = "";
  String gstNumber1 = "";
  String status1 = "";
  String moneyStatus1 = "";
  String accountNumber1 = "";
  String accHolder1 = "";
  String accIfsc1 = "";
  String bankname1 = "";
  String bankAddress1 = "";
  String joinDate1 = "";
  String dobDate1  = "";
  String panPath1 = "";
  String aadharFrontPath1 = "";
  String aadharBackPath1  = "";
  String registerPath1 = "";
  String agreementPath1 = "";
  String selfieShop1 = "";
  String gstCertificatePath1 = "";
  String retailerPhoto1 = "";
  String checkAadharFrontPath1 = "";
  String checkAadharbackpath1 = "";
  String checkPanPath1 = "";
  String checkSelfieShop1 = "" ;
  String checkRegisterPath1 = "";
  String checkServiceAgrementPath1 = "";
  String aadharStatus1 = "";
  String panStatus1 = "";
  String selfieShopStatus1  = "";
  String businessType1 = "";
  String businessTypeCode1 = "";
  String serviceAgreeStatus1 = "";

  String pinNumber1 = "1234";
  String password1  =  "123456";

  String dateNow = "";
  String dobNow = "";
  String aadharFront = "";
  String aadharBack = "";
  String pan = "";

  String uploadType = "";
  String viewType = "";
  bool isloading = false;
  String roll1 = "Retailer";
  String dialogName = "Upload Aadhar Front Pic";

  Future<void> userInfo(String username7,String useremail7,
      String useraddress7,String usermobile7,String key7,String vii7) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var uri = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/Retailerrequestdata",
        {
          "name": username7,
          "email": useremail7,
          "address":useraddress7,
          "mobile" :usermobile7,
          "value1":key7,
          "value2":vii7,
        });
    final http.Response response = await http.post(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      // ignore: missing_return
    ).timeout(Duration(seconds: 30), onTimeout: (){
      setState(() {
        _isloading = false;

      });

    });

    print(response);

    if (response.statusCode == 200) {
      setState(() {
        _isloading = false;
      });
      var data = json.decode(response.body);
      var Status = data["status"].toString();
      var msz = data["message"].toString();

      if(Status == "SUCCESS"){

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: msz + "\n Plaese Contact To Dealer",
          title: Status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.pop(context);
            setState(() {
              _isloading = false;
            });
            },
        );


      }else{
      }

    } else {
      throw Exception('Service Failed');
    }
  }


  Future<void> remProfile() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/v1.1/data/Rem_profile");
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
      var dataa1 = json.decode(response.body);
      var result = dataa1["data"];
      var keyy = dataa1["value1"];
      var vii = dataa1["value2"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted1 =
      encrypter.decrypt(encrypt.Encrypted.fromBase64(result), iv: iv);

      var data2 = json.decode(decrypted1);


      userid1 = data2["UserID"];
      name1 = data2["Name"];
      firmName1 = data2["firmName"];
      mobile1 = data2["Mobile"];
      pinCode1 = data2["PIN"];
      email1 = data2["Email"];
      address1 = data2["Address"];
      /*district1 = data2["District"];
      districtId1 = data2["DistrictID"].toString();
      state1 = data2["State"];
      stateId1 = data2["StateID"].toString();
      cityName1 = data2["Cityname"];
      aadharNumber1 = data2["Aadhar"];
      panNumber1 = data2["PAN"];
      gstNumber1 = data2["GST"];
      status1 = data2["Status"];
      moneyStatus1 = data2["MoneySts"].toString();
      accountNumber1 = data2["Bankaccountno"];
      accHolder1 = data2["accountholder"];
      accIfsc1 = data2["Ifsccode"];
      bankname1 = data2["bankname"];
      bankAddress1 = data2["bankAddress"];
      joinDate1 = data2["JoinDate"];
      dobDate1 = data2["dob"];


      checkRegisterPath1 = data2["chkRegistractioncertificatepath"].toString();
      checkServiceAgrementPath1 = data2["chkserviceagreementpath"].toString();
      checkPanPath1 = data2["chkpanpath"].toString();
      checkAadharFrontPath1 = data2["chkaadharfront"].toString();
      checkAadharbackpath1 = data2["chkaadharback"].toString();
      checkSelfieShop1 = data2["chkShopwithSalfie"].toString();
      aadharStatus1 = data2["aadharsts"];
      panStatus1 = data2["PSAStatus"];
      retailerPhoto1 = data2["Photo"].toString();
      panPath1 = data2["pancardPath"].toString();
      aadharBackPath1 = data2["aadharcardBacksidePath"].toString();
      aadharFrontPath1 = data2["aadharcardPath"].toString();
      selfieShop1 = data2["ShopwithSalfie"].toString();
      selfieShopStatus1 = data2["ShopwithSalfieStatus"];
      serviceAgreeStatus1 = data2["Iserviceagreementtatus"].toString();
      businessType1 = data2["BusinessType"];
      businessTypeCode1 = data2["BusinessTypeCode"];

      DateTime dateJoin = DateTime.parse(joinDate1);
      dateNow = DateFormat.yMd().format(dateJoin);*/


    } else {
      throw Exception('Failed to load themes');
    }


  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    remProfile();
  }


  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text("  Collect User Info",style: TextStyle(color: Colors.white),),
            backgroundColor: SecondaryColor,
          ),
          body: Container(
            color: Colors.white,
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Container(
                  child: Text("User Can Request To Delete Personal Data",
                    style: TextStyle(color: PrimaryColor,fontSize: 16,fontWeight: FontWeight.bold),),
                ),
                Row(
                  children: [
                    Checkbox(
                      visualDensity:VisualDensity(horizontal: 0),
                      activeColor: SecondaryColor,
                      value: this.showvalue1,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (bool value) async {
                        setState(() {
                          this.showvalue1 = value;
                        });
                      },
                    ),
                    Container(
                      width: 130,
                      child: Text("User Name",style: TextStyle(
                        color: SecondaryColor,
                        fontSize: 14,
                      ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      visualDensity:VisualDensity(horizontal: 0),
                      activeColor: SecondaryColor,
                      value: this.showvalue2,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (bool value) async {
                        setState(() {
                          this.showvalue2 = value;
                        });
                      },
                    ),
                    Container(
                      width: 130,
                      child: Text("User Email",style: TextStyle(
                        color: SecondaryColor,
                        fontSize: 14,
                      ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      visualDensity:VisualDensity(horizontal: 0),
                      activeColor: SecondaryColor,
                      value: this.showvalue3,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (bool value) async {
                        setState(() {
                          this.showvalue3 = value;
                        });
                      },
                    ),
                    Container(
                      width: 130,
                      child: Text("User Address",style: TextStyle(
                        color: SecondaryColor,
                        fontSize: 14,
                      ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      visualDensity:VisualDensity(horizontal: 0),
                      activeColor: SecondaryColor,
                      value: this.showvalue4,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (bool value) async {
                        setState(() {
                          this.showvalue4 = value;
                        });
                      },
                    ),
                    Container(
                      width: 130,
                      child: Text("User Mobile",style: TextStyle(
                        color: SecondaryColor,
                        fontSize: 14,
                      ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: EdgeInsets.all(10),
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      primary: PrimaryColor
                    ),
                    onPressed: (){

                      setState(() {
                        _isloading = true;

                      });

                      String collect1 = showvalue1.toString();
                      String collect2 = showvalue2.toString();
                      String collect3 = showvalue3.toString();
                      String collect4 = showvalue4.toString();
                      var obj = {};

                      if(collect1 == "true"){
                        name5 = name1.toString();
                        //obj["Name"] = name1.toString();
                      }
                      if(collect2 == "true"){
                        email5 = email1.toString();
                        //obj["Email"] = name1.toString();
                      }
                      if(collect3 == "true"){
                        address5 = address1.toString();
                      }
                      if(collect4 == "true"){
                        mobile5 = mobile1.toString();
                      }

                      userInfoEncrypt(name5,email5,address5,mobile5);



                    },
                    child: _isloading ? Center(child: SizedBox(
                      height: 20,
                      child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                    ),):Text(
                      "Submit Request",style: TextStyle(
                      fontWeight: FontWeight.bold,fontSize: 15
                    ),
                    ),
                  )
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Text("NOTE :-",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: PrimaryColor),),
                      Text("Following Data Use In Account management",style: TextStyle(color: SecondaryColor),),
                    ],
                  ),
                )

              ],
            ),

          ),
        ),
      ),

    );
  }

  void userInfoEncrypt(String name6, String email6,String address6,String mobile6) async {
    var uuid = Uuid();
    var keyst = uuid.v1().substring(0, 16);
    var ivstr = uuid.v4().substring(0, 16);

    String keySTR = keyst.toString(); //16 byte
    String ivSTR = ivstr.toString(); //16 byte

     String keyencoded1 = base64.encode(utf8.encode(keySTR));
      print(keyencoded1);
     String viencoded1= base64.encode(utf8.encode(ivSTR));
      print(viencoded1);

    final key = encrypt.Key.fromUtf8(keySTR);
    final iv = encrypt.IV.fromUtf8(ivSTR);

    final encrypter = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

    final encrypted1 = encrypter.encrypt(name6, iv: iv);
    final encrypted2 = encrypter.encrypt(email6, iv: iv);
    final encrypted3 = encrypter.encrypt(address6, iv: iv);
    final encrypted4 = encrypter.encrypt(mobile6, iv: iv);

    String username2 = encrypted1.base64;
    String useremail2 = encrypted2.base64;
    String useraddress2 = encrypted3.base64;
    String usermobile2 = encrypted4.base64;


    userInfo(username2,useremail2,useraddress2,usermobile2,keyencoded1,viencoded1);

  }

}
