//@dart = 2.9
import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/HistoryPage/Rechargehistorypage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../../../login/login.dart';
import 'dthRechargePage.dart';

class bharatgas extends StatefulWidget {

  const bharatgas({Key key}) : super(key: key);

  @override
  State<bharatgas> createState() => _bharatgasState();
}

get operatorlisr => null;

bool landtextButton = false;
bool agncyvisi = false;
bool slctgasAg= true;
bool landtextButton2 = false;
bool btndisable = false;
bool connectionerror = false;
bool  mobilevalid= true;
bool movalid11 =false;
bool agencycodebox = false;

bool textButton1 = false;

bool gascustominfolay1 = false;
bool gasnodatalay = false;
bool loader = false;
bool accntvisivility = false;


bool numberenable = true;

int maxlength;
int accmaxlength;

bool _isloading = false;
bool _isloading2 = false;
bool _isloading3 = false;

List gasoperatorlist = [];
List custparam = [];
List statesList = [];
List districtlist = [];
List agencylist = [];
String gascode="LBPCL",billamnt,customername;
String billduedate = "";
String msz ="";
String gasopt = "Bharat Gas";
String firsttexthint = "Agency Code";
String agencyhint = "Select your gas Agency";
String accnumhint = "Agency code";
String netname, ipadd, modelname, androidid, lat, imei, long, city, address, postcode;
String districtname,state;

final TextEditingController gasconsumernumber = TextEditingController();
final TextEditingController gasamount = TextEditingController();
final TextEditingController agencycode = TextEditingController();
final TextEditingController mobile = TextEditingController();


var keytyp,keytyp2;
String key1,key2;
class _bharatgasState extends State<bharatgas> {
  void gasrechdetails(String number, String operator, String amnt, String lat,String long, String city, String address,String pascode, String contype, String ipadd, String andid) async{


    final storage = new FlutterSecureStorage();
    var userid = await storage.read(key: "userId");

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

    final encrypted1 =encrypter.encrypt(userid, iv: iv);
    final encrypted2 =encrypter.encrypt(number, iv: iv);
    final encrypted3 =encrypter.encrypt(operator, iv: iv);
    final encrypted4 =encrypter.encrypt(amnt, iv: iv);
    final encrypted5 =encrypter.encrypt(lat, iv: iv);
    final encrypted6 =encrypter.encrypt(long, iv: iv);
    final encrypted7 =encrypter.encrypt(city, iv: iv);
    final encrypted8 =encrypter.encrypt(address, iv: iv);
    final encrypted9 =encrypter.encrypt(pascode, iv: iv);
    final encrypted10 =encrypter.encrypt(contype, iv: iv);
    final encrypted11 =encrypter.encrypt(ipadd, iv: iv);
    final encrypted12 =encrypter.encrypt(andid, iv: iv);


    String useridd = encrypted1.base64;
    String numberr = encrypted2.base64;
    String opert = encrypted3.base64;
    String amnt1 = encrypted4.base64;
    String lat1 = encrypted5.base64;
    String long1 = encrypted6.base64;
    String city1 = encrypted7.base64;
    String addre1 = encrypted8.base64;
    String pascode1 = encrypted9.base64;
    String cont1 = encrypted10.base64;
    String ipd1 = encrypted11.base64;
    String andiddd = encrypted12.base64;


    gasrechtask(useridd,numberr,opert,amnt,lat1,long1,city1,addre1,pascode1,cont1,ipd1,andiddd,keyencoded,viencoded);

  }

  Future<void> gasrechtask(String id, String num, String opt, String amnt, String lat,String long, String city,String address, String pin,String intype,String ipadd,String model,String key, String iv) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri =
      new Uri.http("api.ganeshpay.in", "/Recharge/api/data/hkhk2", {
        "rd": id,
        "n": num,
        "ok": opt,
        "amn": amnt,
        "pc": agencycode.text,
        "bu": mobile.text,
        "acno": "",
        "lt": "",
        "ip": ipadd,
        "mc":"",
        "em": "$imei",
        "offerprice": "",
        "commAmount": "",
        "Devicetoken": city,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": model,
        "City": city,
        "PostalCode": pin,
        "InternetTYPE":intype,
        "Addresss":address,
        "value1":key,
        "value2":iv,
        "billduedate":billduedate
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 12), onTimeout: (){
        setState(() {
          _isloading = false;
          final snackBar2 = SnackBar(
            backgroundColor: PrimaryColor,
            content: Container(
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Text("Request Submit Successfully. Please Check Your History.",style: TextStyle(color: TextColor,fontWeight: FontWeight.bold,fontSize: 18),textAlign: TextAlign.start)),
                  Container(
                      width: MediaQuery.of(context).size.width,
                      color: SecondaryColor,
                      child: FlatButton(
                          onPressed: (){

                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Rechargehistory()));

                          }, child: Text("History",style: TextStyle(color: TextColor),)))
                ],
              ),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      });

      print(response);
      if(response.statusCode==500){
        CoolAlert.show(context: context, type: CoolAlertType.error,
          text: "Internal server Error"
        );
      }

      if (response.statusCode == 200) {
        _isloading = false;
        var data = json.decode(response.body);
        var status = data["Response"];
        var msz = data["Message"];

        if(status == "Success"){
          setState((){
            agencycode.clear();
            mobile.clear();
            gasamount.clear();
          });

          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.success,
            text: msz,
            title: status,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );

        }else{
          setState((){
            agencycode.clear();
            mobile.clear();

          });

          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.6),
            context: context,
            type: CoolAlertType.error,
            text: msz,
            title: status,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.red,
            onConfirmBtnTap: (){
              Navigator.of(context).pop();
            },
          );
        }



      } else if (response.statusCode==401){
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      }else{
        _isloading=false;
        throw Exception('Failed to load themes');
      }


    }catch(e){

    }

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

  Future<void> viewbill(String billnum, String optcode, String acno) async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var uri = new Uri.http("api.ganeshpay.in", "/Recharge/api/data/viewbill", {
      "billnumber": billnum,
      "Operator": optcode,
      "billunit": acno,
      "ProcessingCycle": "",
      "acno": "",
      "lt": "",
      "ViewBill": "Y",

    });
    final http.Response response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 30), onTimeout: (){
      setState(() {
        loader = false;
        connectionerror = true;
      });

    });;

    print(response);

    if (response.statusCode == 200) {

      var data = json.decode(response.body);
      var resp = data["ADDINFO"];
      String status = resp["IsSuccess"].toString();
      msz = resp["Message"];

      if(status.contains("true")){

        var billinfo = resp["BillInfo"];

        billamnt = billinfo["billAmount"];
        billduedate = billinfo["billDueDate"];
        customername = billinfo["customerName"];

        setState(() {
          connectionerror = false;
          loader = false;
          _isloading3 = false;
          customername;
          btndisable = true;
          gasamount.text = billamnt;
          gasnodatalay = false;
          gascustominfolay1 = true;
        });

      }else{


        setState(() {
          connectionerror = false;
          _isloading3 = false;
          loader = false;
          msz;
          gasnodatalay = true;
          gascustominfolay1 = false;
        });

      }
    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load data from internet');
    }
  }


  Position _currentPosition;

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  //  /operatorlist("LPG Gas");
   // statelist();
    getCurrentLocation();
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            centerTitle: true,
            title: Text("Bharat Gas"),
            flexibleSpace: Container(color: PrimaryColor,),
            ),
          body: SingleChildScrollView(
            child: Column(
              children :[
                SizedBox(height: 150,
                child: Center(child: Image.asset("assets/pngImages/BBPS.png",height: 50,)),),
                Container(
                  child: InputTextField(
                    controller: agencycode,
                    maxLength: maxlength,
                    keyBordType: TextInputType.number,
                    label: "Agency Code",
                    obscureText: false,
                    iButton: Visibility(
                      visible: textButton1,
                      child: SizedBox(
                          height: 10,
                          width: 75,
                          child: Container(
                              margin: EdgeInsets.only(
                                  top: 10, left: 10, right: 10, bottom: 10),
                              /* color: SecondaryColor,*/
                              child: TextButton(
                                style: ButtonStyle(
                                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                      side: BorderSide(color: SecondaryColor),

                                    ),
                                  ),
                                  padding: MaterialStateProperty.all(EdgeInsets.zero),
                                  backgroundColor:MaterialStateProperty.all(SecondaryColor) ,
                                ),
                                child: Text(getTranslated(context, 'Info'),style: TextStyle(color: TextColor),),
                                onPressed: () {


                                  setState(() {
                                    FocusScopeNode currentFocus = FocusScope.of(context);
                                    currentFocus.unfocus();
                                    loader = true;
                                    gascustominfolay1 = false;
                                    gasnodatalay = false;

                                  });
                                  viewbill(agencycode.text,gascode,agencycode.text);
                                },
                              ))
                      ),
                    ),
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value){

/*
                      if(value.length > 4){

                        setState(() {
                          textButton1 = false;
                        });
                      }else if(value.length == 0){

                        setState(() {
                          textButton1 = false;
                        });

                      }
*/

                    },

                  ),
                ),
         /*   InputTextField(
                //  key: _formKey,

                  controller: agencycode ,
                  keyBordType: TextInputType.number,
                  label: 'Agency Code',
                  obscureText: false,
                  labelStyle: TextStyle(
                    color: PrimaryColor,
                  ),
                  borderSide: BorderSide(width: 2, style: BorderStyle.solid),

                  *//*   onChange: (value){
                              _formKey.currentState?.validate();
                            },*//*
                  onChange: (String value) {

                    if(mobile.text.length<10){
                      setState((){
                        mobilevalid= true;
                        movalid11 =false;
                      }
                      );
                      // MotionToast.info(description: Text("jkjjjj")).show(context);


                    }else if(mobile.text.length==10){
                      setState((){
                        mobilevalid = false;
                        movalid11 =false;
                        // entamt =true;
                      });
                    }else if(mobile.text.length>10){
                      setState((){
                        movalid11 = true;
                        // entamt = false;
                        //  mobilevalid= true;
                      });
                    }
                  }
              ),*/




                Container(
                  child: InputTextField(
                    controller: gasconsumernumber,
                    maxLength: maxlength,
                    checkenable: numberenable,
                    keyBordType: keytyp,
                    label: "Consumer Id",
                    obscureText: false,
                    iButton: Visibility(
                      visible: textButton1,
                      child: SizedBox(
                          height: 10,
                          width: 75,
                          child: Container(
                              margin: EdgeInsets.only(
                                  top: 10, left: 10, right: 10, bottom: 10),
                              /* color: SecondaryColor,*/
                              child: TextButton(
                                style: ButtonStyle(
                                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                      side: BorderSide(color: SecondaryColor),

                                    ),
                                  ),
                                  padding: MaterialStateProperty.all(EdgeInsets.zero),
                                  backgroundColor:MaterialStateProperty.all(SecondaryColor) ,
                                ),
                                child: Text(getTranslated(context, 'Info'),style: TextStyle(color: TextColor),),
                                onPressed: () {


                                  setState(() {
                                    FocusScopeNode currentFocus = FocusScope.of(context);
                                    currentFocus.unfocus();
                                    loader = true;
                                    gascustominfolay1 = false;
                                    gasnodatalay = false;

                                  });
                                  viewbill(gasconsumernumber.text,gascode,agencycode.text);
                                },
                              ))
                      ),
                    ),
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value){

                      /* if(value.length >0){
                              distrib =true;
                            }*/

                      if(value.length > 4){

                        setState(() {

                          textButton1 = true;
                        });
                      }else if(value.length == 0){

                        setState(() {
                          textButton1 = false;
                        });

                      }

                    },

                  ),
                ),
                Container(
                  child: InputTextField(
                    //  key: _formKey,

                      controller: mobile ,
                      keyBordType: TextInputType.number,
                      label: getTranslated(context, 'Enter Mobile No'),
                      obscureText: false,
                      labelStyle: TextStyle(
                        color: PrimaryColor,
                      ),
                      borderSide: BorderSide(width: 2, style: BorderStyle.solid),

                      /*   onChange: (value){
                              _formKey.currentState?.validate();
                            },*/
                      onChange: (String value) {

                        if(mobile.text.length<10){
                          setState((){
                            mobilevalid= true;
                            movalid11 =false;
                          }
                          );
                          // MotionToast.info(description: Text("jkjjjj")).show(context);


                        }else if(mobile.text.length==10){
                          setState((){
                            mobilevalid = false;
                            movalid11 =false;
                            // entamt =true;
                          });
                        }else if(mobile.text.length>10){
                          setState((){
                            movalid11 = true;
                            // entamt = false;
                            //  mobilevalid= true;
                          });
                        }
                      }
                  ),
                ),
                Row(
                  children: [
                    Visibility(
                        visible: mobilevalid,
                        child: Row(
                          children: [
                            SizedBox(width: 7,),
                            Icon(Icons.info,color: Colors.red,size: 15,),  SizedBox(width: 7,),
                            Text("Please enter 10 digit Mobile number",style: TextStyle(color: Colors.red,fontSize: 10),),

                          ],
                        )),
                    Visibility(visible: movalid11,
                      child: Row(
                        children: [
                          SizedBox(width: 7,),
                          Icon(Icons.info,color: Colors.red,size: 15,),  SizedBox(width: 7,),
                          Text("Please enter Mobile number under 10 digit",style: TextStyle(color: Colors.red,fontSize: 10),),
                        ],
                      ),
                    )
                  ],
                ),
                Container(
                  child: InputTextField(

                    controller: gasamount ,
                    keyBordType: TextInputType.number,
                    label: getTranslated(context, 'Enter Amount'),
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value){

                      if(value.length > 0){

                        setState(() {
                          btndisable = true;
                        });
                      }else if(value.length == 0){

                        setState(() {
                          btndisable = false;
                        });

                      }

                    },
                  ),
                ),
                MainButtonSecodn(
                    onPressed:() async{
                      if(gasopt==""){
                        MotionToast.error(
                            title:  Text("Error"),
                            description:  Text("")
                        ).show(context);

                      }else
                      if(agencyhint ==""){
                        MotionToast.error(
                            title:  Text("Error"),
                            description:  Text("Please Select your gas agency.")
                        ).show(context);

                      }else  if(mobile.text== ""){
                        var i  = mobile.text.length;
                        if(mobile.text.length<10){
                          MotionToast.error(
                              title:  Text("Error"),
                              description:  Text("Please enter 10 digit mobile no")
                          ).show(context);
                        }else {
                          MotionToast.error(
                              title:  Text("Error"),
                              description:  Text("Please enter Mobile no")
                          ).show(context);

                        }

                        MotionToast.error(
                            title:  Text("Error"),
                            description:  Text("Please enter Mobile no")
                        ).show(context);

                      }else if(gasamount.text==""){
                        MotionToast.error(
                            title:  Text("Error"),
                            description:  Text("Please enter amount.")
                        ).show(context);

                      }else{
                        showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (BuildContext
                            context) {
                              return CustomDialogWidget(
                                buttonText: getTranslated(context, 'Pay Now'),
                                description: "Agency No",
                                description0:  agencycode.text,
                                description1: getTranslated(context, 'Operator Name'),
                                description01: "Bharat Gas" ,textStyle: TextStyle(fontSize: 32.0,fontWeight: FontWeight.w800),
                                //description3: "Mobile No",
                                //description03: mobilenumber.text,
                                description2:getTranslated(context, 'Recharge Amount'),
                                description02: gasamount.text,
                                title:
                                getTranslated(context, 'Please Verify Below Details'),
                                icon: Icons.help,
                                buttonText1:getTranslated(context, 'Cancel'),
                                buttonColor1: PrimaryColor,
                                buttonColor: SecondaryColor,
                                onpress2: (){

                                  Navigator.of(context).pop();
                                  gasrechdetails(agencycode.text,gascode,gasamount.text,lat,long,city,address,postcode,netname,ipadd,androidid);
                                },
                                onpress: (){

                                  setState(() {

                                    _isloading = false;
                                  });

                                  Navigator.of(context).pop();
                                },


                              );
                            });
                      }
                      setState(() {


                        //_isloading = true;
                      });

                      final prefs = await SharedPreferences.getInstance();

                      var dd= IpHelper().getCurrentLocation();
                      var hu= IpHelper().getconnectivity();
                      var hdddu= IpHelper().getLocalIpAddress();

                      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                      modelname = androidDeviceInfo.model;
                      androidid = androidDeviceInfo.androidId;
                      imei = androidDeviceInfo.androidId;


                      netname = prefs.getString('conntype');
                      ipadd = prefs.getString('ipaddress');

                      if(_currentPosition == null){

                        setState(() {
                          lat = "null";
                          long = "null";
                          city = "null";
                          address = "null";
                          postcode = "null";
                        });

                      }



                    },
                    /* onPressed:() async{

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
                              imei = androidDeviceInfo.androidId;


                              netname = prefs.getString('conntype');
                              ipadd = prefs.getString('ipaddress');

                              if(_currentPosition == null){

                                setState(() {
                                  lat = "null";
                                  long = "null";
                                  city = "null";
                                  address = "null";
                                  postcode = "null";
                                });

                              }


                              showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (BuildContext
                                  context) {
                                    return CustomDialogWidget(
                                      buttonText: getTranslated(context, 'Pay Now'),
                                      description: firsttexthint,
                                      description0: gasconsumernumber.text ,
                                      description1: getTranslated(context, 'Operator Name'),
                                      description01: gasopt ,textStyle: TextStyle(fontSize: 32.0,fontWeight: FontWeight.w800),
                                      description2:getTranslated(context, 'Recharge Amount'),
                                      description02: gasamount.text,
                                      title:
                                      getTranslated(context, 'Please Verify Below Details'),
                                      icon: Icons.help,
                                      buttonText1:getTranslated(context, 'Cancel'),
                                      buttonColor1: PrimaryColor,
                                      buttonColor: SecondaryColor,
                                      onpress2: (){

                                        Navigator.of(context).pop();
                                        gasrechdetails(gasconsumernumber.text,gascode,gasamount.text,lat,long,city,address,postcode,netname,ipadd,androidid);
                                      },
                                      onpress: (){

                                        setState(() {

                                          _isloading = false;
                                        });

                                        Navigator.of(context).pop();
                                      },


                                    );
                                  });

                            },*/
                    color: SecondaryColor,
                    btnText:Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            child: _isloading ? Center(child: SizedBox(
                              height: 20,
                              child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                            ),) : Text(getTranslated(context, 'Pay'),style: TextStyle(color: TextColor),textAlign: TextAlign.center,)
                        ),
                      ],
                    )
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
