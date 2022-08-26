import 'dart:convert';
import 'dart:io';

import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/numeric_pad.dart';
import 'package:myapp/CommanWidget/passcodePage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/data/localSecureStorage/flutterStorageHelper.dart';
import 'package:myapp/networkConfig/ApiBaseHelper.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/DealerMainPage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterMainPage.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:myapp/ui/pages/login/OtpTest.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'package:myapp/ui/pages/login/videoKyc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:encrypt/encrypt.dart' as encrypt;


class VerifyPhone extends StatefulWidget {
  final String email;
  final String pass;

  const VerifyPhone({Key key, this.email, this.pass}) : super(key: key);

  @override
  _VerifyPhoneState createState() => _VerifyPhoneState();
}

class _VerifyPhoneState extends State<VerifyPhone> {

  String code = "";
  bool _isloading = false;
  String netname,ipadd,modelname,androidid;
  String passType;
  String keyencoded2;
  String viencoded2;
  String accessToken = '';

  String role;
  Position _currentPosition;
  String lat,long,city,address,postcode;



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentLocation();
  }




  Future<void> _executeLogin(String user1,String pass1,String otp1,BuildContext ctx) async {
    var url = new Uri.http("api.vastwebindia.com", "/token");
    print(url);

    Map body = {
      'UserName': user1,
      'Password': pass1,
      'grant_type': 'password',
      'X-OTP':otp1
    };

    http.Response response = await http.post(
      url,
      headers: {"Accept": "*/*", "Authorization": 'bearer'+ accessToken,"value1": keyencoded2,
        "value2": viencoded2 },
      body: body,
    );

    print(response);

    try {
      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        print(dataa);
        /* final Map response = await ApiBaseHelper().post('/token', {}, body);*/
        var flutterStorage = FlutterStorageHelper();
        flutterStorage.addNewItem('accessToken', dataa['access_token']);
        flutterStorage.addNewItem('userId', dataa['userId']);
        flutterStorage.addNewItem('role', dataa['role']);
        //flutterStorage.addNewItem('tokendate', dataa['.expires']);

        authtask();
      }else{

        setState(() {
          _isloading = false;

        });

        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText:getTranslated(context, 'ok'),
                color: Colors.red,
                description: "Invalid OTP",
                title: getTranslated(context, 'Warning'),
                icon: Icons.cancel,
                onpress: (){ Navigator.of(context).pop();},
              );


            });


      }

    } catch (e) {

      print(e);

      setState(() {
        _isloading = false;

      });

      showDialog(
          context: context,
          builder: (BuildContext context) {
            return CustomDialog(
              buttonText:getTranslated(context, 'ok'),
              color: Colors.red,
              description: "Invalid OTP",
              title: getTranslated(context, 'Warning'),
              icon: Icons.cancel,
              onpress: (){ Navigator.of(context).pop();},
            );


          });
    }
  }
  static const platform = const MethodChannel('com.aasha/credoPay');

  Future<dynamic> getloctation() async {

    final prefs = await SharedPreferences.getInstance();
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

    setState(() {
      modelname = androidDeviceInfo.model;
      androidid = androidDeviceInfo.androidId;
      netname = prefs.getString('conntype');
      ipadd = prefs.getString('ipaddress');
    });

    try {
      final result = await platform.invokeMethod('getlocation');

      print(result);

      setState(() {
        lat = result['1'].toString();
        long = result['2'].toString();
        city = result['3'].toString();
        address = result['4'].toString();
        postcode = result['5'].toString();
      });

     return authtask2();


    } on PlatformException catch (e) {

      print(e);
      return authtask3();
    }

  }

  Future<void> authtask() async {

    final prefs = await SharedPreferences.getInstance();
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

    setState(() {
      modelname = androidDeviceInfo.model;
      androidid = androidDeviceInfo.androidId;
      netname = prefs.getString('conntype');
      ipadd = prefs.getString('ipaddress');
    });


    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    role = await storage.read(key: "role");



    try{


      var uri =
      new Uri.http("api.vastwebindia.com", "/Common/api/data/authenticate", {
        "Devicetoken": "fcmtoken",
        "ImeiNo": androidid,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": modelname,
        "IPAddress": ipadd,
        "Address": address,
        "City": city,
        "PostalCode": postcode,
        "InternetTYPE":netname
      });
      final http.Response response = await http.get(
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
        // ignore: unnecessary_statements
        SnackBar;
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

      });

      print(response);

      if (response.statusCode == 200) {
        _isloading = false;
        var data = json.decode(response.body);
        String status = data["status"].toString();

        if (status == "SUCCESS") {

          var message = data["message"]["Status"];
          var loginsts = data["message"]["APPLOGINSTATUS"];
          passType = data["message"]["BOXTYPE"];

          if(loginsts == "Y"){

            if(message == "BOXOPEN"){

              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VerifyPassCode(typePasscode: passType,)));


            }

            if (message == "BOXNOTOPEN") {
              _isloading = false;

              if(role == "Retailer"){

                var kycvideostatus = data["message"]["VIDEOKYC"];

                if(kycvideostatus =="VideoKYCNOTDONE"){

                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VideoKyc()));

                } else {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Dashboard()));
                }

              }else if (role == "Dealer"){

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => DealermaninDashboard()));
              }else{

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => MasterManinDashboard()));

              }

            } else {

            }

          }else{

            final storage = new FlutterSecureStorage();
            storage.deleteAll();

            setState(() {
              _isloading = false;

            });

            CoolAlert.show(
              backgroundColor: PrimaryColor.withOpacity(0.6),
              context: context,
              type: CoolAlertType.error,
              text: loginsts==null ?getTranslated(context, 'Something Went Wrong'):loginsts,
              title: getTranslated(context, 'Warning'),
              confirmBtnText: 'OK',
              confirmBtnColor: Colors.red,
              onConfirmBtnTap: (){
                Navigator.of(context).pop();},
            );
          }


        }else {

          return getloctation();

          /*String message = data["message"];
          final storage = new FlutterSecureStorage();
          storage.deleteAll();

          setState(() {
            _isloading = false;

          });*/

          /*CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.info,
            text: "Right now we are not able to proceed as we haven't received 'GPS Location' and 'GPRS Location' yet, please try again after changing current location or double click on Try Again button.",
            title: status,
            confirmBtnText: 'Try Again',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: (){
              Navigator.of(context).pop();
              getloctation();
            },
          );*/


        }
      } else {
        _isloading = false;
        throw Exception('Failed');
      }


    }catch(e){

      setState(() {
        _isloading = false;

      });

      final storage = new FlutterSecureStorage();
      storage.deleteAll();
    }

  }

  Future<void> authtask2() async {
    final storage = new FlutterSecureStorage();
    final prefs = await SharedPreferences.getInstance();
    var token = await storage.read(key: "accessToken");
    role = await storage.read(key: "role");


    try{

      var uri =
      new Uri.http("api.vastwebindia.com", "/Common/api/data/authenticate", {
        "Devicetoken": "fcmtoken",
        "ImeiNo": androidid,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": modelname,
        "IPAddress": ipadd,
        "Address": address,
        "City": city,
        "PostalCode": postcode,
        "InternetTYPE":netname
      });
      final http.Response response = await http.get(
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
        // ignore: unnecessary_statements
        SnackBar;
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }).timeout(Duration(seconds: 15), onTimeout: (){
        setState(() {

          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.black),textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

        });
      });

      print(response);

      if (response.statusCode == 200) {
        setState(() {
          _isloading = false;
        });
        var data = json.decode(response.body);
        String status = data["status"].toString();


        if (status == "SUCCESS") {

          var message = data["message"]["Status"];
          var loginsts = data["message"]["APPLOGINSTATUS"];
          passType = data["message"]["BOXTYPE"];
          var verifymailmob = data["message"]["VEREmailPhone"].toString();


          if(loginsts == "Y"){

            if(message == "BOXOPEN"){

              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (context) => VerifyPassCode(typePasscode: passType,)));
            }

            if (message == "BOXNOTOPEN") {
              _isloading = false;

              if(role == "Retailer"){

                /*_firebaseMessaging.subscribeToTopic("vastweb-retailer").then((value) => Text("value"));*/

                if(verifymailmob == "true"){

                  verifyusers();

                }else{

                  var kycvideostatus = data["message"]["VIDEOKYC"];
                  var referalcode = data["message"]["SELFREFFERALCODE"];
                  prefs.setString('referlcode', referalcode);
                  prefs.setString('kyvvideostatus', kycvideostatus);

                  if(kycvideostatus =="VideoKYCNOTDONE"){

                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VideoKyc()));

                  } else if(kycvideostatus == "VideoKYCPENDING"){

                    CoolAlert.show(
                      backgroundColor: PrimaryColor.withOpacity(0.6),
                      context: context,
                      type: CoolAlertType.warning,
                      text: "Your Video Kyc is Pending. Contact to Admin.",
                      title: "Pending",
                      confirmBtnText: 'OK',
                      confirmBtnColor: Colors.yellow[700],
                      onConfirmBtnTap: (){
                        setState(() {
                          _isloading = false;
                        });
                        final storage = new FlutterSecureStorage();
                        storage.deleteAll();
                        Navigator.of(context).pop();

                      },
                    );


                  }else {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Dashboard()));
                  }


                }



              }else if (role == "Dealer"){

                /* _firebaseMessaging.subscribeToTopic("vastweb-dealer").then((value) => Text("value"));*/

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => DealermaninDashboard()));
              }else{

                /* _firebaseMessaging.subscribeToTopic("vastweb-master").then((value) => Text("value"));*/

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => MasterManinDashboard()));

              }

            } else {

            }

          }else{

            final storage = new FlutterSecureStorage();
            storage.deleteAll();

            setState(() {
              _isloading = false;

            });


            CoolAlert.show(
              backgroundColor: PrimaryColor.withOpacity(0.6),
              context: context,
              type: CoolAlertType.error,
              text: "Contact to Admin. Please Check login status.",
              title: getTranslated(context, 'Warning'),
              confirmBtnText: 'OK',
              confirmBtnColor: Colors.red,
              onConfirmBtnTap: (){
                Navigator.of(context).pop();},
            );
          }


        } else {

          authtask3();
        }

      } else {
        _isloading = false;
        throw Exception('Failed');
      }


    }catch(e){

      final storage = new FlutterSecureStorage();
      storage.deleteAll();
    }

  }

  Future<void> authtask3() async {
    final storage = new FlutterSecureStorage();
    final prefs = await SharedPreferences.getInstance();
    var token = await storage.read(key: "accessToken");
    role = await storage.read(key: "role");


    try{

      var uri =
      new Uri.http("api.vastwebindia.com", "/Common/api/data/authenticate", {
        "Devicetoken": "fcmtoken",
        "ImeiNo": androidid,
        "Latitude": "No location get",
        "Longitude": "No location get",
        "ModelNo": modelname,
        "IPAddress": ipadd,
        "Address": "No location get",
        "City": "No location get",
        "PostalCode": "No location get",
        "InternetTYPE":netname
      });
      final http.Response response = await http.get(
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
        // ignore: unnecessary_statements
        SnackBar;
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }).timeout(Duration(seconds: 15), onTimeout: (){
        setState(() {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.black),textAlign: TextAlign.center),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      });

      print(response);

      if (response.statusCode == 200) {
        _isloading = false;
        var data = json.decode(response.body);
        String status = data["status"].toString();

        if (status == "SUCCESS") {
          var message = data["message"]["Status"];
          var loginsts = data["message"]["APPLOGINSTATUS"];
          passType = data["message"]["BOXTYPE"];
          var verifymailmob = data["message"]["VEREmailPhone"].toString();

          if(loginsts == "Y"){
            if(message == "BOXOPEN"){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VerifyPassCode(typePasscode: passType,)));
            }

            if (message == "BOXNOTOPEN") {

              _isloading = false;

              if(role == "Retailer"){

                /*_firebaseMessaging.subscribeToTopic("vastweb-retailer").then((value) => Text("value"));*/

                if(verifymailmob == "true"){

                  verifyusers();

                }else{

                  var kycvideostatus = data["message"]["VIDEOKYC"];
                  var referalcode = data["message"]["SELFREFFERALCODE"];
                  prefs.setString('referlcode', referalcode);
                  prefs.setString('kyvvideostatus', kycvideostatus);

                  if(kycvideostatus =="VideoKYCNOTDONE"){

                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VideoKyc()));

                  } else if(kycvideostatus == "VideoKYCPENDING"){

                    CoolAlert.show(
                      backgroundColor: PrimaryColor.withOpacity(0.6),
                      context: context,
                      type: CoolAlertType.warning,
                      text: "Your Video Kyc is Pending. Contact to Admin.",
                      title: "Pending",
                      confirmBtnText: 'OK',
                      confirmBtnColor: Colors.yellow[700],
                      onConfirmBtnTap: (){
                        setState(() {
                          _isloading = false;
                        });
                        final storage = new FlutterSecureStorage();
                        storage.deleteAll();
                        Navigator.of(context).pop();

                      },
                    );


                  }else {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Dashboard()));
                  }


                }



              }else if (role == "Dealer"){

                /* _firebaseMessaging.subscribeToTopic("vastweb-dealer").then((value) => Text("value"));*/

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => DealermaninDashboard()));
              }else{

                /* _firebaseMessaging.subscribeToTopic("vastweb-master").then((value) => Text("value"));*/

                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => MasterManinDashboard()));

              }

            } else {

            }

          }else{

            final storage = new FlutterSecureStorage();
            storage.deleteAll();

            setState(() {
              _isloading = false;

            });


            CoolAlert.show(
              backgroundColor: PrimaryColor.withOpacity(0.6),
              context: context,
              type: CoolAlertType.error,
              text: "Contact to Admin. Please Check login status.",
              title: getTranslated(context, 'Warning'),
              confirmBtnText: 'OK',
              confirmBtnColor: Colors.red,
              onConfirmBtnTap: (){
                Navigator.of(context).pop();},
            );
          }


        } else {

          String message = data["message"];
          final storage = new FlutterSecureStorage();
          storage.deleteAll();

          setState(() {
            _isloading = false;
          });


          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.6),
            context: context,
            type: CoolAlertType.error,
            text: message.toUpperCase(),
            title: getTranslated(context, 'Warning'),
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.red,
            onConfirmBtnTap: (){
              Navigator.of(context).pop();},
          );
        }

      } else {
        _isloading = false;
        throw Exception('Failed');
      }


    }catch(e){

      final storage = new FlutterSecureStorage();
      storage.deleteAll();
    }

  }

  Future<void> verifyusers() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.vastwebindia.com", "/Common/api/data/VeryFY_Profiles_users");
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
      var status = dataa["status"];

      setState(() {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => OTPTEST()));
      });
    } else {
      throw Exception('Failed');
    }
  }

  // ignore: non_constant_identifier_names
  Future<void> OTPCheck(String user4,String pass4,String key4,String vii4) async {
    String token = "";

    var uri = new Uri.http("api.vastwebindia.com", "/api/Account/getOtp",
        {
          "userid": user4,
          "pwd": pass4,
          "valuess1":key4,
          "valuesss2" :vii4,
        });
    final http.Response response = await http.get(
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

      // ignore: unnecessary_statements
      SnackBar;
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);


    } else {
      throw Exception('Service Failed');
    }
  }

  final snackBar = SnackBar(
    content: Text('Connection Problem!! Please try Again',style: TextStyle(color: Colors.yellowAccent),),
  );

  DateTime backbuttonpressedTime;
  final snackBar2 = SnackBar(
    content: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Double Click to exit app',textAlign: TextAlign.center,style: TextStyle(color: Colors.yellowAccent),),
      ],
    ),
  );
  Future<bool> _onbackpress() async {

    DateTime currentTime = DateTime.now();

    //Statement 1 Or statement2
    bool backButton = backbuttonpressedTime == null || currentTime.difference(backbuttonpressedTime) > Duration(seconds: 3);

    if (backButton) {
      backbuttonpressedTime = currentTime;
      // ignore: unnecessary_statements
      SnackBar;ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      return Future.value(false);
    }
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
        child: Scaffold(
        appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: IconButton(
            icon: Icon(Icons.arrow_back,color: Colors.black),
            onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
            },
          ),
        ),
        title: Text("Verify OTP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black,),),
        backgroundColor: TextColor,
        elevation: 0,
        centerTitle: true,
        textTheme: Theme.of(context).textTheme,),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[

              Expanded(
                child: Container(
                  color: TextColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text(
                          "OTP is sent to Your Number ",
                          style: TextStyle(
                            fontSize: 22,
                            color: Color(0xFF818181),
                          ),
                        ),
                      ),

                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            buildCodeNumberBox(code.length > 0 ? code.substring(0, 1) : ""),
                            buildCodeNumberBox(code.length > 1 ? code.substring(1, 2) : ""),
                            buildCodeNumberBox(code.length > 2 ? code.substring(2, 3) : ""),
                            buildCodeNumberBox(code.length > 3 ? code.substring(3, 4) : ""),
                            buildCodeNumberBox(code.length > 4 ? code.substring(4, 5) : ""),
                            buildCodeNumberBox(code.length > 5 ? code.substring(5, 6) : ""),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text(
                              "Didn't recieve code?",
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xFF818181),
                              ),
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            GestureDetector(
                              onTap: () {
                                //OTPCheck();
                                OTPCheckEncrypt(widget.email,widget.pass);
                              },
                              child: Text(
                                "Resend",
                                style: TextStyle(
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                          margin: EdgeInsets.only(left: 5, right: 5),
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.all(15),
                              backgroundColor: SecondaryColor,
                              shadowColor: Colors.transparent,
                            ),
                            onPressed: () async{

                              setState(() {
                                _isloading = true;
                              });

                              final prefs = await SharedPreferences.getInstance();
                              var dd= IpHelper().getCurrentLocation();
                              var hu= IpHelper().getconnectivity();
                              var hdddu= IpHelper().getLocalIpAddress();

                              DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                              AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                              modelname = androidDeviceInfo.model;
                              androidid = androidDeviceInfo.androidId;
                              netname = prefs.getString('conntype');
                              ipadd = prefs.getString('ipaddress');

                              //_executeLogin(code);

                              print(widget.email);
                              print(widget.pass);
                              _executeLoginEncrypt1(widget.email,widget.pass,code);

                            },
                            child: _isloading
                                ? Center(child: SizedBox(height: 20,
                              child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                            ),)
                                :Text("Verify OTP",
                                style: TextStyle(
                                  color: TextColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                )),
                          )
                      ),
                    ],
                  ),
                ),
              ),

              NumericPad(
                onNumberSelected: (value) {
                  print(value);
                  setState(() {
                    if(value != -1){
                      if(code.length < 6){
                        code = code + value.toString();
                      }
                    }
                    else{
                      code = code.substring(0, code.length - 1);
                    }
                    print(code);
                  });
                },
              ),

            ],
          )
      ),
    ),
        onWillPop: _onbackpress);
  }

  Widget buildCodeNumberBox(String codeNumber) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: SizedBox(
        width: 40,
        height: 40,
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFFF6F5FA),
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                  color: Colors.black26,
                  blurRadius: 25.0,
                  spreadRadius: 1,
                  offset: Offset(0.0, 0.75)
              )
            ],
          ),
          child: Center(
            child: Text(
              codeNumber,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F1F1F),
              ),
            ),
          ),
        ),
      ),
    );
  }

  getCurrentLocation() {
    Geolocator
        .getCurrentPosition(desiredAccuracy: LocationAccuracy.medium)
        .then((Position position) {
      setState(() {
        _currentPosition = position;
      });

      _getAddressFromLatLng();
    }).catchError((e) {
      print(e);
    });
  }

  _getAddressFromLatLng() async {
    try {
      List<Placemark> p = await placemarkFromCoordinates(
          _currentPosition.latitude, _currentPosition.longitude);

      Placemark place = p[0];

      setState(() {
        lat = _currentPosition.latitude.toString();
        long = _currentPosition.longitude.toString();
        address = place.street;
        city = place.locality;
        postcode = place.postalCode;
      });




    } catch (e) {
      print(e);
    }
  }

  void OTPCheckEncrypt(String name, String pass) async {
    var uuid = Uuid();
    var keyst = uuid.v1().substring(0, 16);
    var ivstr = uuid.v4().substring(0, 16);

    String keySTR = keyst.toString(); //16 byte
    String ivSTR = ivstr.toString(); //16 byte

    String keyencoded = base64.encode(utf8.encode(keySTR));
    String viencoded = base64.encode(utf8.encode(ivSTR));

    final key = encrypt.Key.fromUtf8(keySTR);
    final iv = encrypt.IV.fromUtf8(ivSTR);

    final encrypter = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

    final encrypted1 = encrypter.encrypt(name, iv: iv);
    final encrypted2 = encrypter.encrypt(pass, iv: iv);

    String username = encrypted1.base64;
    String userpass = encrypted2.base64;

    OTPCheck(username, userpass,keyencoded,viencoded);

  }


  void _executeLoginEncrypt1(String name1,String pass1,String code1) async {
    var uuid = Uuid();
    var keyst = uuid.v1().substring(0, 16);
    var ivstr = uuid.v4().substring(0, 16);

    String keySTR = keyst.toString(); //16 byte
    String ivSTR = ivstr.toString(); //16 byte

    keyencoded2 = base64.encode(utf8.encode(keySTR));
    print(keyencoded2);
    viencoded2 = base64.encode(utf8.encode(ivSTR));
    print(viencoded2);

    final key = encrypt.Key.fromUtf8(keySTR);
    final iv = encrypt.IV.fromUtf8(ivSTR);

    final encrypter = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

    final encrypted1 = encrypter.encrypt(name1, iv: iv);
    final encrypted2 = encrypter.encrypt(pass1, iv: iv);
    final encrypted3 = encrypter.encrypt(code1, iv: iv);

    String username1 = encrypted1.base64;
    print(username1);
    String userpass1 = encrypted2.base64;
    print(userpass1);
    String usercode1 = encrypted3.base64;
    print(usercode1);

    _executeLogin(username1, userpass1,usercode1,context);

  }

}