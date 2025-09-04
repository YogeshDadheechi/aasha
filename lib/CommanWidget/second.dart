//@dart=2.12
import 'dart:convert';
import 'package:device_info/device_info.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_qr_bar_scanner/qr_bar_scanner_camera.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart' as http;
import 'package:share/share.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../ui/pages/Languages/localization/language_constants.dart';
import '../ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/UPI/upiresponse.dart';
import '../ui/pages/locations/IpHelper.dart';
import '../ui/pages/login/login.dart';

class Second extends StatefulWidget {
  @override
  _SecondState createState() => _SecondState();
}

class _SecondState extends State<Second> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool obscure = true;
  late Position _currentPosition;
  late String adhrrr, pancc;
  late String netname,
      ipadd,
      modelname,
      androidid,
      lat,
      long,
      city,
      address,
      postcode,
      status;
  String name="";
  late String upiid = "", Upiname = "", senderno = '', uniqueid = '', amounts;
  String _qrInfo = 'Scan a QR/Bar code';
  String pinHint = "PIN";
  bool camState = false;
  bool amounthandle = false;
  bool _isloading = false;

  List benelist=[];
  List benificiarylist=[];

/*  void getnum() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      var sendnum = prefs.getString("sendnum");
      //var sendname = prefs.getString("sendname");
      //var remid  = prefs.getString("remidd");
      //var consumelimit = prefs.getString("consumelim");
     // var remainlimit = prefs.getString("remainlim");
      //var kystus = prefs.getString("kycsts");
     // var usphoto = prefs.getString("photo");

      *//*if(kystus == "true"){

        setState(() {
          var kycstatus = "Done";
        });
      }else{

        setState(() {
          var kycstatus = "Not Done";
        });
      }

      if(usphoto != ""){

        setState(() {
          var image = base64.decode(usphoto!);
        });
      }else{

        setState(() {
          usphoto = null;
        });

      }*//*

      remeterdetails(sendnum!);
    });
  }*/

  /* Future<void> remeterdetails(senderno) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    final prefs = await SharedPreferences.getInstance();

    var url1 = new Uri.http(
        "api.ganeshpay.in", "/Money/api/Money/GetBeneficiaryList", {
      "sender_number": senderno,
    });

    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      debugPrint("datata: $data");

      var addinfo = data["ADDINFO"];
      var status = addinfo["statuscode"];

      if (status == "TXN") {
         benelist = addinfo["data"]["beneficiary"];
       // remid = addinfo["data"]["remitter"]["id"];

        setState(() {
          benificiarylist = benelist;
          //name=benificiarylist[index]["name"]
        });
      } else if (status == "RNF") {
        prefs.setString('sendnum', number);

        Navigator.pop(context);
      }
    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }*/


  Future<void> getRegister() async {
    print(upiid);
    print(Upiname);
    final storage = FlutterSecureStorage();
    final token = await storage.read(key: "accessToken");
    print(token);
    final senderno =
        newNumber.text; // Assuming newNumber is a TextEditingController
    var url = Uri.http(
      "api.ganeshpay.in",
      "/UPI/api/UPI/RegisterBeneficiary",
      {
        'senderno': senderno,
        'account': upiid,
        'benname': Upiname,
      },
    );

    try {
      final http.Response response = await http.get(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      setState(() {
        addloader = false;
      });

      print(response);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var info = data["ADDINFO"];
        var msg = info["message"];
        var status = info["status"];

        if (status == true) {
          requestToPayment(_qrInfo);

          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text('Done'),
                  content: Text('Added Successfully.'),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); //
                        // Close the alert dialog
                      },
                      child: Text('Close'),
                    ),
                  ],
                );
              });
        } else {
          requestToPayment(_qrInfo);

          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text('Failed'),
                  content: Text("${senderno} Number Is Already Register !"),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () {
                        requestToPayment(_qrInfo);
                        Navigator.of(context).pop(); // Close the alert dialog
                      },
                      child: Text('Close'),
                    ),
                  ],
                );
              });
        }
        print(data);
        print(msg);
        print(status);

        // Handle the response data as needed
      } else {
        // Handle errors based on response.statusCode
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print(e);
      // Handle other errors
    }
  }

  Future<void> requestToPayment(String qrInfo) async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = Uri.http("api.ganeshpay.in", "/UPI/api/UPI/getqr");

    try {
      final http.Response response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'VPA': qrInfo,
          // Add other parameters as needed
        },
      );

      print(url);
      print(response);
      print(_qrInfo);
      print(response.statusCode);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print(data);
        upiid = data["vpaid"];
        Upiname = data["Name"];
        senderno = data["senderno"];
        amounts = data["amount"];
        print(senderno);
        //remeterdetails(senderno);
        genuniqeid(Upiname, upiid);
        if (senderno == null) {
          setState(() {
            button = false;
            textf = true;
            addloader = false;
          });
        } else /*if(amounts==null){
          setState(() {
            amounthandle = true;
          });
        }else*/
        {
          setState(() {
            button = true;
            textf = false;
          });
        }

        if (amounts == null) {
          setState(() {
            // button = true;

            amounthandle = false;
          });
        } else {
          setState(() {
            button = true;
            amounthandle = true;
          });
        }
        setState(() {
          upiid;
          Upiname;
          amntController;
        });
        // Handle successful response
      }
    } catch (e) {
      print(e);
      // Handle errors
    }
  }

  Future<void> genuniqeid(String name, String accnum) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a!;

    var uri = new Uri.http(
        "api.ganeshpay.in", "/Money/api/data/imps_Generate_Unique_ID");
    final http.Response response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(
      Duration(seconds: 12),
    );

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var unqid = data["Message"];
      setState(() {
        uniqueid = unqid;
      });
      print(uniqueid);
    } else {
      throw Exception('Failed to load data from internet');
    }
  }
  var data1 = '';
  Future<void> sendmoneyapi(
      String name,
      String userid,
      String num,
      String ifsc,
      String benefiid,
      String amunt,
      String dmtpin,
      String accno,
      String mode,
      String devicid,
      String bnkname,
      String ipaddr,
      String lat,
      String long,
      String model,
      String address,
      String city,
      String postcode,
      String intype,
      String key,
      String iv) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/Money/api/Money/yyyy2");

    Map map = {
      "umm": userid,
      "name":name,
      "snn": num,
      "fggg": ifsc,
      "eee": benefiid,
      "ttt": amunt,
      "nnn": dmtpin,
      "nttt": accno,
      "peee": mode,
      "nbb": devicid,
      "bnm": bnkname,
      "kyc": '',
      "ip": ipaddr,
      "mac": "",
      "ottp": '',
      "Devicetoken": city,
      "Latitude": lat,
      "Longitude": long,
      "ModelNo": model,
      "Address": address,
      "City": city,
      "PostalCode": postcode,
      "InternetTYPE": intype,
      "value1": key,
      "value2": iv,
      "uniqueid": uniqueid
    };

    String body = json.encode(map);

    try {
      http.Response response = await http
          .post(
        url,
        headers: {
          "Content-type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token"
        },
        body: body,
      )
          .timeout(
        Duration(seconds: 15),
      );

      print(response);

      if (response.statusCode == 200) {
        setState(() {
          _isloading = false;
          //btnclick = true;
        });

        var data = json.decode(response.body);
        print(data);
        var acccno = data["Accountno"];
        var ifscodee = data["Ifsccode"];
        var amountt = data["TotalAmount"].toString();
        var bnknamee = data["BankName"];
        var dateortime = data["Time"];
        var detsils = data["data"];
        var statuss = detsils[0]["Status"];
        var bnkrrid = detsils[0]["bankrefid"];
        if (statuss==true || statuss=="Success") {

          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation1, animation2) => Upiresponse( qrupi: "Scan QR Coder",bankname: bnknamee,accnum:acccno ,bankrrn: bnkrrid,status: statuss,ifsc: "UPI",date: dateortime,mode: "UPI ID",amount: amountt,sservicefee: "",name: Upiname,),
              transitionDuration: Duration(seconds: 0),
            ),);
        } else if(statuss=="Failed"){
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation1, animation2) => Upiresponse( qrupi: "Scan QR Coder",bankname: bnknamee,accnum:acccno ,bankrrn: bnkrrid,status: statuss,ifsc: "UPI",date: dateortime,mode: "UPI ID",amount: amountt,sservicefee: "",name: Upiname,),
              transitionDuration: Duration(seconds: 0),
            ),);
          /*      Navigator.push(context,MaterialPageRoute(builder: (context)=>ResponseScreen(status: statuss, transId: uniqueid, dateTime: dateortime, amount: amountt, upiname:Upiname, message: bnkrrid, upiid: upiid,
          )));*/
        }else if(statuss=="Pending"){
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation1, animation2) => Upiresponse(bankname: bnknamee,accnum:acccno ,bankrrn: bnkrrid,status: statuss,ifsc: "UPI",date: dateortime,mode: "UPI ID",amount: amountt,sservicefee: "",name: Upiname,),
              transitionDuration: Duration(seconds: 0),
            ),);
        }
        /*    Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation1, animation2) => Upiresponse(bankname: bnknamee,accnum:acccno ,bankrrn: bnkrrid,status: statuss,ifsc: "UPI",date: dateortime,mode: "UPI ID",amount: amountt,sservicefee: servicefee.text,name: Upiname,),
            transitionDuration: Duration(seconds: 0),
          ),);*/
      } else if (response.statusCode == 401) {
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LoginPage()));
      } else {
        _isloading = false;
        throw Exception('Failed to load themes');
      }
    } catch (e) {}
  }

  String hint = "Amount";
  qrCallback(String code) {
    setState(() {
      camState = false;
      _qrInfo = code;
      print(_qrInfo);
      setState(() {
        _qrInfo = code;
      });
      requestToPayment(_qrInfo);
    });
  }
  bool button2 = false;
  bool button = false;
  bool addloader = false;
  bool loader = true;
  @override
  void initState() {
    super.initState();
    //getnum();
    getdata();
    getCurrentLocation();
    setState(() {
      upiid;
      data1;
      Upiname;
      amntController;
      senderno;
      camState = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      /* floatingActionButton:
      FloatingActionButton(
        onPressed: () {
          newNumber.clear();
          pin.clear();
          amntController.clear();
          if (camState == true) {
            amntController.clear();
            newNumber.clear();
            pin.clear();
            setState(() {
              amntController.clear();
              newNumber.clear();
              pin.clear();
              camState = false;
            });
          } else {
            setState(() {
              amntController.clear();
              newNumber.clear();
              pin.clear();
              camState = true;
            });
          }
        },
        child: Icon(Icons.refresh,size: 40,color: Colors.white,),
        backgroundColor: Colors.green, // Set the background color here
      ),*/

      body: camState
          ? Center(
        child: SizedBox(
          /* height: 500,
          width: 500,*/
          child: QRBarScannerCamera(
            onError: (context, error) => Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red),
            ),
            qrCodeCallback: (code) {
              qrCallback(code!);
            },
          ),
        ),
      )
          : SingleChildScrollView(scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Center(
            child: SizedBox(
              child:
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "Paying $Upiname",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified,
                        color: Colors.green,
                        size: 30,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            "Banking Name",
                            style: TextStyle(fontSize: 18),
                          ),
                          SizedBox(width: 5),
                          Text(
                            Upiname?.toUpperCase() ?? "",
                            style: TextStyle(fontSize: 18),
                          ),
                          SizedBox(width: 5)
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(upiid ?? "", style: TextStyle(fontSize: 15)),
                      IconButton(
                          onPressed: () {
                            _copyToClipboard(upiid);
                          },
                          icon: Icon(Icons.copy_all))
                    ],
                  ),
                  /*  SizedBox(
                    height: 50,
                    child: Text(senderno ?? ""),
                  ),*/
                  SizedBox(
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Sender Number"),
                        SizedBox(
                          width: 5,
                        ),
                        Text(senderno ?? "not register"),
                      ],
                    ),
                  ),
                  Visibility(
                    child: textf == true
                        ? Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          height: 80,
                          width: 300,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            controller: newNumber,
                            style: TextStyle(
                                fontSize: 25
                            ),
                            maxLength: 10,
                            onChanged: (val) {
                              if (val.length == 10) {
                                setState(() {
                                  button2 = true;
                                });
                              } else {
                                setState(() {
                                  button2 = false;
                                });
                              }
                            },
                            decoration: InputDecoration(

                                hintText:
                                'Please enter sender number for register'),
                          ),
                        ),
                        Visibility(
                          visible: button2,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(bottom: 12.0),
                            child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors
                                        .black, // Set the color of the border
                                    width:
                                    2.0, // Set the width of the border
                                  ),
                                  borderRadius: BorderRadius.circular(
                                      10.0), // Set the border radius
                                ),
                                child: addloader == false
                                    ? Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 5.0),
                                  child: IconButton(
                                    onPressed: () {
                                      getRegister();
                                      setState(() {
                                        addloader = true;
                                      });
                                    },
                                    icon:
                                    Icon(Icons.add, size: 25),
                                  ),
                                )
                                    : LoadingAnimationWidget
                                    .fourRotatingDots(
                                    color: PrimaryColor,
                                    size: 40)),
                          ),
                        )
                      ],
                    )
                        : Column(
                      children: [
                        SizedBox(
                          height: 70,
                          width: 200,
                          child: Visibility(
                            child: amounthandle == true
                                ? Padding(
                              padding:
                              const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 200,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.green,
                                    width: 1,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                      6), // Half of the height or width
                                ),
                                child: Center(
                                  child: Text(
                                    amounts ?? "",
                                    style: TextStyle(
                                        color: Colors.green,
                                        fontSize: 35),
                                  ),
                                ),
                              ),
                            )
                                : SizedBox(
                              child: TextFormField(
                                keyboardType:
                                TextInputType.number,
                                textAlign: TextAlign.center,
                                controller: amntController,
                                style: TextStyle(fontSize: 20),

                                onChanged: (val) {
                                  if (val == null ||
                                      val.isEmpty ||
                                      int.parse(val) < 1) {
                                    setState(() {
                                      button = false;
                                      pin.clear();
                                    });
                                  } else {
                                    setState(() {
                                      button = true;
                                    });
                                  }
                                },
                                decoration: InputDecoration(
                                    hintText: hint,
                                    prefixIcon: Icon(
                                      Icons
                                          .currency_rupee_outlined,
                                      color: Colors.grey,
                                    )),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ////otp(),       otp box
                  Visibility(
                    visible: button,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 70,
                          width: 200,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            controller: pin,
                            obscureText: obscure,
                            style: TextStyle(fontSize: 20),
                            maxLength: 6,
                            obscuringCharacter: "*",
                            decoration: InputDecoration(
                              hintText: pinHint,
                              prefixIcon:
                              Icon(Icons.password, color: Colors.grey),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscure = !obscure;
                                  });
                                },
                                icon: obscure
                                    ? Icon(Icons.visibility_off,
                                    color: Colors.grey, size: 30)
                                    : Icon(Icons.visibility,
                                    color: Colors.grey, size: 30),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter pin';
                              }
                              return null; // Return null for no validation error
                            },
                          ),
                        ),
                        SizedBox(height: 5,),
                        SizedBox(
                          height: 50,
                          width: 200,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.all(Radius.circular(5)),
                              color: Colors.green.shade300,
                              border: Border.all(
                                color: Colors
                                    .black, // Set the color of the border
                                width: 1.0, // Set the width of the border
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                FocusScope.of(context).unfocus();

                                if (pin.text == "") {
                                  Fluttertoast.showToast(
                                    msg: "Please enter PIN",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.TOP,
                                    timeInSecForIosWeb: 1,
                                    backgroundColor: Colors.red,
                                    textColor: Colors.white,
                                    fontSize: 16.0,
                                  );
                                } else {
                                  sendmoneydetails(
                                    Upiname,
                                    senderno,
                                    "QR Code Transfer",
                                    "123456",
                                    amntController.text,
                                    pin.text,
                                    upiid,
                                    "UPI",
                                    androidid,
                                    "null",
                                    ipadd,
                                    lat,
                                    long,
                                    modelname,
                                    address,
                                    city,
                                    postcode,
                                    netname,
                                  );
                                }
                                // Check if pin and other necessary values are not null before proceeding
                              },
                              child: Text("Transfer",
                                  style: TextStyle(
                                      color: TextColor, fontSize: 20)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(data1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void getdata() async {
    final prefs = await SharedPreferences.getInstance();
    var dd = IpHelper().getCurrentLocation();
    var hu = IpHelper().getconnectivity();
    var hdddu = IpHelper().getLocalIpAddress();

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

    modelname = androidDeviceInfo.model;
    androidid = androidDeviceInfo.androidId;

    //  sendnum = prefs.getString("sendnum");
    netname = prefs.getString('conntype')!;
    ipadd = prefs.getString('ipaddress')!;
  }

  getCurrentLocation() {
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.medium)
        .then((Position position) {
      setState(() {
        _currentPosition = position;
        print(_currentPosition);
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
        address = place.street!;
        city = place.locality!;
        postcode = place.postalCode!;
      });
    } catch (e) {
      print(e);
    }
  }

  void sendmoneydetails(String name,
      String num,
      String ifsc,
      String benefiid,
      String amunt,
      String dmtpin,
      String accno,
      String mode,
      String devicid,
      String bnkname,
      String ipaddr,
      String lat,
      String long,
      String model,
      String address,
      String city,
      String postcode,
      String intype) async {
    final storage = new FlutterSecureStorage();
    var userid = await storage.read(key: "userId");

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

    final encrypted1 = encrypter.encrypt(userid!, iv: iv);
    final encrypted2 = encrypter.encrypt(num, iv: iv);
    final encrypted3 = encrypter.encrypt(ifsc, iv: iv);
    final encrypted4 = encrypter.encrypt(benefiid, iv: iv);
    final encrypted5 = encrypter.encrypt(dmtpin, iv: iv);
    final encrypted6 = encrypter.encrypt(accno, iv: iv);
    final encrypted7 = encrypter.encrypt(mode, iv: iv);
    final encrypted8 = encrypter.encrypt(devicid, iv: iv);
    final encrypted9 = encrypter.encrypt(bnkname, iv: iv);
    final encrypted10 = encrypter.encrypt(ipaddr, iv: iv);
    final encrypted11 = encrypter.encrypt(lat, iv: iv);
    final encrypted12 = encrypter.encrypt(long, iv: iv);
    final encrypted13 = encrypter.encrypt(model, iv: iv);
    final encrypted14 = encrypter.encrypt(address, iv: iv);
    final encrypted15 = encrypter.encrypt(city, iv: iv);
    final encrypted16 = encrypter.encrypt(postcode, iv: iv);
    final encrypted17 = encrypter.encrypt(intype, iv: iv);
    final encrypted18 = encrypter.encrypt(name, iv: iv);

    String useridd = encrypted1.base64;
    String numberr = encrypted2.base64;
    String ifscc = encrypted3.base64;
    String benefiiddd = encrypted4.base64;
    String dmtpinnn = encrypted5.base64;
    String accnooo = encrypted6.base64;
    String modeee = encrypted7.base64;
    String deviceiddd = encrypted8.base64;
    String bnknameee = encrypted9.base64;
    String ipadddrrr = encrypted10.base64;
    String lattt = encrypted11.base64;
    String longgg = encrypted12.base64;
    String modellll = encrypted13.base64;
    String adresss = encrypted14.base64;
    String cityyyy = encrypted15.base64;
    String postall = encrypted16.base64;
    String intttyp = encrypted17.base64;
    String namee = encrypted18.base64;

    sendmoneyapi(
        namee,
        useridd,
        numberr,
        ifscc,
        benefiiddd,
        amunt,
        dmtpinnn,
        accnooo,
        modeee,
        deviceiddd,
        bnknameee,
        ipadddrrr,
        lattt,
        longgg,
        modellll,
        adresss,
        cityyyy,
        postall,
        intttyp,
        keyencoded,
        viencoded);
  }

  TextEditingController amntController = TextEditingController();
  TextEditingController newNumber = TextEditingController();
  TextEditingController pin = TextEditingController();
  bool textf = false;

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: upiid));
    print("copy upiid successfully ");
  }

}



class ResponseScreen extends StatefulWidget {
  final String transId; // Replace with actual data
  final String status; // Replace with actual data
  final String message; // Replace with actual data
  final String amount; // Replace with actual data
  final String upiid; // Replace with actual data
  final String upiname; // Replace with actual data
  final String dateTime; // Replace with actual data

  const ResponseScreen({
    Key? key,
    required this.transId,
    required this.status,
    required this.message,
    required this.amount,
    required this.upiid,
    required this.upiname,
    required this.dateTime,
  }) : super(key: key);

  @override
  State<ResponseScreen> createState() => _ResponseScreenState();
}


class _ResponseScreenState extends State<ResponseScreen> {

  @override
  void initState() {
    super.initState();
    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    // final formattedDateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(widget.dateTime);
    return Scaffold(
      backgroundColor: Colors.white, // Adjust background color
      appBar: AppBar(
        title: Text('Transaction Details'),
        backgroundColor: Colors.green, // Adjust app bar color
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Icon(Icons.verified,size: 100,color: Colors.green,)),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green, // Adjust container color
                borderRadius: BorderRadius.circular(10),
              ),
              child:

              Column(
                //  mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Column(
                    children: [
                      Row(  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Transaction ID:', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                          IconButton(onPressed: (){
                            _copyToClipboard(widget.transId);
                          }, icon: Icon(Icons.copy,color: Colors.white,))
                        ],
                      ),
                      Row(
                        children: [
                          Text('${widget.transId}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                        ],
                      ),
                    ],
                  ),
                  Divider(color: Colors.white,),
                  Row(                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text('Status:', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('${widget.status}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                    ],
                  ),
                  Divider(color: Colors.white,),

                  Row(                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      //Text('Message:', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('${widget.message}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                    ],
                  ),                  Divider(color: Colors.white,),

                  Row(                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text('Amount: ', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text(' ${widget.amount}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                    ],
                  ),                  Divider(color: Colors.white,),

                  Row(                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text('UPI ID: ', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('${widget.upiid}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      IconButton(onPressed: (){
                        _copyToClipboard(widget.upiid);
                      }, icon: Icon(Icons.copy,color: Colors.white,))

                    ],
                  ),                  Divider(color: Colors.white,),

                  Row(                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text('UPI Name:', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('${widget.upiname}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                    ],
                  ),                  Divider(color: Colors.white,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Date and Time:', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('${widget.dateTime}', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),

                    ],
                  ),

                ],
              ),
            ),
            SizedBox(height: 16),

            ElevatedButton(
              style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(SecondaryColor)
              ),
              onPressed: () {
                // Navigate back or perform any other action
                Navigator.pop(context);
              },
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
  void _shareTransactionDetails() {
    String shareText = '''
    Transaction ID: ${widget.transId}
    Status: ${widget.status}
    Message: ${widget.message}
    Amount: ${widget.amount}
    UPI ID: ${widget.upiid}
    UPI Name: ${widget.upiname}
    Date and Time: ${widget.dateTime}
  ''';

    Share.share(shareText, subject: 'Transaction Details');
  }
  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text:text));
    Fluttertoast.showToast(
      msg: "copy to clipboard",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}


/*class response extends StatefulWidget {
  final String transId = ""; // Replace with actual data
  final String status = ""; // Replace with actual data
  final String message = ""; // Replace with actual data
  final String amount = ""; // Replace with actual data
  final String upiid = ""; // Replace with actual data
  final String upiname = ""; // Replace with actual data
  final String dateTime; // Replace with actual data

  response({Key? key, required this.dateTime}) : super(key: key);

  @override
  State<response> createState() => _responseState();
}

class _responseState extends State<response> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          body: Center(
            child: Text(widget.status),
          ),
        ),
      ),
    );
  }
}*/


