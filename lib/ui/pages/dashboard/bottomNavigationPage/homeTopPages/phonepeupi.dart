//@dart=2.9
import 'dart:async';
import 'dart:convert';
import 'package:cool_alert/cool_alert.dart';
import 'package:custom_timer/custom_timer.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upi_pay/upi_pay.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;

import '../../../../../CommanWidget/inputTextField.dart';
import 'addMoney.dart';

class Phonepemainpage extends StatefulWidget {
  Phonepemainpage({Key key, this.upiid, this.minamnt, this.maxamnt, this.amount}) : super(key: key);
  final String upiid,minamnt,maxamnt,amount;
  @override
  _PhonepemainpageState createState() => _PhonepemainpageState();
}

class _PhonepemainpageState extends State<Phonepemainpage> {
  CustomTimerController _controller = CustomTimerController();
var     Response,
  Status1,
  messaz,
  generatedid1;
bool showtime = false;
  bool viewVisible = true;
  bool viewVisible1 = false;
  bool Succ = false ;
  double amount;
  List blocAppList = [];
  List bloclist = [];
  List blockApps = [];
  var uniqid;
  bool _validate = false;
  String netname, ipadd, modelname, androidid, lat, long, city, address, postcode,status,_message;
  Position _currentPosition;
  String _currentAddress = "";
  String targetApp;
  String Status= "";
  String Message= "";
  String intentUrl;
  var  upists, refID, amount1;
  String upiidd="";
  bool hide = true;
  var name = "testingupii";
  bool _isloading = false;
  bool errmess = false;
  bool failed = true;

  TextEditingController upiController = TextEditingController();

  String userupiid,paytmid,phonepeid,gpid,whstid,amazonid;
  String apprno,responsecode,txnref,launcherror,appname,txnidd;

  TextStyle header = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  TextStyle value = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );

  List<ApplicationMeta> _apps;

  Future<void> upiuserdetails() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Status");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);
    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var upilist = data["Upi_List"];
      bloclist = data["Block_Upimodes"];

      for(int i=0; i < upilist.length;i++){

        String upiids = upilist[i]["VPATYPE"];

        if(upiids == "1"){

          setState(() {
            paytmid  = upilist[i]["VPAID"];
          });

        }else if(upiids == "2"){

          setState(() {
            phonepeid  = upilist[i]["VPAID"];
          });

        }else if(upiids == "3"){

          setState(() {
            gpid  = upilist[i]["VPAID"];
          });

        }else if(upiids == "4"){

          setState(() {
            amazonid  = upilist[i]["VPAID"];
          });

        }else if(upiids == "5"){

          setState(() {
            whstid  = upilist[i]["VPAID"];
          });

        }
      }


    } else {
      throw Exception('Failed');
    }
  }

  void upiservice() async{

    var uuid = Uuid();
    uniqid = uuid.v1().substring(0,16);

    final prefs = await SharedPreferences.getInstance();

    var hu = IpHelper().getconnectivity();
    var hdddu = IpHelper().getLocalIpAddress();

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

    modelname = androidDeviceInfo.model;
    androidid = androidDeviceInfo.androidId;
    netname = prefs.getString('conntype');
    ipadd = prefs.getString('ipaddress');

  }

  @override
  void initState() {
    upiservice();
    upiuserdetails();
    Future.delayed(Duration(milliseconds: 0), () async {
      _apps = await UpiPay.getInstalledUpiApplications(
          statusType: UpiApplicationDiscoveryAppStatusType.all);
      setState(() {});
    });
    super.initState();
    getCurrentLocation();
  }

  Timeout(){
    return Visibility(
      visible: showtime,
      child: Column(
        children: [
          Text("Time Left ",style: TextStyle(fontSize: 16
          ),),
          SizedBox(height: 10,),
          Container(

            width: 100,
            color: PrimaryColor,
            child: Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: CustomTimer(
                      controller: _controller,
                      from: Duration(minutes:8),
                      to: Duration(seconds: 00),
                      interval: Duration(seconds:1 ),
                      builder: (CustomTimerRemainingTime remaining) {
                        return Text(
                          "${remaining.minutes}:${remaining.seconds}",
                          style: TextStyle(fontSize: 25.0,color: Colors.white),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Succ1(){
    return Visibility(
      visible:Succ,
      child: Container(
        height: 150,
        decoration:BoxDecoration(
            color: Colors.green.shade400,
            borderRadius: BorderRadius.circular(15)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // context: context,
              //  type: CoolAlertType.success,
              // text: "Received : $amount "
              //   " Txn ID:$refID\n",
              //title: "$upists",
              Expanded(child: Text("Status : $upists",style: TextStyle(color: Colors.white,fontSize: 16),)),
              Expanded(child: Text("Recieved : $amount",style: TextStyle(color: Colors.white,fontSize: 16),)),
              Expanded(child: Text("Txn Id : $refID",style: TextStyle(color: Colors.white,fontSize: 16),)),
              //Expanded(child: Text("Recieved : $",style: TextStyle(color: Colors.white,fontSize: 16),)),

            ],

          ),
        ),
      ),
    );
  }

  Future<void> phonepayupireq(String upiidd, String amount) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/PhonepeUPICollect", {
      "upiid":upiidd,
        "amount":amount,
    }

    );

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
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      Response     = data["Response"];
      Status1 = data["Status"];
      messaz        = data["Message"];
      generatedid1     = data["GeneratedUniqueid"];
      setState((){
        Timeoutmess();
        _controller.start();
        //Timeoutmess();
        //_controller.start();
        TimeoutcoolA1();
      });
      if(Status1=="Success"){
        postGUI2(generatedid1);
      }else{
        CoolAlert.show(
            context: context,
            text: "$messaz",
            title: "$Status1",
            onConfirmBtnTap: (){
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder:
                      (context)=>Phonepemainpage()));
            },
            type: CoolAlertType.error);
        //CoolAlert.show(context: context, type: CoolAlertType.warning);
      }
      /*  if(status == true){
        setState(() {
          _isloading = false;
        });
        final snackBar1 = SnackBar(
          backgroundColor: Colors.green[900],
          content: Text(messaz + " !!!",style: TextStyle(color: Colors.white),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar1);
      }else {
        setState(() {
          _isloading = false;
        });
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(messaz + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }*/
    } else {
      throw Exception('Failed');
    }
  }
  TimeoutcoolA1(){
    Future.delayed(Duration(seconds:475), (){
      setState(() {
        showtime = false;
      });
      CoolAlert.show(
          context: context,
          type: CoolAlertType.error,
          onConfirmBtnTap: (){
            Timer t = Timer(Duration(seconds: 5), () {
              postGUI2(generatedid1);
            });t.cancel();
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => Dashboard()));
          },
          text:
          "No Response Found \n",
          title: " Please Go Back "
        // " Txn ID:$refID\n",
        // title: "Please Go To backs",
      );
    });
  }
  erromesz(){
    return Column(
      children: [
        Text("⏰ Time Out ⏰ \n",style: TextStyle(color: Colors.red,fontSize: 18),),
        Text(
          "No Response Found\n"
          ,style: TextStyle(color: Colors.red,fontSize: 18),),
        Text(
          "Please Try Letter",style: TextStyle(color: Colors.red,fontSize: 18),),
      ],
    );

  }
  var data;
  Future <void> postGUI2(generatedid1)async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");
    String token = a;
    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPIRESPONSEPHONEPE",
        {
          "generatedid": generatedid1
        });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },

    );/*.timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });*/
    print(response);
    if (response.statusCode == 200) {
       data     = jsonDecode(response.body);
      status   = data["status"];
       upists  = data["upists"];
       refID   = data["refid"];
       amount1 = data["amount"];
      print(response);
      print(data);
      /* if(status !="FAILED"){
        if(status=="SUCCCESS"){
          CoolAlert.show(context: context, type: CoolAlertType.success,
              text: "Go Back",
              title: "No Response Found");
        }
      }else{
        if(status == "SUCCESS"){
          CoolAlert.show(context: context,
              type: CoolAlertType.success,
              text: " Money Added  $amount",
              title: "$upists");
        }else{
          CoolAlert.show(context: context,
              type: CoolAlertType.error,
              text: "NO RESPONSE FOUND !!!",
              title: "$upists");
        }
      }*/
      if (status=="SUCCESS") {//f
        setState((){
          //Succ = true;
          upiController.clear();
          _isloading = false;
          hide = false;
        });
        CoolAlert.show(
            context: context,
            type: CoolAlertType.success,
            text: "Received :$amount1\n "
                " Txn ID:$refID\n"
                "",
            title: "$upists",
          onConfirmBtnTap: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
          }
        );
      } else if (status=="FAILED") {
        threesec();
        //CoolAlert.show(context: context, type: CoolAlertType.confirm);
      }
    } else {
      /*  if(status =="FAILED"){
          CoolAlert.show(context: context, type: CoolAlertType.error);
      }*/
    }
  }
  Timeoutmess(){//hide
    Future.delayed(Duration(seconds:475), (){
      //errmess =true;
     setState(() {
       //errmess =  true;
       showtime = false;
       _isloading = false;
       upiController.clear();
     });
    });
  }
  threesec(){
    Future.delayed(Duration(seconds:3), (){
      postGUI2(generatedid1);
    });
    //CoolAlert.show(context: context, type: CoolAlertType.confirm);
  }
  Future<void> phoneperespo(String amount, String targetapp) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var uri =
    new Uri.http("api.ganeshpay.in", "/UPI/api/data/Phonepe", {
      "amount": amount,
      "targetApp": targetApp,
    });
    final http.Response response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },

      // ignore: missing_return
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });


    print(response);
    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var Response = dataa["Response"];
      var Successs = Response["success"];
      var code = Response["code"];
      var message = Response["message"];
      var data = Response["data"];
      var merchantId = data["merchantId"];
      var merchantTransactionId = data["merchantTransactionId"];
      var instrumentResponse = data["instrumentResponse"];
      var type = instrumentResponse["type"];
       intentUrl = instrumentResponse["intentUrl"];
      var Status = dataa["Status"];
      var Message = dataa["Message"];
      setState(() {
        intentUrl;
      });

      if(Status == "Success"){

          phonepepay(intentUrl,targetApp);

        }else{

        var Message = dataa["Message"];

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(Message + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }

    } else {
      throw Exception('Failed to load themes');
    }
  }


  Future<dynamic> phonepepay(String intentUrl, String targetApp) async {

    try {
      final String result = await platform.invokeMethod('phonepepay', {'intentUrl' : intentUrl,'targetApp' : targetApp});
      print(result);

      if(result != null){

        phoneperespo(widget.amount,targetApp);
      }


    } on PlatformException catch (e) {
      String _message = "Can't do native stuff ${e.message}.";
    }

  }

  showLoaderDialog(BuildContext context) {
    AlertDialog alert = AlertDialog(
      content: new Row(
        children: [

          CircularProgressIndicator(color: SecondaryColor,),
          Container(
              margin: EdgeInsets.only(left: 10), child: Text("Please Wait...")),
        ],),
    );

    showDialog(barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final snackBar = SnackBar(
      content: Text('Amount Shold be between \u{20B9} ${widget.minamnt} To \u{20B9} ${widget.maxamnt}  ',style: TextStyle(color: Colors.yellowAccent),),
    );
    return Material(
      child: AppBarWidget(
        title: CenterAppbarTitle(
          svgImage: 'assets/pngImages/UPI.png',
          topText:getTranslated(context, 'Selected Info'),
          selectedItemName:" Phonepe UPI"
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(top: 15,bottom: 15,),
                decoration: BoxDecoration(
                  color:PrimaryColor.withOpacity(0.9),),
                child:Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                border: Border.all(
                                  width: 0,
                                  color: TextColor,
                                ),
                                shape: BoxShape.circle,
                                color: TextColor
                            ),
                            child: Image.asset('assets/pngImages/UPI.png',width: 60,),
                          ),
                          SizedBox(height: 8,),
                          Text("Phonepe UPI",style: TextStyle(color: TextColor,fontSize: 18,),)
                        ],
                      ),

                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              /*  Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        visible = true;
                        payUrl = false;

                      });
                    },
                      child: Text("Pay By UPI Apps",style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.bold,fontSize: 15),)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        visible = false;
                        payUrl = true;

                      });
                    },
                      child: Text("Pay By URL",style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.bold,fontSize: 15))),
                ],
              ),
              SizedBox(
                height: 20,
              ),*/
              /*  Visibility(
                visible: payUrl,
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InputTextField(
                        controller: upiController,
                        labelStyle: TextStyle(color: PrimaryColor),
                        label: "Enter UPI ID",
                        obscureText: false,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                                height: 50,
                                margin: EdgeInsets.only(left: 10, right: 10),
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                    backgroundColor: SecondaryColor,
                                    shadowColor: Colors.transparent,
                                  ),
                                  onPressed:(){

                                  },
                                  child: _isloading ? Center(child: SizedBox(
                                    height: 20,
                                    child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                  ),) :Text("Pay",
                                      style: TextStyle(
                                        color: TextColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      )),
                                )
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                ),
              ),*/
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: (){
                      setState(() {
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
                            child: Text("UPI APP",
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
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        viewVisible = false;
                        viewVisible1 = true;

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
                            child: Text("UPI Request",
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
                  ),
                ],
              ),
              Visibility(
                visible: viewVisible,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: _androidApps(),
                ),
              ),
              Visibility(
                visible: viewVisible1,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InputTextField(
                        controller: upiController,
                        labelStyle: TextStyle(color: PrimaryColor),
                        label: "Enter UPI ID",
                        obscureText: false,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                                height: 50,
                                margin: EdgeInsets.only(left: 10, right: 10),
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                    backgroundColor: SecondaryColor,
                                    shadowColor: Colors.transparent,
                                  ),
                                  onPressed:(){
                                    FocusManager.instance.primaryFocus.unfocus();
                                    //FocusScopeNode currentFocus = FocusScope.of(context).unfocus();
                                    setState(() {
                                      _isloading = true;
                                      showtime= true;
                                    });
                                    var upiidd = upiController.text;
                                    phonepayupireq(upiidd,widget.amount);
                                  },
                                  child: _isloading ? Center(child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                  ),) :Text("Pay",
                                      style: TextStyle(
                                        color: TextColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      )),
                                )
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 60,),
                      Visibility(
                        visible: Succ,
                        child: Container(
                          child: Succ1(),
                        ),
                      ),
                    /*  Container(
                        child: Text("Warning !!! \n"
                            "Do Not Edit UPI ID On The Pocessing...",style: TextStyle(color: Colors.red),),
                      ),*/
                      Visibility(
                        visible: errmess,
                          child:erromesz()),
                      Visibility(
                        visible: hide,
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                              children: [
                                //Text(" Time Left ",style: TextStyle(fontSize: 20,color: Colors.red),),
                                SizedBox(height: 10,),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12)
                                  ),
                                  child: Timeout(),
                                )
                              ],
                            ),
                          ),
                        ),
                      )

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  GridView _appsGrid(List<ApplicationMeta> apps) {
    apps.sort((a, b) => a.upiApplication
        .getAppName()
        .toLowerCase()
        .compareTo(b.upiApplication.getAppName().toLowerCase()));
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      // childAspectRatio: 1.6,
      physics: NeverScrollableScrollPhysics(),
      children: apps.map((it) => Material(
        key: ObjectKey(it.upiApplication),
        child: InkWell(
          onTap:(){

            appname = it.upiApplication.appName;

            if(appname == "Paytm"){

              setState(() {
                targetApp = "net.one97.paytm";
              });

            }else /*if(appname == "PhonePe"){

              setState(() {
                targetApp = "com.phonepe.app";
              });
            }
            else*/ if(appname.toUpperCase().contains("PHONEPE")){

              setState(() {
                targetApp = "com.phonepe.app.preprod";
              });


            }else if(appname == "Amazon Pay"){

              setState(() {
                targetApp = "in.amazon.mShop.android.shopping";
              });

            }else if(appname == "Google Pay"){

              setState(() {
                targetApp = "com.google.android.apps.nbu.paisa.user";
              });

            }else if(appname == "WhatsApp"){

              setState(() {
                targetApp = "com.whatsapp";
              });

            } else if(appname == "BHIM"){

              setState(() {
                targetApp = "in.org.npci.upiapp";
              });

            }else if(appname == "Cred"){

              setState(() {
                targetApp = "com.dreamplug.androidapp";
              });

            }else if(appname == "ICICI Imobile"){

              setState(() {
                targetApp = "com.csam.icici.bank.imobile";
              });

            }else if(appname == appname){

              setState(() {
                final snackBar2 = SnackBar(
                  backgroundColor: Colors.red[900],
                  content: Text("Try Another UPI App",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                );


                ScaffoldMessenger.of(context).showSnackBar(snackBar2);
              });

            }

              setState(() async {
                await phoneperespo(widget.amount,targetApp);
              });

          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              it.iconImage(48),
              Container(
                margin: EdgeInsets.only(top: 4),
                alignment: Alignment.center,
                child: Text(
                  it.upiApplication.getAppName(),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
      )
          .toList(),
    );
  }

  Widget _androidApps() {
    return Container(

        margin: EdgeInsets.only(top: 10, bottom: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 12),
              child: Text(
                'UPI Apps',
                style: Theme.of(context).textTheme.bodyText1,
              ),
            ),
            if (_apps != null) _appsGrid(_apps.map((e) => e).toList()),
          ],
        )
    );
  }

  getCurrentLocation() {
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.medium).then((Position position) {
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
      List<Placemark> p = await placemarkFromCoordinates(_currentPosition.latitude, _currentPosition.longitude);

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

      return upiservice();


    } on PlatformException catch (e) {

      print(e);
      return upiservice();
    }
  }

}