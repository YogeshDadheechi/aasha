import 'dart:convert';

import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upi_india/upi_india.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;


class Upimainpage extends StatefulWidget {
  Upimainpage({Key key, this.upiid, this.minamnt, this.maxamnt}) : super(key: key);
  final String upiid,minamnt,maxamnt;
  @override
  _UpimainpageState createState() => _UpimainpageState();
}

class _UpimainpageState extends State<Upimainpage> {

  final _amountController = TextEditingController();
  bool visible = false;
  double amount;
  var uniqid;
  bool _validate = false;
  Future<UpiResponse> _transaction;
  UpiIndia _upiIndia = UpiIndia();
  List<UpiApp> apps;
  String netname, ipadd, modelname, androidid, lat, long, city, address, postcode,status,_message;
  Position _currentPosition;
  String _currentAddress = "";

  TextStyle header = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  TextStyle value = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );

  @override
  void initState() {
    _upiIndia.getAllUpiApps(mandatoryTransactionId: false).then((value) {
      setState(() {
        apps = value;
      });
    }).catchError((e) {
      apps = [];
    });
    super.initState();
    getCurrentLocation();
  }

  Future<void> upitxn(String trnsid, String amnt, String ipadd, String lat,String long, String model, String city, String pin,String intype,String address,var key, var iv) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri = new Uri.http("api.vastwebindia.com", "/UPI/api/data/UPI_Insert_TXN", {
        "amount": amnt,
        "refid":trnsid,
        "Devicetoken": model,
        "ip": ipadd,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": model,
        "City": city,
        "PostalCode": pin,
        "InternetTYPE":intype,
        "Addresss":address,
        "value1":key,
        "value2":iv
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
            content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

        });
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var status = data["Status"];
        var msz = data["Message"];

        if(status == true){

          setState(() {
            visible = true;
          });


        } else{

          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }



      } else {
        throw Exception('Failed');
      }


    }catch(e){

      print(e);
    }

  }

  Future<void> updateresponse(String refid, String status, String bankrrn) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri = new Uri.http("api.vastwebindia.com", "/UPI/api/data/UPI_Update_TXN", {
        "refid": refid,
        "status":status,
        "bankrrn": bankrrn,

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
            content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

        });
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);


      } else {
        throw Exception('Failed');
      }


    }catch(e){

      print(e);
    }

  }


  Future<UpiResponse> initiateTransaction(UpiApp app, double payamount) async {
    return _upiIndia.startTransaction(
      app: app,
      receiverUpiId: widget.upiid,
      receiverName: '',
      transactionRefId: uniqid,
      transactionNote: 'upi transaction',
      amount: payamount,
    );
  }

  Widget displayUpiApps() {
    if (apps == null)
      return Center(child: CircularProgressIndicator());
    else if (apps.length == 0)
      return Center(
        child: Text(
          getTranslated(context, 'No App Found'),
          style: header,
        ),
      );
    else
      return Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Wrap(
            children: apps.map<Widget>((UpiApp app) {
              return Visibility(
                  visible: visible,
                  child: GestureDetector(
                    onTap: () {
                      _transaction = initiateTransaction(app,amount);
                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.memory(
                            app.icon,
                            height: 60,
                            width: 60,
                          ),
                          Text(app.name),
                        ],
                      ),
                    ),
                  ));
            }).toList(),
          ),
        ),
      );
  }

  String _upiErrorHandler(error) {
    switch (error) {
      case UpiIndiaAppNotInstalledException:
        return 'Requested app not installed on device';
      case UpiIndiaUserCancelledException:
        return 'You cancelled the transaction';
      case UpiIndiaNullResponseException:
        return 'Requested app didn\'t return any response';
      case UpiIndiaInvalidParametersException:
        return 'Requested app cannot handle the transaction';
      default:
        return 'An Unknown error has occurred';
    }
  }

  void _checkTxnStatus(String status) {
    switch (status) {
      case UpiPaymentStatus.SUCCESS:
        print('Transaction Successful');
        break;
      case UpiPaymentStatus.SUBMITTED:
        print('Transaction Submitted');
        break;
      case UpiPaymentStatus.FAILURE:
        print('Transaction Failed');
        break;
      default:
        print('Received an Unknown transaction status');
    }
  }

  Widget displayTransactionData(title, body) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$title: ", style: header),
          Flexible(
              child: Text(
                body,
                style: value,
              )),
        ],
      ),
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
          svgImage: 'assets/pngImages/BBPS.png',
          topText:getTranslated(context, 'Selected Info'),
          selectedItemName:getTranslated(context, 'UPI'),
        ),
        body: Column(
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
                                color: Colors.white,
                              ),
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          child: Image.asset('assets/pngImages/UPI.png',width: 60,),
                        ),
                        SizedBox(height: 8,),
                        Text(getTranslated(context, 'UPI'),style: TextStyle(color: Colors.white,fontSize: 18,),)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              child: InputTextField(
                label:getTranslated(context, 'Enter Amount'),
                errorText:  _validate ? '' : null,
                inputFormatter: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                controller: _amountController,
                obscureText: false,
                keyBordType: TextInputType.number,
                labelStyle: TextStyle(
                  color: PrimaryColor,
                ),
                onChange: (String val){

                },
              ),
            ),
            MainButtonSecodn(
              color: SecondaryColor,
              onPressed: ()async{

                if(_amountController.text == "" || _amountController.text == "0"){

                  setState(() {
                    _validate = true;
                  });

                }else{

                  amount = double.parse(_amountController.text);
                  double min = double.parse(widget.minamnt);
                  double maxx = double.parse(widget.maxamnt);

                 if(amount >= min && amount <= maxx){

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
                   
                   upitransaction(uniqid, _amountController.text, ipadd, lat, long, modelname, city, postcode, netname, address);

                 }else{

                   ScaffoldMessenger.of(context).showSnackBar(snackBar);

                 }

                }

              },
              btnText: Text(getTranslated(context, 'Pay'),style: TextStyle(color: Colors.white),),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: displayUpiApps(),
            ),
            Expanded(
              child: FutureBuilder(
                future: _transaction,
                builder: (BuildContext context, AsyncSnapshot<UpiResponse> snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          _upiErrorHandler(snapshot.error.runtimeType),
                          style: header,
                        ), // Print's text message on screen
                      );
                    }

                    // If we have data then definitely we will have UpiResponse.
                    // It cannot be null
                    UpiResponse _upiResponse = snapshot.data;

                    // Data in UpiResponse can be null. Check before printing
                    String txnId = _upiResponse.transactionId ?? 'N/A';
                    String resCode = _upiResponse.responseCode ?? 'N/A';
                    String txnRef = _upiResponse.transactionRefId ?? 'N/A';
                    String status = _upiResponse.status ?? 'N/A';
                    String approvalRef = _upiResponse.approvalRefNo ?? 'N/A';
                    _checkTxnStatus(status);

                    updateresponse(txnRef, status, approvalRef);

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          displayTransactionData('Transaction Id', txnId),
                          displayTransactionData('Response Code', resCode),
                          displayTransactionData('Reference Id', txnRef),
                          displayTransactionData('Status', status.toUpperCase()),
                          displayTransactionData('Approval No', approvalRef),
                        ],
                      ),
                    );



                  } else
                    return Center(
                      child: Text(''),
                    );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  void upitransaction(String trnsid, String amnt, String ipadd, String lat,String long, String model, String city, String pin,String intype,String address) async{

    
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

    final encrypted1 =encrypter.encrypt(trnsid, iv: iv);
    final encrypted2 =encrypter.encrypt(ipadd, iv: iv);
    final encrypted4 =encrypter.encrypt(lat, iv: iv);
    final encrypted5 =encrypter.encrypt(long, iv: iv);
    final encrypted6 =encrypter.encrypt(model, iv: iv);
    final encrypted7 =encrypter.encrypt(city, iv: iv);
    final encrypted8 =encrypter.encrypt(pin, iv: iv);
    final encrypted9 =encrypter.encrypt(intype, iv: iv);
    final encrypted10 =encrypter.encrypt(address, iv: iv);



    String trnstpee = encrypted1.base64;
    String ipadde = encrypted2.base64;
    String latt = encrypted4.base64;
    String longg = encrypted5.base64;
    String modell = encrypted6.base64;
    String city1 = encrypted7.base64;
    String pinn = encrypted8.base64;
    String inttypee = encrypted9.base64;
    String addrsss = encrypted10.base64;


    upitxn(trnstpee, amnt, ipadde, latt, longg, modell, city1, pinn, inttypee, addrsss, keyencoded, viencoded);
  }


  getCurrentLocation() {
    Geolocator
        .getCurrentPosition(desiredAccuracy: LocationAccuracy.best)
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
}