import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:usb_serial/transaction.dart';
import 'package:usb_serial/usb_serial.dart';

class Aepscheckbalance extends StatefulWidget {
  const Aepscheckbalance({Key key}) : super(key: key);

  @override
  _AepscheckbalanceState createState() => _AepscheckbalanceState();
}

class _AepscheckbalanceState extends State<Aepscheckbalance> {

  UsbPort _port;
  String _status = "Idle";
  List<Widget> _ports = [];
  List<Widget> _serialData = [];

  StreamSubscription<String> _subscription;
  Transaction<String> _transaction;
  UsbDevice _device;


  Future<bool> _connectTo(device) async {
    _serialData.clear();
    _responseFromNativeCode = 'Device is Not Connected';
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

    Future.delayed(const Duration(seconds: 10),(){

      setState(() {
        responseFromNativeCode();
      });
    });
  }


  static const platform = const MethodChannel('com.aasha/aadharscan');
  String _responseFromNativeCode = 'Waiting for Response...';

  Future<void> responseFromNativeCode() async  {
    String response = "";
    try {
      final result = await platform.invokeMethod('deviceconnect');
      response = result.toString();
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
    setState(() {
      _responseFromNativeCode = response;
    });
  }

  @override
  void initState() {
    super.initState();
    aepsbank();

    UsbSerial.usbEventStream.listen((UsbEvent event) {
      _getPorts();
    });

    _getPorts();

  }

  @override
  void dispose() {
    super.dispose();
    _connectTo(null);
  }

  Future<void> responseFromNativeCode2() async  {
    String response = "";
    try {
      final result = await platform.invokeMethod('scandevice');
      debugPrint('sikandar: $result');
      response = result.toString();
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
    setState(() {
      _responseFromNativeCode = response;
    });
  }

  String rdServices,MyDevice;

  Future<void> aepsstatuscheck() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/AEPS/api/data/CheckEkyc");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var status = dataa["Status"];
      var msz = dataa["Message"];

      if(status == true){

        aepsactiviation();

      }else{


      }


    } else {
      throw Exception('Failed to load themes');
    }

  }

  Future<void> aepsactiviation() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/AEPS/api/data/AepsStatusCheck");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var status = dataa["Response"];
      var msz = dataa["Message"];

      if(status == "Success"){

        aepsbank();

      }else{


      }

    } else {
      throw Exception('Failed to load themes');
    }

  }

  Future<void> aepsbank() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.vastwebindia.com", "/AEPS/api/Aeps/banklist");
    final http.Response response = await http.post(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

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
  bool _amntvalidate = false;
  bool _isloading = false;
  bool amntservisi = true;
  int id = 1;
  String bankname = "Select Your Bank";
  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();
  List banklist = [];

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
                                child: Text('Select Your Bank'.toUpperCase(),
                                  style: TextStyle(color: Colors.white,fontSize: 20),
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
                            labelText: "Search",
                            hintText: "Search",
                            labelStyle: TextStyle(color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon:Icon(Icons.search,color: Colors.white,) ,
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            focusedBorder:  OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                          ),
                          style: TextStyle(color: Colors.white,fontSize: 20),
                          cursorColor: Colors.white,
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
    return AppBarWidget(
      title: CenterAppbarTitle(
        svgImage: 'assets/pngImages/BBPS.png',
        topText: "Aeps",
        selectedItemName: "Balance Check",
      ),
      body: Container(
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                SizedBox(height: 10,),
                Container(
                  child: InputTextField(
                    label: "Enter Aadhar Number",
                    errorText:  _validate ? '' : null,
                    inputFormatter: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                    maxLength: 12,
                    obscureText: false,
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
                    label: "Enter Mobile Number",
                    errorText:  _validate ? '' : null,
                    inputFormatter: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                    maxLength: 10,
                    obscureText: false,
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
                    label: "Enter Consumer Name",
                    errorText:  _validate ? '' : null,
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String val){

                    },
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: OutlineButton(
                    onPressed:aepsbanklistdialog,
                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    clipBehavior: Clip.none,
                    autofocus: false,
                    color:Colors.transparent ,
                    highlightColor:Colors.transparent ,
                    highlightedBorderColor: PrimaryColor,
                    focusColor:PrimaryColor ,
                    disabledBorderColor: PrimaryColor,
                    padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                    borderSide: BorderSide(width: 1,color: PrimaryColor),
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
                    onPressed:() {

                      /*   try {
                        String selectedPackage = rdServices.getSelectedItem().toString().split(":")[0];

                        MyDevice=selectedPackage;

                        Intent intent1 = new Intent("in.gov.uidai.rdservice.fp.CAPTURE", null);


                        //String pidOptXML  = createPidOptXML();

                        if (MyDevice == "com.mantra.rdservice"){

                          //================================================ Mantra Pid Option =======================================================
                          intent1.putExtra("PID_OPTIONS", "<?xml version=\"1.0\"?> <PidOptions ver=\"1.0\"> <Opts fCount=\"1\" fType=\"0\" iCount=\"0\" pCount=\"0\" pgCount=\"2\" format=\"0\"   pidVer=\"2.0\" timeout=\"10000\" pTimeout=\"20000\" posh=\"UNKNOWN\" env=\"P\" /> <CustOpts><Param name=\"mantrakey\" value=\"\" /></CustOpts> </PidOptions>");

                        }else if (MyDevice == "com.acpl.registersdk"){

                          //================================================ Startek Pid Option =======================================================

                          intent1.putExtra("PID_OPTIONS","<PidOptions><Opts fCount=\"1\" fType=\"0\" iCount=\"0\" iType=\"\" pCount=\"0\" pType=\"\" format=\"0\" pidVer=\"2.0\" timeout=\"20000\" otp=\"\" env=\"P\" wadh=\"\" posh=\"UNKNOWN\"/><Demo/> <CustOpts><Param name=\"\" value=\"\"/></CustOpts> </PidOptions>");
                          //Startek :<PidOptions><Opts fCount="1" fType="0" iCount="0" iType="" pCount="0" pType="" format="0" pidVer="2.0" timeout="20000" otp="" env="P" wadh="" posh="UNKNOWN"/><Demo/><CustOpts><Param name="" value=""/></CustOpts></PidOptions>

                        }else if (MyDevice == "com.scl.rdservice") {

                          //============================================ Morpho Pid Option =======================================================

                          intent1.putExtra("PID_OPTIONS", "<PidOptions ver=\"1.0\">\" + \"<Opts env=\"P\" fCount=\"1\" fType=\"0\" iCount=\"0\" iType=\"\" pCount=\"0\" pType=\"\" format=\"0\" pidVer=\"2.0\" timeout=\"20000\" wadh=\"\" posh=\"UNKNOWN\" />\" + \"<Demo></Demo>\" + \"<CustOpts>\" + \"<Param name=\"\" value=\"\" />\" + \"</CustOpts>\" + \"</PidOptions>");
                          //Morpho: <PidOptions ver="1.0">" + "<Opts env=\"P\" fCount=\"1\" fType=\"0\" iCount=\"0\" iType=\"\" pCount=\"0\" pType=\"\" format=\"0\" pidVer=\"2.0\" timeout=\"200\" wadh=\"\" posh=\"UNKNOWN\" />" + "<Demo></Demo>" + "<CustOpts>" + "<Param name=\"\" value=\"\" />" + "</CustOpts>" + "</PidOptions>

                          //==================================================== END =============================================================

                        }

                        intent1.setPackage(selectedPackage);

                        startActivityForResult(intent1,2);

                      } catch (Exception) {

                      }

*/

                      if(amountcont.text == "" || amountcont.text == "0") {
                        setState(() {
                          _amntvalidate = true;
                        });
                      }else{
                        setState(() {
                          _amntvalidate = false;
                        });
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
                            ),) : Text("Check Balance",textAlign: TextAlign.center,style: TextStyle(color: Colors.white),)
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
