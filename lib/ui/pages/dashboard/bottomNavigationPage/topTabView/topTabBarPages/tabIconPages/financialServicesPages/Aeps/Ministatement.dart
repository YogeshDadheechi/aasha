//@dart = 2.9
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/HistoryPage/AepsHistory.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/Aeps2/Aeps2StatusCheck.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/Aeps2/AepsMiniStatement2.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share/share.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usb_serial/transaction.dart';
import 'package:usb_serial/usb_serial.dart';
import 'package:uuid/uuid.dart';
import 'dart:ui' as ui;
import '../../../../../../../login/login.dart';
import 'Aadharpay.dart';
import 'Aepsmainpage.dart';
import '_2FA_Varification.dart';
import 'aepscheckbalance.dart';

class Ministatement extends StatefulWidget {
  final String name,number,aadhrnum;
  const Ministatement({Key key, this.name, this.number, this.aadhrnum}) : super(key: key);

  @override
  _MinistatementState createState() => _MinistatementState();
}

class _MinistatementState extends State<Ministatement> {


  UsbPort _port;
  String _status = "Idle";
  List<Widget> _ports = [];
  List<Widget> _serialData = [];
  var captureResponse,cardnumberORUID;
  StreamSubscription<String> _subscription;
  Transaction<String> _transaction;
  UsbDevice _device;
  String toDate,currentdate;
  String trnstatus = "";
  String trnsamount = "";
  String trnbnkrrn = "";
  var uniquid;
  List statment = [];

  bool aeps2Visible = false;

  /*Future<void> checkAepsOutlet() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/AEPS/checkRetailerOutlet");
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
      var status = dataa["status"];

      if(status == true){

      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.info,
          text: "You Are Not Register With This Service",
          title: "AEPS2",
          confirmBtnText: 'Register Now',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            setState(() {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AEPS2StatusCheck()));
            });

          },
        );

      }



    } else {
      throw Exception('Failed to load themes');
    }


  }*/
  Timer _timer; // Declare a Timer variable
  bool show=false;

  void aepsstatuscheck() async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var url = Uri.http("api.ganeshpay.in", "/AEPS/api/data/CheckEkyc");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    print(response);
    setState(() {
      show=false;      _timer?.cancel();

    });
    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      print(dataa);
      var status = dataa["Status"];
      var msz = dataa["Message"];
      if(status == true) {
        // Handle success case
      } else if(msz == "2FAREQUIRED") {
        setState(() {
          show=true;
        });
      } else {
        setState(() {
          show=false;
        });
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else if (response.statusCode == 401) {
      final storage = FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    } else {
      throw Exception('Failed to load themes');
    }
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


    Future.delayed(const Duration(milliseconds: 10),(){

      setState(() {
        responseFromNativeCode();
      });
    });
  }


  static const platform = const MethodChannel('com.aasha/credoPay');
  String _responseFromNativeCode = 'Waiting for Response...';

  Future<void> responseFromNativeCode() async  {
    String response = "";
    try {
      final result = await platform.invokeMethod('deviceconnect');

      debugPrint('devicccccce:$result');

      response = result.toString();
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
    setState(() {

      if(response == "com.mantra.rdservice"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "MANTRA";

      }else if(response == "com.acpl.registersdk"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "STARTEK";
      }else if(response == "com.scl.rdservice"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "MORPHO";

      }
      else if(response == "com.mantra.mfs110.rdservice"){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "mfs110";

      }else if(response == 'com.acpl.registersdk_l1'){

        _responseFromNativeCode = "Device is Connected";
        lodervisi = false;
        deviconn = false;
        devicename = "Startek l1";

      }else{
        _responseFromNativeCode = "Device is Not Connected";
        lodervisi = false;
        deviconn = true;
      }




    });
  }




  Future<void> ministatement(var captures, var cardnum) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/AEPS/MiniStatement");
    Map map = {
      "captureResponse": captures,
      "cardnumberORUID": cardnum,
      "languageCode": "en",
      "latitude": lat,
      "longitude": long,
      "mobileNumber": mobilenum.text,
      "merchantTranId":uniquid,
      "merchantTransactionId":uniquid,
      "paymentType": "B",
      "otpnum": "",
      "requestRemarks": "TN3000CA06532",
      "subMerchantId":"A2zsuvidhaa",
      "timestamp": datee,
      "name":consumername.text,
      "Address": address,
      "transactionAmount": "",
    };


    String body = json.encode(map);

    debugPrint('chedhdhddddddddminisdataa$body');

    http.Response response = await http.post(
      url,
      headers: {
        "trnTimestamp": datee,
        "deviceIMEI": imei,
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,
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
    setState(() {
      show=false;      _timer?.cancel();

    });
    if (response.statusCode == 200) {

      setState(() {
        _isloading = false;
      });
      var dataa = json.decode(response.body);
      debugPrint('chedhdhminisdataa$dataa');
      String result = dataa["RESULT"].toString();
      var addinfo = dataa["ADDINFO"];



      if(result == "0"){

        setState(() {
          statment = addinfo;
          ministatementresponse();
        });

      }else{

        setState(() {
          _isloading = false;
          aeps2Visible = true;
        });
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(addinfo + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }

      setState(() {
        _responseFromNativeCode = dataa.toString();
      });


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      setState((){_isloading = false ;});
      throw Exception('Failed to load themes');
    }
  }

  Future<void> ministatement2(var captures, var cardnum) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/AEPS/MiniStatement2");
    Map map = {
      "captureResponse": captures,
      "cardnumberORUID": cardnum,
      "languageCode": "en",
      "latitude": lat,
      "longitude": long,
      "mobileNumber": mobilenum.text,
      "merchantTranId":uniquid,
      "merchantTransactionId":uniquid,
      "paymentType": "B",
      "otpnum": "",
      "requestRemarks": "TN3000CA06532",
      "subMerchantId":"A2zsuvidhaa",
      "timestamp": datee,
      "name":consumername.text,
      "Address": address,
      "transactionAmount": "",
    };


    String body = json.encode(map);

    debugPrint('chedhdhddddddddminisdataa$body');

    http.Response response = await http.post(
      url,
      headers: {
        "trnTimestamp": datee,
        "deviceIMEI": imei,
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,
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

    setState(() {
      show=false;      _timer?.cancel();

    });
    if (response.statusCode == 200) {

      setState(() {
        _isloading = false;

      });
      var dataa = json.decode(response.body);
      debugPrint('chedhdhminisdataa$dataa');
      String result = dataa["RESULT"].toString();
      var addinfo = dataa["ADDINFO"];

      if(result == "0"){

        setState(() {
          statment = addinfo;
          ministatementresponse();
        });

      }else{

        setState(() {
          _isloading = false;
          aeps2Visible = true;
        });
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(addinfo + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }

      setState(() {
        _responseFromNativeCode = dataa.toString();
      });


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      setState((){
        _isloading = false;
      });
      throw Exception('Failed to load themes');
    }
  }

  Future<void> checkaadhar(String aadharnum) async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var uri = new Uri.http("api.ganeshpay.in", "/Common/api/data/AdharCardValidationCheck", {
      "aadharnumber": aadharnum,
    });
    final http.Response response = await http.get(
      uri,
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
    setState(() {
      show=false;      _timer?.cancel();

    });
    if (response.statusCode == 200) {

      var data = json.decode(response.body);
      var status = data["status"];

      if(status == true){

        final prefs = await SharedPreferences.getInstance();
        fTypee2 = prefs.getString('aepscode');

        responseFromNativeCode2();
      }else{

        setState(() {
          _isloading = false;
        });

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Invalid Aadhar Number" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }


    } else {


      throw Exception('Failed to load data from internet');
    }
  }

  Future<void> getlocationcall ()async{

    await getCurrentLocation();
    return getCurrentLocation();
  }

  @override
  void initState() {
    super.initState();
    getlocationcall();

    _timer = Timer.periodic(Duration(seconds:5), (Timer timer) {
      aepsstatuscheck();
    });

    funt();
    aepsbank();
    getCurrentLocation();
    datee = DateFormat('EEE d MMM kk:mm:ss').format(now);
    UsbSerial.usbEventStream.listen((UsbEvent event) {
      _getPorts();
    });

    _getPorts();

  }

  void funt(){

    setState(() {
      consumername.text = widget.aadhrnum;
      aadharnum.text = widget.aadhrnum;
      mobilenum.text = widget.number;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _connectTo(null);
  }

  String rdServices,MyDevice;

  Future<void> aepsbank() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/Aeps/banklist");
    final http.Response response = await http.post(url,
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
      var bnklist = dataa["ADDINFO"]["data"];

      setState(() {
        banklist = bnklist;
      });




    } else {
      throw Exception('Failed to load themes');
    }

  }

  TextEditingController amountcont = TextEditingController();

  bool _validate = false;
  bool _validate2= false;
  bool _validate3 = false;
  bool _isloading = false;
  bool amntservisi = true;
  bool showdetatis = false;
  int id = 1;
  String bankname = "Select Your Bank";
  TextEditingController _textController = TextEditingController();
  TextEditingController aadharnum = TextEditingController();
  TextEditingController mobilenum = TextEditingController();
  TextEditingController consumername = TextEditingController();
  ScrollController listSlide = ScrollController();
  List banklist = [];
  String bankid,lat,long,address,imei,datee;
  String otp = "";
  Position _currentPosition;
  double ltt,lng;
  bool lodervisi = true;
  String devicename;
  bool deviconn = false;
  DateTime now = DateTime.now();
  String fTypee2;

  bool viewVisible = true;
  bool viewVisible1 = false;
  var aepsType = "AEPSService1";

  Future<void> responseFromNativeCode2() async  {
    String response = "";


    try {
      final result = await platform.invokeMethod('scandevice',{

        'fTypee':fTypee2,
        'aaadharnum' : aadharnum.text,
        'mobilnum': mobilenum.text,
        'namee': consumername.text,
        'banknam' : bankname,
        'bankid':bankid,
        'lat' : "lat",
        'long' : "long",
        'address' : "address",
        'imei' : imei,
        'otp' : otp,
        'date': datee

      });

      setState(() {
        captureResponse = result['0'];
        cardnumberORUID = result['1'];

        var dddfe = json.decode(captureResponse);
        var dsdsd = json.decode(cardnumberORUID);

        if(aepsType == "AEPSService1"){
          ministatement(dddfe,dsdsd);
        }else{
          ministatement2(dddfe,dsdsd);
        }


      });

      response = result.toString();
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
  }

  Future<void> responsefromaaadharscan() async {
    String response = "";
    try {
      final result = await platform.invokeMethod('aadhar');

      setState(() {
        consumername.text = result['1'].toString();
        aadharnum.text = result['5'].toString();

      });

    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }



  }

  Future<void> aepsnamenum(String num) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/app/Aeps/AEPSNAMEFIND",{
      "mobile":num
    });
    final http.Response response = await http.get(url,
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
    setState(() {
      show=false;      _timer?.cancel();

    });
    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var result = dataa["RESULT"];

      setState(() {
        consumername.text = result;
      });

    } else {
      throw Exception('Failed to load themes');
    }

  }

  List<String> imagePaths = [];
  var scr= new GlobalKey();
  static GlobalKey previewContainer = new GlobalKey();
  _onShareData(BuildContext context) async {

    final RenderBox box = context.findRenderObject();

    if (imagePaths.isNotEmpty) {
      await Share.shareFiles(imagePaths,
          text: "",
          subject: "",
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
    } else {
      await Share.share("",
          subject: "",
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
    }
  }

  void ministatementresponse() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return RepaintBoundary(
            key: previewContainer,
            child: Container(
              color: Colors.black.withOpacity(0.8),
              alignment: Alignment.topLeft,
              child: AlertDialog(
                insetPadding: EdgeInsets.only(right: 2, left: 0,top: 38,),
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10, right: 10),
                title: Column(
                  children: [
                    Container(
                      color: PrimaryColor,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(
                                  top: 15, bottom: 15, left: 10, right: 10),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,color: Colors.green,),
                                  SizedBox(
                                    width: 6,
                                  ),
                                  Text(
                                    'Mini Statement Receipt'.toUpperCase(),
                                    style:
                                    TextStyle(color: TextColor, fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 5, right: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Expanded(
                            child: Text(
                              getTranslated(context, 'Date'),
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "\u{20B9} Open",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "Type",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "\u{20B9} Amount",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "\u{20B9} Close",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                content: Container(// Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            child: ListView.builder(
                              padding: EdgeInsets.all(0),
                              shrinkWrap: true,
                              controller: listSlide,
                              itemCount: statment.length,
                              itemBuilder: (context,  index) {
                                return Container(
                                  margin: EdgeInsets.only(left: 10,right: 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(child: Text(statment[index]["Date"].toString(),style: TextStyle(fontSize: 12),),),
                                          Expanded(child: Text(statment[index]["openbal"].toString(),style: TextStyle(fontSize: 12),),),
                                          Expanded(child: Text(statment[index]["Type"].toString(),style: TextStyle(fontSize: 12),),),
                                          Expanded(child: Text(statment[index]["Amount"].toString(),style: TextStyle(fontSize: 12),),),
                                          Expanded(child: Text(statment[index]["closebal"].toString(),style: TextStyle(fontSize: 12),),)
                                        ],
                                      ),
                                      Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                    ],
                                  ),
                                );


                              },
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: ()async{

                                  RenderRepaintBoundary boundary = previewContainer.currentContext.findRenderObject();
                                  ui.Image image = await boundary.toImage();
                                  final directory = (await getApplicationDocumentsDirectory()).path;
                                  ByteData byteData = await image.toByteData(format: ui.ImageByteFormat.png);
                                  Uint8List pngBytes = byteData.buffer.asUint8List();
                                  print(pngBytes);
                                  File imgFile =new File('$directory/ddd.png');
                                  imgFile.writeAsBytes(pngBytes);

                                  final result = await ImageGallerySaver.saveImage(pngBytes);

                                  final imagePicker = ImagePicker();
                                  final pickedFile = await imagePicker.getImage(
                                    source: ImageSource.gallery,
                                  );
                                  if (pickedFile != null) {
                                    setState(() {
                                      imagePaths.add(pickedFile.path);
                                    });
                                  }

                                  _onShareData(context);

                                },
                                child: Container(
                                    margin: EdgeInsets.only(right: 1),
                                    padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        border: Border.all(
                                            color: PrimaryColor
                                        ),
                                        color: PrimaryColor
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.share,color: TextColor,size: 16,),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        Text(getTranslated(context, 'Share Receipt'),style: TextStyle(color: TextColor,fontSize: 12),),
                                      ],
                                    )
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));

                                },
                                child: Container(
                                    margin: EdgeInsets.only(right: 0),
                                    padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        border: Border.all(
                                            color: PrimaryColor
                                        ),
                                        color: PrimaryColor
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.clear,color: TextColor,size: 16,),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        Text(getTranslated(context, 'Close'),style: TextStyle(color: TextColor,fontSize: 12)),
                                      ],
                                    )
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text('Note :If you have to do the transaction again, please do 2f. press here',style: TextStyle(color: Colors.red,fontSize: 12),),

                          GestureDetector(
                            onTap: (){
                              setState(() {
                                show=false;
                              });
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => twoFAVerify()));

                            },
                            child: Container(
                                width: 100,
                                margin: EdgeInsets.only(right: 0),
                                padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    border: Border.all(
                                        color: PrimaryColor
                                    ),
                                    color: PrimaryColor
                                ),
                                child: Row(
                                  children: [

                                    Icon(Icons.fingerprint,color: TextColor,size: 16,),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text('Go To 2Fa',style: TextStyle(color: TextColor,fontSize: 12)),

                                  ],
                                )
                            ),
                          ),

                        ],
                      ),
                    )
                ),
              ),
            ),
          );
        });
  }

  void aepsbanklistdialog(){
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
                                  style: TextStyle(color: TextColor,fontSize: 20),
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
                            labelStyle: TextStyle(color: TextColor),
                            hintStyle: TextStyle(color: TextColor),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon:Icon(Icons.search,color: TextColor,) ,
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                            focusedBorder:  OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                          ),
                          style: TextStyle(color: TextColor,fontSize: 20),
                          cursorColor: TextColor,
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
                          itemCount: banklist.length,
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
                                              bankname = banklist[index]["bankName"];
                                              bankid = banklist[index]["iINNo"].toString();
                                              Navigator.of(context).pop();
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(banklist[index]["bankName"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else if (banklist[index]["bankName"]
                                .toLowerCase()
                                .contains(_textController.text) || banklist[index]["bankName"]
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
                                              bankname = banklist[index]["bankName"];
                                              bankid = banklist[index]["iINNo"].toString();
                                              _textController.clear();
                                              Navigator.of(context).pop();
                                            });

                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(banklist[index]["bankName"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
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
  Widget build(BuildContext context) {

    String pickedFile = imagePaths ==null?"":imagePaths.toString();
    String trimmedFileName = pickedFile.split("/").last;
    return AppBarWidget3(
      title: AepsAppbarTitle(
        svgImage: 'assets/pngImages/Mini-ststment.png',
        topText:getTranslated(context, 'Aeps'),
        selectedItemName:  aepsType == "AEPSService1"?"Mini-Statement": "Mini Statement 2",
      ),
      body: Container(
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                SizedBox(height: 5,),
                Visibility(
                  visible: lodervisi,
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.only(bottom: 5,top: 5),
                        decoration: BoxDecoration(
                          color: PrimaryColor.withOpacity(0.2),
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
                        margin: EdgeInsets.only(left: 10,right: 10),
                        child: Center(
                          child: Column(
                            children: [
                              Text(getTranslated(context, 'Device Connection in Progress'),style: TextStyle(fontSize: 16,color: PrimaryColor),),

                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(bottom: 5),
                        margin: EdgeInsets.only(left: 10,right: 10),
                        child: Center(
                          child: LinearProgressIndicator(
                            color: SecondaryColor,
                            backgroundColor: PrimaryColor.withOpacity(0.4),

                          ),
                        ),
                      ),
                    ],
                  ),
                  replacement:Container(
                    padding: EdgeInsets.only(bottom: 5,left: 5,right: 5),
                    decoration: BoxDecoration(
                      color: PrimaryColor.withOpacity(0.2),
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
                    margin: EdgeInsets.only(left: 10,right: 10),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(getTranslated(context, 'DEVICE CONNECTED'),style: TextStyle(fontSize: 16,color: SecondaryColor),),
                              Text("${devicename}",style: TextStyle(fontSize: 12,color: SecondaryColor),),
                            ],
                          ),
                          Icon(Icons.check_circle,color: Colors.green,),


                        ],
                      ),
                    ),
                  ),),
                SizedBox(height: 2,),
                /*Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          aepsType = "AEPSService1";
                          viewVisible = true;
                          viewVisible1 = false;

                        });
                      },
                      child: Container(
                        padding: EdgeInsets.only(
                          top: viewVisible ? 7 : 6,
                          bottom: viewVisible ? 8 : 6,
                          right: viewVisible ? 20 : 8,
                          left: viewVisible ? 20 : 8,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(border: Border.all(color: SecondaryColor,),
                            borderRadius: BorderRadius.all(Radius.circular(50))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(viewVisible ? Icons.check_circle : Icons.check_circle,color:SecondaryColor, size: viewVisible ? 19 : 0,),
                            SizedBox(
                              width: viewVisible ? 5 : 0,
                            ),
                            Container(
                              child: Text("AEPS 1",
                                style: TextStyle(
                                    fontWeight: viewVisible
                                        ? FontWeight.bold
                                        : viewVisible1
                                        ? FontWeight.normal
                                        : FontWeight.normal),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  *//*  GestureDetector(
                      onTap: (){
                        setState(() {
                          aepsType = "AEPSService2";
                          viewVisible = false;
                          viewVisible1 = true;
                          checkAepsOutlet();

                        });
                      },
                      child: Container(
                        padding: EdgeInsets.only(
                          top: viewVisible1 ? 7 : 6,
                          bottom: viewVisible1 ? 8 : 6,
                          right: viewVisible1 ? 20 : 8,
                          left: viewVisible1 ? 20 : 8,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(border: Border.all(color: SecondaryColor,),
                            borderRadius: BorderRadius.all(Radius.circular(50))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(viewVisible1 ? Icons.check_circle : Icons.check_circle,color:SecondaryColor, size: viewVisible1 ? 19 : 0,),
                            SizedBox(
                              width: viewVisible1 ? 5 : 0,
                            ),
                            Container(
                              child: Text("AEPS 2",
                                style: TextStyle(
                                    fontWeight: viewVisible1
                                        ? FontWeight.bold
                                        : viewVisible
                                        ? FontWeight.normal
                                        : FontWeight.normal),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),*//*
                  ],
                ),
                SizedBox(height: 2,),*/
                Container(
                  child: InputTextField(
                    label: getTranslated(context, 'Enter Aadhar Number'),
                    errorText:  _validate ? '' : null,
                    controller: aadharnum,

                    maxLength: 12,
                    obscureText: false,
                    iButton: IconButton(
                      onPressed: (){

                        responsefromaaadharscan();

                      },
                      icon: Icon(Icons.qr_code,color: SecondaryColor,size: 30,),

                    ),
                    keyBordType: TextInputType.number,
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
                    label:getTranslated(context, 'Enter Mobile Number'),
                    errorText:  _validate2 ? '' : null,
                    controller: mobilenum,

                    maxLength: 10,
                    obscureText: false,
                    keyBordType: TextInputType.number,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String val){

                      if(val.length == 10){

                        aepsnamenum(mobilenum.text);

                      }else{

                        setState(() {
                          consumername.clear();
                        });
                      }

                    },
                  ),
                ),
                Container(
                  child: InputTextField(
                    label: getTranslated(context, 'Enter Consumer Name'),
                    controller: consumername,
                    errorText:  _validate3 ? '' : null,
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String val){

                    },
                  ),
                ),
                SizedBox(height: 5,),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: ElevatedButton(
                    onPressed:aepsbanklistdialog,
                    clipBehavior: Clip.none,
                    autofocus: false,
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                        minimumSize: Size(0, 0),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)
                        ),
                        side: BorderSide(
                            color: PrimaryColor
                        ),
                        shadowColor: Colors.transparent,
                        primary: Colors.transparent
                    ),
                    child: Container(
                      child: Row(
                        children: [
                          Expanded(child: Text(bankname,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal,fontSize: 18),overflow: TextOverflow.ellipsis,)),
                          SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                        ],
                      ),
                    ),
                  ),
                ),
                MainButtonSecodn(
                  onPressed:() async{

                    FocusScopeNode currentFocus = FocusScope.of(context);
                    currentFocus.unfocus();

                    int aadhrnum = aadharnum.text.length;
                    int mobile = mobilenum.text.length;

                    if(aadhrnum < 12) {

                      setState(() {
                        _validate = true;
                      });

                      final snackBar = SnackBar(
                        backgroundColor: Colors.red[900],
                        content: Text(getTranslated(context, 'Enter Valid Aadhar Number'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(snackBar);

                    }else if(mobile < 10){

                      setState(() {
                        _validate2 = true;
                      });

                      final snackBar1 = SnackBar(
                        backgroundColor: Colors.red[900],
                        content: Text(getTranslated(context, 'Enter Valid Mobile Number'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(snackBar1);

                    }else if(consumername.text == ""){

                      setState(() {
                        _validate3 = true;
                      });

                      final snackBar2 = SnackBar(
                        backgroundColor: Colors.red[900],
                        content: Text(getTranslated(context, 'Enter Name'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(snackBar2);


                    }else if(bankname == "Select Your Bank"){

                      final snackBar3 = SnackBar(
                        backgroundColor: Colors.red[900],
                        content: Text(getTranslated(context, 'Select Your Bank'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(snackBar3);

                    }else {

                      setState(() {
                        _isloading = true;
                      });

                      var uuid = Uuid();
                      uniquid = uuid.v1().substring(0,16);

                      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                      imei = androidDeviceInfo.androidId;

                      checkaadhar(aadharnum.text);

                    }


                  },
                  color: SecondaryColor,
                  btnText:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child: _isloading ? Center(child: SizedBox(
                            height: 20,
                            child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                          ),) : Text(getTranslated(context, 'Check Mini-Statement'),textAlign: TextAlign.center,style: TextStyle(color: TextColor),)
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5,),
                Container(
                  margin: EdgeInsets.only(left: 0),
                  alignment: Alignment.center,
                  child: Text(getTranslated(context, 'modechange'),style: TextStyle(color:SecondaryColor,fontSize: 10,fontWeight: FontWeight.w500,),textAlign: TextAlign.center,),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10,top: 2,bottom: 4),
                  height: 1,
                  color: PrimaryColor,
                ),
                Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: GestureDetector(
                          onTap: (){
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, animation1, animation2) => Aepshistorypage(),
                                transitionDuration: Duration(seconds: 0),
                              ),
                            );
                          },
                          child: Container(
                              margin: EdgeInsets.only(right: 1),
                              padding: EdgeInsets.only(left: 15,right: 15,top: 8,bottom: 8),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: SecondaryColor
                                  ),
                                  color: SecondaryColor
                              ),
                              child: Text(getTranslated(context, 'History'),style: TextStyle(color: TextColor,fontSize: 12),)
                          ),
                        ),
                      ),

                      Row(
                        children: [
                          GestureDetector(
                            onTap: (){
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation1, animation2) => Aepsmain(
                                    name: consumername.text,aadhrnum: aadharnum.text,number: mobilenum.text,),
                                  transitionDuration: Duration(seconds: 0),
                                ),
                              );
                            },
                            child: Container(
                                margin: EdgeInsets.only(right: 1),
                                padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    border: Border.all(
                                        color: PrimaryColor
                                    ),
                                    color: PrimaryColor
                                ),
                                child: Text(getTranslated(context, 'Cash Withdrawal'),style: TextStyle(color: TextColor,fontSize: 12),)
                            ),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          GestureDetector(
                            onTap: (){

                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation1, animation2) => Aadharpay(
                                    name: consumername.text,aadhrnum: aadharnum.text,number: mobilenum.text,),
                                  transitionDuration: Duration(seconds: 0),
                                ),
                              );
                            },
                            child: Container(
                                margin: EdgeInsets.only(right: 10),
                                padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    border: Border.all(
                                        color: PrimaryColor
                                    ),
                                    color: PrimaryColor
                                ),
                                child: Text(getTranslated(context, 'Aadhar Pay'),style: TextStyle(color: TextColor,fontSize: 12))
                            ),
                          )
                        ],
                      ),

                    ],
                  ),
                ),
                SizedBox(height: 10,),
                /*  Visibility(
                  visible: aeps2Visible,
                  child: Container(
                      child: Column(
                        children: [
                          Text("If You Want To Try Other Service Please Click On Try Again Button",style:
                          TextStyle(color:SecondaryColor,fontSize: 10,fontWeight: FontWeight.w500,
                          ),textAlign: TextAlign.center,),
                          Container(
                            margin: EdgeInsets.only(left: 10,right: 10,top: 2,bottom: 4),
                            height: 1,
                            color: PrimaryColor,
                          ),
                          Container(
                            child: GestureDetector(
                              onTap: (){
                                if(viewVisible == true){
                                  setState(() {
                                    viewVisible1 = true;
                                    viewVisible = false;
                                    if(aepsType == "AEPSService1"){
                                      setState(() {
                                        aepsType = "AEPSService2";
                                        checkAepsOutlet();
                                      });
                                    }else{
                                      setState(() {
                                        aepsType = "AEPSService1";
                                      });
                                    }

                                  });
                                }else{
                                  setState(() {
                                    viewVisible = true;
                                    viewVisible1 = false;
                                    if(aepsType == "AEPSService2"){
                                      setState(() {
                                        aepsType = "AEPSService1";
                                      });
                                    }else{
                                      setState(() {
                                        aepsType = "AEPSService2";
                                        checkAepsOutlet();
                                      });
                                    }

                                  });

                                }

                              },
                              child: Container(
                                  margin: EdgeInsets.only(right: 1),
                                  padding: EdgeInsets.only(left: 15,right: 15,top: 8,bottom: 8),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                          color: SecondaryColor
                                      ),
                                      color: SecondaryColor
                                  ),
                                  child: Text("Try Again",style: TextStyle(color: TextColor,fontSize: 12),)
                              ),
                            ),
                          ),
                          Container(),

                        ],
                      )

                  ),
                )*/

                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Visibility(
                        visible: show,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => twoFAVerify()),
                            );
                          },
                          child: BlinkingBorderContainer(
                            child: Container(
                              width: 300,
                              padding: EdgeInsets.all(20.0),
                              child: Text(
                                "Note :If you have to do the transaction again, please do 2f. press here",
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.black, fontSize: 20),
                              ),
                            ),
                          ),
                        ),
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
      });


    } catch (e) {
      print(e);
    }
  }

}

class BlinkingBorderContainer extends StatefulWidget {
  final Widget child;

  BlinkingBorderContainer({ this.child});

  @override
  _BlinkingBorderContainerState createState() => _BlinkingBorderContainerState();
}

class _BlinkingBorderContainerState extends State<BlinkingBorderContainer> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          child: widget.child,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.blue.withOpacity(_controller.value),
              width: 3.0,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
        );
      },
    );
  }
}


