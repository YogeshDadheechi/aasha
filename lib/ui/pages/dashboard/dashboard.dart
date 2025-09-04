//@dart = 2.9
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:usb_serial/usb_serial.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:device_info/device_info.dart';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:local_auth/local_auth.dart';
import 'package:myapp/CommanWidget/app_name.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/drawer.dart';
import 'package:myapp/CommanWidget/passcodePage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/qrtest.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dataConnectionLost.dart';
import 'package:myapp/ui/pages/dashboard/pancardcheckver.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:myapp/ui/pages/login/OtpTest.dart';
import 'package:myapp/ui/pages/login/OtptestEmail.dart';
import 'package:myapp/ui/pages/login/OtptestMobile.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'package:myapp/ui/pages/login/videoKyc.dart';
import 'package:progress_indicators/progress_indicators.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usb_serial/transaction.dart';
import 'package:usb_serial/usb_serial.dart';
import 'dart:convert' as convert;


import '../../../CommanWidget/qr.dart';
import '../../../CommanWidget/update/AutoUpdate.dart';
import '../../../ThemeColor/Color.dart';
import 'Aadharorpanverfication.dart';
import 'bottomNavigationPage/Account.dart';
import 'bottomNavigationPage/History.dart';
import 'bottomNavigationPage/HomePage.dart';
import 'bottomNavigationPage/OtherServices.dart';
import 'bottomNavigationPage/e_commerce.dart';
import 'drawerPages/Notification.dart';

class Dashboard extends StatefulWidget {
  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with WidgetsBindingObserver {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<LiquidPullToRefreshState> _refreshIndicatorKey =
  GlobalKey<LiquidPullToRefreshState>();


  static int refreshNum = 10; // number that changes when refreshed
  Stream<int> counterStream =
  Stream<int>.periodic(const Duration(seconds: 3), (x) => refreshNum);

  ScrollController _scrollController;
  bool lodervisi = true;
  bool deviconn = false;
  String devicename;
  List<Widget> _ports = [];
  UsbDevice _device;
  List<Widget> _serialData = [];
  UsbPort _port;
  String _status = "Idle";

  var captureResponse,cardnumberORUID;
  StreamSubscription<String> _subscription;
  Transaction<String> _transaction;
  UsbDevice _device0;
  String toDate,currentdate;
  String trnstatus = "";
  String trnsamount = "";
  String trnbnkrrn = "";
  String trnsdatee = "";
  String fTypee2;



  var uniquid;

  bool aeps2Visible = false;
  String Message = "";
  var msz;
  String firmname = "";
  String adminfirmname = "";
  String balance = "";
  String photo = "";
  String header = "";
  List users = [];
  var News = "";
  String posBalance  = "";
  String userId="";
  String netname, ipadd, modelname, androidid, lat, long, city, address, postcode;
  Future<void> userIdenty() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "userId");

    setState(() {

      autoFillWallet(a);
    });
  }

  Future<void> checkadharpanver() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var userid = await storage.read(key: "userId");

    var url = new Uri.http("api.ganeshpay.in", "/api/Account/AAdharPan_Status",{
      "userid":userid
    });
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);
    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var aadhrstatus = dataa["aadhar_status"].toString();
      var panstatus = dataa["pan_status"].toString();
      var aadhar = dataa["aadhar"].toString();
      var pancrd = dataa["pan"].toString();
      var verifyType = dataa["verify_type"].toString();

      var isVerify = false;

      if(verifyType == "all") {
        isVerify = aadhrstatus == "true" && panstatus == "true";
      }
      else if(verifyType == "aadhar") {
        isVerify = aadhrstatus == "true";
      }
      else if(verifyType == "pan") {
        isVerify = panstatus == "true";
      }

      if(!isVerify) {
        if(aadhrstatus != "true"){
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => aadhrpanverify(aadharcard: aadhar,pancard: pancrd,verifytype: verifyType,)));
        }
        else if(panstatus != "true") {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => pancardverf(aadharcard: aadhar,pancard: pancrd,verifytype: verifyType,)));
        }
      }
      else {

      }







    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

  }

  Future<void> autoFillWallet(String retailerId) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");
    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/Rem_CallAutofundtransfer",{
      "userid":retailerId,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);

    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

  }

  DateTime parsedDate;
  DateTime selectedDate;


  Future<void> userdetails() async {

    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/inform/Get_User_Information");

    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var data = dataa["data"];
      var keyy = data["kkkk"];
      var vii = data["vvvv"];
      var firmnamee = data["frmanems"];
      var remainbal = data["remainbal"];
      var photoo = data["photoss"];
      var adminfirmnam = data["adminfarmname"];
      var passcode = data["passcodests"]["Status"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);


      final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));
      final decrypted1 = encrypter.decrypt(encrypt.Encrypted.fromBase64(firmnamee), iv: iv);
      final decrypted2 = encrypter.decrypt(encrypt.Encrypted.fromBase64(remainbal), iv: iv);

      if(adminfirmnam == null){

        setState(() {
          adminfirmname = "No Firm Name";
        });

      }else{

        final decrypted4 = encrypter.decrypt(encrypt.Encrypted.fromBase64(adminfirmnam), iv: iv);
        adminfirmname = decrypted4.toString();
      }

      if(photoo == null){
        photoo = "";
      }else{
        final decrypted3 = encrypter.decrypt(encrypt.Encrypted.fromBase64(photoo), iv: iv);
        photo = decrypted3.toString();
      }

      firmname = decrypted1.toString();
      balance = decrypted2.toString();

      prefs.setString("firmname", firmname);

      allBalanceShow();

    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

    setState(() {
      firmname;
      adminfirmname;
    });
    setState(() {
      if(balance == null || posBalance == null){
        blTest = true;
      }
      else{
        blTest = false;
      }
    });
  }

  Future<void> allBalanceShow() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/Show_ALL_balanceremRem");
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
      var dataa = json.decode(response.body);
      var dataa1 = dataa["data"];
      posBalance =  dataa1[0]["posremain"].toString();

      print(posBalance.length);


      setState(() {
        posBalance;
      });

    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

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
    bool backButton = backbuttonpressedTime == null ||
        currentTime.difference(backbuttonpressedTime) > Duration(seconds: 3);

    if (backButton) {
      backbuttonpressedTime = currentTime;
      // ignore: unnecessary_statements
      SnackBar;ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      return Future.value(false);
    }
    SystemNavigator.pop();
  }

  int selectedPage = 0;
  void getFCM() async{
    String fcmToken = await FirebaseMessaging.instance.getToken();

  }

  final _pageOptions = [Home(),  Account()/*,qrPage()*/,OtherServices(),History()];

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
    try{

      var uri =
      new Uri.http("api.ganeshpay.in", "/Common/api/data/authenticate", {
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
      ).timeout(Duration(seconds: 15), onTimeout: (){
      });

      if (response.statusCode == 200) {

        var data = json.decode(response.body);
        String status = data["status"].toString();

        if (status == "SUCCESS") {

          var message = data["message"]["Status"];
          var loginsts = data["message"]["APPLOGINSTATUS"];
          var passType = data["message"]["BOXTYPE"];
          var verifymailmob = data["message"]["VEREmailPhone"].toString();

          if(loginsts == "Y"){

            if(message == "BOXOPEN"){

              if(verifymailmob == "true"){

                verifyusers();

              }else{

                var kycvideostatus = data["message"]["VIDEOKYC"];

                if(kycvideostatus =="VideoKYCNOTDONE"){

                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VideoKyc()));

                }else if(kycvideostatus == "VideoKYCPENDING"){

                  showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        return WillPopScope(
                          onWillPop: () async => false,
                          child: CustomDialog(
                            buttonText:"Log out",
                            color: Colors.yellow[700],
                            description: "Your Video Kyc is Pending. Contact to Admin.",
                            title: "Pending",
                            icon: Icons.watch_later_outlined,
                            onpress: () {
                              final storage = new FlutterSecureStorage();
                              storage.deleteAll();
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => LoginPage()));
                            },
                          ),
                        );
                      });


                }else{

                }

              }

            }
            if (message == "BOXNOTOPEN") {

              if(verifymailmob == "true"){

                verifyusers();

              }else{

                var kycvideostatus = data["message"]["VIDEOKYC"];

                if(kycvideostatus =="VideoKYCNOTDONE"){

                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VideoKyc()));

                }else if(kycvideostatus == "VideoKYCPENDING"){

                  showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        return WillPopScope(
                          onWillPop: () async => false,
                          child: CustomDialog(
                            buttonText:"Log out",
                            color: Colors.yellow[700],
                            description: "Your Video Kyc is Pending. Contact to Admin.",
                            title: "Pending",
                            icon: Icons.watch_later_outlined,
                            onpress: () {
                              final storage = new FlutterSecureStorage();
                              storage.deleteAll();
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => LoginPage()));
                            },
                          ),
                        );
                      });


                }else{

                }

              }



            }
          }

        }
      } else if (response.statusCode==000){
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      }else{
        throw Exception('Failed to load themes');
      }


    }catch(e){

      /* final storage = new FlutterSecureStorage();
      storage.deleteAll();*/
    }

  }

  Future<void> verifyusers() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/data/VeryFY_Profiles_users");
    final http.Response response = await http.get(
      url,
      headers:{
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

      if(status == "NOTOTP"){

        authtask();

      }else if(status == "MOBILE"){
        setState(() {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => OTPTESTMOBILE()));
        });

      }else if(status == "EMAIL"){
        setState(() {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => OTPTESTEMAIL()));
        });

      }else{
        setState(() {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => OTPTEST()));
        });
      }




    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  Future<void> checklogin() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var fingerauthenticate = await storage.read(key: "authenticate");

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;
    String androidid = androidDeviceInfo.androidId;

    var url = new Uri.http("api.ganeshpay.in", "/api/Account/CheckLogin",{
      "imeino":androidid
    });
    final http.Response response = await http.post(
      url,
      headers:{
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var loginsts = dataa["loginstatus"];
      var changepassword = dataa["changepassword"];

      if(loginsts == true || changepassword == true){

        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );

      }else{

        if(fingerauthenticate == "true"){
          _authenticateWithBiometrics();
        }else{
          print("pause");
        }

      }


    } else {
      throw Exception('Failed');
    }
  }

  static const platform = const MethodChannel('com.aasha/credoPay');

  Future<dynamic> getloctation() async {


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

      return authtask();


    } on PlatformException catch (e) {

      print(e);
    }

  }

  bool _canCheckBiometrics;
  List<BiometricType> _availableBiometrics;
  String _authorized = 'Not Authorized';
  bool _isAuthenticating = false;

  String wp = "https://wa.me/+919644753858/?text=";

  Future<void> lunchWPChat() async {
    if (await canLaunch(wp)) {
      await launch(wp);
    } else {
      throw 'Could not launch $wp';
    }
  }


  Future<void> _authenticateWithBiometrics() async {
    bool authenticated = false;
    try {
      setState(() {
        _isAuthenticating = true;
        _authorized = 'Authenticating';
      });
      authenticated = await auth.authenticate(localizedReason: 'Scan your fingerprint (or face or whatever) to authenticate',
          options: const AuthenticationOptions(biometricOnly: true,stickyAuth: true,useErrorDialogs: true) );
      setState(() {
        _isAuthenticating = false;
        _authorized = 'Authenticating';
      }
      );
    } on PlatformException catch (e) {
      print(e);
      setState(() {
        _isAuthenticating = false;
        _authorized = "Error - ${e.message}";
      });
      return;
    }
    if (!mounted) return;

    final String message = authenticated ? 'Authorized' : 'Not Authorized';

    if(message == "Authorized"){


    }else{
      SystemNavigator.pop();
    }

    setState(() {
      _authorized = message;
    });
  }
  Position _currentPosition;
  String _qrInfo = 'Scan a QR/Bar code';
  bool camState = false;

  qrCallback(String code) {
    setState(() {
      camState = false;
      _qrInfo = code;
    });
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    checkadharpanver();
    getCurrentLocation();
    getloctation();
    checklogin();
    userIdenty();
    getFCM();
    userdetails();
    _scrollController = ScrollController();

    _timer = Timer.periodic(Duration(milliseconds: 500), (timer) {
      setState(() {
        isBorderVisible = !isBorderVisible;
      });
    });
    timer = Timer.periodic(Duration(seconds: 20), (Timer t) => userIdenty());
    // timer1 = Timer.periodic(Duration(seconds: 10), (Timer t) => SessionOut());
    timer2 = Timer.periodic(Duration(seconds: 20), (Timer t) => userdetails());
    WidgetsBinding.instance.addObserver(this);
    setState(() {
      camState = true;
    });
    /*UsbSerial.usbEventStream.listen((UsbEvent event) {
      _getPorts();
    });

    _getPorts();*/
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async{
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);

    final storage = new FlutterSecureStorage();
    var fingerauthenticate = await storage.read(key: "authenticate");

    switch(state){
      case AppLifecycleState.paused:
        print("pause");
        break;
      case AppLifecycleState.resumed:
        checklogin();
        break;
    }

  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timer.cancel();
    super.dispose();
    _timer.cancel();
  }

  AppLifecycleState _notification;
  final LocalAuthentication auth = LocalAuthentication();

  bool blTest = false;
  bool blTest1 = false;
  Timer timer,timer1,timer2,_timer ;
  bool isBorderVisible = true;
  @override
  Widget build(BuildContext context) {

    setState(() {
      if(balance.length <1){
        blTest=true;
      }
      else{
        blTest=false;
      }
      if(posBalance.length  < 1){
        blTest1 = true;
      }
      else{
        blTest1 = false;
      }
    });

    return WillPopScope(
        child: Container(
          color: PrimaryColor,
          child: Container(
            color: TextColor.withOpacity(0.5),
            child: SafeArea(
              child: Scaffold(
                backgroundColor: TextColor,
                key: _scaffoldKey,
                drawer: new MyDrawer(firmname: this.firmname),
                appBar: AppBar(
                  backgroundColor:PrimaryColor,
                  toolbarHeight: 50,
                  shadowColor: Colors.transparent,
                  leading: IconButton(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.only(left: 2,top: 0,bottom: 0,right: 0),
                    icon: Icon(Icons.menu_open_rounded,color: TextColor,size: 30,),
                    onPressed: () => _scaffoldKey.currentState.openDrawer(),
                  ),
                  title: Transform.translate(
                      offset: Offset(-30.0, 0.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(firmname, style: TextStyle(fontSize: 8,color: TextColor),),
                          SizedBox(height: 3,),
                          Text("Ganesh Pay"
                            , style: TextStyle(fontSize: 12,color: TextColor),
                          ),
                        ],
                      )
                  ),
                  actions: <Widget>[
                    Container(
                      child: IconButton(
                        onPressed: (){
                          return Future<void>.delayed(const Duration(seconds: 3));
                        },
                        icon: Icon(Icons.refresh,color: Colors.yellow,size: 35,),
                      ),
                    ),/*
                    InkWell(
                      child: Icon(Icons.whatsapp_sharp,size: 35,),
                      onTap: (){
                        lunchWPChat();
                      },
                    ),*/
                    SizedBox(width: 15,),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => qrPage()));
                          },
                          child: AnimatedContainer(
                            height:50,
                            width:50,
                            duration: Duration(milliseconds: 500),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              border: Border.all(
                                color: isBorderVisible ? Colors.red:Color(0xFFFFD700),
                                width: 3.0,
                              ),
                              shape: BoxShape.rectangle,
                            ),
                            child: Icon(
                              Icons.qr_code_scanner,
                              size: 30,
                              color:Colors.white,
                            ),
                          )
                      ),
                    ),

                    /*       TextButton(onPressed: (){

                      Navigator.push(context, MaterialPageRoute(builder: (context)=>qrtest()));

                    }, child:Text("QR") ),*/

                    Transform.translate(
                      offset: Offset(5.0, 0.0),
                      child: GestureDetector(
                        onTap: (){
                          userdetails();
                          allBalanceShow();
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 2,right: 3),
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                getTranslated(context, 'Main Wallet'),
                                style: TextStyle(
                                    color: TextColor,
                                    fontSize: 8
                                ),),
                              SizedBox(height:blTest ? 8: 2,),
                              blTest ? DoteLoaderWhiteColor():Text(balance,style: TextStyle(color: TextColor,fontSize: 12),),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                        visible: posBalance == "0.0" ? false : true,
                        child: Container(
                          width: 1,
                          color: TextColor,
                          margin: EdgeInsets.only(top: 8,bottom: 8,left: 4,right: 0),)),
                    Visibility(
                      visible: posBalance == "0.0" ? false : true,
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(5),
                        margin: EdgeInsets.only(top: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(getTranslated(context, 'Pos Wallet'),
                              style: TextStyle(
                                  color: TextColor,
                                  fontSize: 8
                              ),),
                            SizedBox(height:blTest1 ? 6: 2,),
                            blTest1 ? DoteLoaderWhiteColor():Text(posBalance,
                              style: TextStyle(
                                  color: TextColor,fontSize: 12
                              ),
                              textAlign: TextAlign.center,),
                          ],
                        ),
                      ),

                    ),
                    /*  InkWell(
                      child: Text("mm"),
                      onTap: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>update()));
                      },
                    )*/
                  ],
                ),
                body:
                RefreshIndicator(
                    key: _refreshIndicatorKey,
                    color: PrimaryColor,
                    backgroundColor: TextColor,
                    strokeWidth: 4.0,
                    onRefresh: () async {
                      return Future<void>.delayed(const Duration(seconds: 3));
                    },
                    child: Container(child: Container(child: _pageOptions[selectedPage]),)
                ),
                bottomNavigationBar: BottomNavyBar(
                  backgroundColor: SecondaryColor,
                  selectedIndex: selectedPage,
                  showElevation: false,
                  itemCornerRadius: 24,
                  curve: Curves.fastOutSlowIn,
                  onItemSelected: (index) => setState(() =>   selectedPage = index),
                  items: <BottomNavyBarItem>[
                    BottomNavyBarItem(
                      icon: Icon(Icons.home),
                      title: Text(getTranslated(context,  'Home',)),
                      inactiveColor: TextColor,
                      activeColor: TextColor,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: Icon(Icons.person),
                      title:Text(getTranslated(context, 'Account'),),
                      inactiveColor: TextColor,
                      activeColor: TextColor,
                      textAlign: TextAlign.center,
                    ),
                    /* BottomNavyBarItem(
                      icon: Icon(Icons.qr_code),
                      title: Text("QR Code Scan"),
                      inactiveColor: TextColor,
                      activeColor: TextColor,
                      textAlign: TextAlign.center,
                    ),*/
                    BottomNavyBarItem(
                      icon: Icon(Icons.notification_important_rounded),
                      title:Text( 'Notifications'),
                      inactiveColor: TextColor,
                      activeColor: TextColor,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: Icon(Icons.history),
                      title:Text(getTranslated(context, 'History'),),
                      inactiveColor: TextColor,
                      activeColor: TextColor,
                      textAlign: TextAlign.center,

                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        onWillPop: _onbackpress);
  }
  Future<bool> _connectTo(device) async {
    _serialData.clear();

    setState(() {
      lodervisi = true;
      deviconn = false;
    });

    if (_subscription != null) {
      _subscription.cancel();
      _subscription = null;
    }

    if (_transaction != null) {
      _transaction.dispose();
      _transaction = null;
    }

    if (_port != null) {
      _port.close();
      _port = null;
    }

    if (device == null) {
      _device = null;
      setState(() {
        _status = "Disconnected";
      });
      return true;
    }

    _port = await device.create();
    if (await (_port.open()) != true) {
      setState(() {
        _status = "Failed to open port";
      });
      return false;
    }
    _device = device;

    await _port.setDTR(true);
    await _port.setRTS(true);
    await _port.setPortParameters(115200, UsbPort.DATABITS_8, UsbPort.STOPBITS_1, UsbPort.PARITY_NONE);

    _transaction = Transaction.stringTerminated(_port.inputStream as Stream<Uint8List>, Uint8List.fromList([13, 10]));

    _subscription = _transaction.stream.listen((String line) {
      setState(() {
        _serialData.add(Text(line));
        if (_serialData.length > 20) {
          _serialData.removeAt(0);
        }
      });
    });

    setState(() {
      lodervisi = false;
      deviconn = false;
      _status = "Connected";
    });
    return true;
  }
  void _getPorts() async {
    _ports = [];
    List<UsbDevice> devices = await UsbSerial.listDevices();
    if (!devices.contains(_device)) {
      _connectTo(null);
    }

    scnatime();
  }


  void scnatime(){


    Future.delayed(const Duration(milliseconds: 1),(){

      setState(() {
        responseFromNativeCode();
      });
    });
  }

  //static const platform = const MethodChannel('com.aasha/credoPay');
  String _responseFromNativeCode = 'Waiting for Response...';

  Future<void> responseFromNativeCode() async  {
    String response = "";
    try {
      final result = await platform.invokeMethod('deviceconnect');
      debugPrint('checkreee:$result');
      response = result.toString();
    }  catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
    setState(() {

      if(response == "com.mantra.rdservice"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "MANTRA";

      }else if(response == "com.acpl.registersdk"){

        /*  _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "STARTEK";*/
        print(response);
      }else if(response == "com.scl.rdservice"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "MORPHO";

      }else{

        _responseFromNativeCode = "Device is Not Connected";
        lodervisi = true;
        deviconn = true;
      }

    });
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
        address = place.street;
        city = place.locality;
        postcode = place.postalCode;
      });


    } catch (e) {
      print(e);
    }
  }

}

class AppBarWidget extends StatefulWidget {

  final body;
  final Widget title;
  const AppBarWidget({
    key, this.body, this.title,
  }) : super(key: key);

  @override
  _AppBarWidgetState createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  String balance = "";
  Timer timer;

  Future<void> userdetails() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/inform/Get_User_Information");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var data = dataa["data"];
      var keyy = data["kkkk"];
      var vii = data["vvvv"];
      var remainbal = data["remainbal"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted2 = encrypter.decrypt(encrypt.Encrypted.fromBase64(remainbal), iv: iv);


      balance = decrypted2.toString();
    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

    setState(() {
      balance;
    });

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userdetails();
    timer = Timer.periodic(Duration(seconds: 20), (Timer t) => userdetails());
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  bool blTest = false;
  @override
  Widget build(BuildContext context) {

    setState(() {
      if(balance.length <1){
        blTest = true;
      }
      else{
        blTest=false;
      }
    });

    return Material(
      color: PrimaryColor,
      child: Container(
        color: TextColor.withOpacity(0.5),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: TextColor,
            appBar: AppBar(
              title: widget.title,
              backgroundColor: PrimaryColor,
              toolbarHeight: 39,
              elevation: 0,
              leading: BackButtonsApBar(),
              leadingWidth: 60,
              actions:[
                Transform.translate(
                  offset: Offset(5.0, 0.0),
                  child: Container(
                    margin: EdgeInsets.only(top: 2),
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(getTranslated(context, 'Main Wallet'),
                          style: TextStyle(
                              color: TextColor,
                              fontSize: 8,
                              fontWeight: FontWeight.bold
                          ),),
                        SizedBox( height: blTest ? 8 : 2,),
                        blTest ? DoteLoaderWhiteColor():Text(balance,style: TextStyle(color: TextColor,fontSize: 12,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  margin: EdgeInsets.only(top: 8,bottom: 8,left: 4,right: 5),),
              ],
            ),
            body: widget.body,
          ),
        ),
      ),
    );
  }
}

class AppBarWidget1 extends StatefulWidget {

  final body;
  final Widget title;
  const AppBarWidget1({
    key, this.body, this.title,
  }) : super(key: key);

  @override
  _AppBarWidget1State createState() => _AppBarWidget1State();
}

class _AppBarWidget1State extends State<AppBarWidget1> {
  String balance = "";
  Timer timer;

  Future<void> userdetails() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/inform/Get_User_Information");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var data = dataa["data"];
      var keyy = data["kkkk"];
      var vii = data["vvvv"];
      var remainbal = data["remainbal"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted2 = encrypter.decrypt(encrypt.Encrypted.fromBase64(remainbal), iv: iv);


      balance = decrypted2.toString();
    } else if (response.statusCode==000){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

    setState(() {
      balance;
    });

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userdetails();
    timer = Timer.periodic(Duration(seconds: 20), (Timer t) => userdetails());
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  bool blTest = false;

  @override
  Widget build(BuildContext context) {
    setState(() {
      if(balance.length <1){
        blTest = true;
      }
      else{
        blTest=false;
      }
    });

    return Material(
      color: PrimaryColor,
      child: Container(
        color: TextColor.withOpacity(0.5),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: TextColor,
            appBar: AppBar(
              title: widget.title,
              backgroundColor: PrimaryColor,
              toolbarHeight: 39,
              elevation: 0,
              leading: BackButtonsApBar1(),
              leadingWidth: 60,
              actions:[
                Transform.translate(
                  offset: Offset(5.0, 0.0),
                  child: Container(
                    margin: EdgeInsets.only(top: 2),
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(getTranslated(context, 'Main Wallet'),
                          style: TextStyle(
                              color: TextColor,
                              fontSize: 8,
                              fontWeight: FontWeight.bold
                          ),),
                        SizedBox( height: blTest ? 8 : 2,),
                        blTest ? DoteLoaderWhiteColor():Text(balance,style: TextStyle(color: TextColor,fontSize: 12,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  margin: EdgeInsets.only(top: 8,bottom: 8,left: 4,right: 5),
                ),
              ],
            ),
            body: widget.body,
          ),
        ),
      ),
    );
  }

}

class AppBarWidget3 extends StatefulWidget {

  final body;
  final Widget title;
  const AppBarWidget3({
    key, this.body, this.title,
  }) : super(key: key);

  @override
  _AppBarWidgetState3 createState() => _AppBarWidgetState3();
}

class _AppBarWidgetState3 extends State<AppBarWidget3> {
  String posBalance = "";
  Timer timer;

  Future<void> allBalanceShow() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/Show_ALL_balanceremRem");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        /*  final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);*/

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var dataa1 = dataa["data"];

      debugPrint("posbaak:$dataa");
      posBalance =  dataa1[0]["posremain"].toString();


      setState(() {
        posBalance;
      });

    } else {
      throw Exception('Failed to load themes');
    }


  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    allBalanceShow();
    timer = Timer.periodic(Duration(seconds: 5), (Timer t) => allBalanceShow());
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }


  bool blTest = false;


  @override
  Widget build(BuildContext context) {

    return Material(
      color: PrimaryColor,
      child: Container(
        color: TextColor.withOpacity(0.5),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: TextColor,
            appBar: AppBar(
              title: widget.title,
              backgroundColor: PrimaryColor,
              toolbarHeight: 39,
              elevation: 0,
              leading: BackButtonsApBar(),
              leadingWidth: 60,
              actions:[
                Transform.translate(
                  offset: Offset(5.0, 0.0),
                  child: Container(
                    margin: EdgeInsets.only(top: 2),
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(getTranslated(context, 'Pos Wallet'),
                          style: TextStyle(
                              color: TextColor,
                              fontSize: 8,
                              fontWeight: FontWeight.bold
                          ),),
                        SizedBox( height: blTest ? 8 : 2,),
                        blTest ? DoteLoaderWhiteColor():Text(posBalance,style: TextStyle(color: TextColor,fontSize: 12,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  margin: EdgeInsets.only(top: 8,bottom: 8,left: 4,right: 5),),
              ],
            ),
            body: widget.body,
          ),
        ),
      ),
    );
  }
}

class SimpleAppBarWidget extends StatefulWidget {
  final Widget title,body;
  const SimpleAppBarWidget({key, this.title, this.body}) : super(key: key);

  @override
  _SimpleAppBarWidgetState createState() => _SimpleAppBarWidgetState();
}

class _SimpleAppBarWidgetState extends State<SimpleAppBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: PrimaryColor,
      child: Container(
        color: TextColor.withOpacity(0.5),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: TextColor,
            appBar: AppBar(
              title: widget.title,
              backgroundColor: PrimaryColor,
              toolbarHeight: 39,
              elevation: 0,
              leading: BackButtonsApBar(),
              leadingWidth: 60,
            ),
            body: widget.body,
          ),
        ),
      ),
    );
  }
}

class DoteLoader extends StatefulWidget {
  @override
  _DoteLoaderState createState() => _DoteLoaderState();
}

class _DoteLoaderState extends State<DoteLoader> {
  @override
  Widget build(BuildContext context) {
    return CollectionScaleTransition(
      children: <Widget>[
        Icon(Icons.circle, size: 8, color: SecondaryColor,),
        Icon(Icons.circle, size: 8, color: SecondaryColor),
        Icon(Icons.circle, size: 8, color: SecondaryColor),
        Icon(Icons.circle, size: 8, color: SecondaryColor),
      ],
    );
  }
}

class DoteLoaderWhiteColor extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return CollectionScaleTransition(
      children: <Widget>[
        Icon(Icons.circle, size: 8, color: TextColor,),
        Icon(Icons.circle, size: 8, color: TextColor),
        Icon(Icons.circle, size: 8, color: TextColor),
        Icon(Icons.circle, size: 8, color: TextColor),
      ],
    );
  }
}




