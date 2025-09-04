//@dart = 2.9
import 'dart:convert';
import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:http/http.dart'as http;
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../../../../login/login.dart';

class CashDeposit extends StatefulWidget {
  const CashDeposit({Key key}) : super(key: key);

  @override
  _CashDepositState createState() => _CashDepositState();
}

class _CashDepositState extends State<CashDeposit> {

  List Banklist = [];

  var uuid = Uuid();

  bool _isloading = false;
  bool _validate = false;
  bool btnclick = false;
  bool otpButton = true;
  bool submitOtpButton = false;
  bool makepaymentButton = false;
  bool otpInput = false;
  bool benficiaryname = false;


  String bankhint = "Select Your Bank";
  String bankid = "";
  String bankiin = "";
  String modelname;
  String androidid;
  String lat,long;
  String fingPay= "";
  String cdPkId = "";
  String accountHoldername = "";
  String status3 = "";

  ScrollController listSlide = ScrollController();
  TextEditingController _textController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  TextEditingController reAmountController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController beneController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  TextEditingController namecontroler = TextEditingController();

  void banklistdialog(){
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
                          itemCount: Banklist.length,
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
                                              bankhint = Banklist[index]["Key"];
                                              //bankid = Banklist[index]["Value"].toString();
                                              //bankiin = Banklist[index]["iINNo"] == null ? "":Banklist[index]["iINNo"];
                                              btnclick = true;
                                              bankhint == "Paytm Bank" ? pytmshow = true : pytmshow = false;
                                            });
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["Key"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else if (Banklist[index]["Key"]
                                .toLowerCase()
                                .contains(_textController.text) || Banklist[index]["Key"]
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
                                              bankhint = Banklist[index]["Key"];
                                              //bankid = Banklist[index]["Value"].toString();
                                             // bankiin = Banklist[index]["iINNo"] == null ? "":Banklist[index]["iINNo"];
                                              btnclick = true;
                                              bankhint == "Paytm Bank" ? pytmshow = true : pytmshow = false;
                                            });
                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["Key"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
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

  Future<void> checkDeposit() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/CashDepositCheck");
    final http.Response response = await http.post(
      url,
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

      if(status== true){

        cashDepositBank();

      }


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

  Future<void> cashDepositBank() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/data/fetchCashDepositBanks");
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);



      setState(() {

        Banklist = dataa1;

      });


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

  Future<void> generateOtp(String latitude, String longitude, String mobile, String iin, String ammount ,String account, String deviceid) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/GenrateOtp",{
      "lat": latitude,
      "lon": longitude,
      "mobile": mobile,
      "iin":iin,
      "amount":ammount,
      "account":account,
      "deviceIMEI":deviceid,


    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {

      var dataa1 = json.decode(response.body);
      var status = dataa1["Status"];
      var msz = dataa1["Message"];
      fingPay = dataa1["fingpayTransactionId"];
      cdPkId = dataa1["cdPkId"].toString();


      setState(() {
        fingPay;
        cdPkId;
      });


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

  }

  Future<void> verifyOtp(String latitude, String longitude, String mobile, String iin, String ammount ,String account,String fing, String otp, String cdid , String deviceid) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Verifyotp", {
      "lat": latitude,
      "lon": longitude,
      "mobile": mobile,
      "iin": iin,
      "amount": ammount,
      "account": account,
      "fingpayTransactionId": fing,
      "otp": otp,
      "cdPkId": cdid,
      "deviceIMEI": deviceid,


    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa2 = json.decode(response.body);
      String status1 = dataa2["Status"].toString();
      var msz1 = dataa2["Message"];
      accountHoldername = dataa2["benname"];



      if (status1 == "true") {

        setState(() {
          makepaymentButton = true;
          submitOtpButton = false;
          benficiaryname = true;
        });

      } else {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: msz1,
          title: status1,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            setState(() {
            });
            Navigator.of(context).pop();
          },
        );

        setState(() {
          submitOtpButton =false;
          otpInput = false;
          otpController.clear();
          otpButton = true;
        });

      }




    }else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  Future<void> makePayment( String amount2,String lat3,String long3,String mobile3,String iin3,String account3,String fing3, String otp3,String cdpk2,String bank3,String benname3,String device3,String key1,String vi1) async  {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/CashDepositWithotp",{
      "lat": lat3,
      "lon": long3,
      "mobile": mobile3,
      "iin":iin3,
      "amount":amount2,
      "account":account3,
      "fingpayTransactionId":fing3,
      "otp":otp3,
      "cdPkId":cdpk2,
      "bankname":bank3,
      "benname":benname3,
      "deviceIMEI":device3,
      "value1":key1,
      "value2":vi1,


    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {

      setState(() {
        _isloading = false;
      });
    });

    print(response);

    if (response.statusCode == 200) {

      _isloading= false;

      var dataa3 = json.decode(response.body);
      status3 = dataa3["Status"].toString();
      var msz3 = dataa3["Message"];
      var bankRrn = dataa3["bankrrn"].toString();

      if (status3 == "0") {

        _isloading= false;

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: msz3,
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));
          },
        );

      } else {

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: msz3,
          title: status3,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            setState(() {
              _isloading = false;
            });
            Navigator.of(context).pop();
          },
        );
      }



    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      _isloading = false;
      throw Exception('Failed to load themes');
    }


  }

  Future<void> Paymentsendotp(String mobile, String amount) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/PaytmWalletGenrateOtp",{
      "mobile":mobile,
      "amount":amount
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var status = dataa1["status"];

      if(status == true){

        setState(() {
          otpInput = true;
          otpButton = false;
          submitOtpButton = true;
        });
      }else{

        var msz = dataa1["message"];
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);


      }



    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

  Future<void> Paymentsubmitotp(String otp, String mobile, String amount, String uniqid, String bankname, String name) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Verifyotp_PaytmWallet",{
      "otp":mobile,
      "mobile":mobile,
      "amount":amount,
      "referenceid":uniqid,
      "bankname":bankname,
      "benname":name,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var status = dataa1["status"];
      var msz = dataa1["message"];

      if(status == true){

        var bnkrrn = dataa1["bankrrn"];

        setState(() {
          username = name;
          trnstatus = status;
          trnbnkrrn = bnkrrn;
          userbankname = bankname;
        });

        depositeresponsedialog();

        /*CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: msz,
          title: status.toString(),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));},

        );*/

       }else{

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }



    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

  static GlobalKey previewContainer = new GlobalKey();

  String trnstatus = "";
  String trnsamount = "";
  String trnbnkrrn = "";
  String remamount = "";
  String userbankname = "";
  String username = "";

  void depositeresponsedialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return RepaintBoundary(
              key: previewContainer,
              child: Container(
                color: Colors.black.withOpacity(0.8),
                alignment: Alignment.topLeft,
                child: AlertDialog(
                  insetPadding: EdgeInsets.only(right: 10, left: 10,top: 30,bottom: 30),
                  /*insetPadding: EdgeInsets.only(right: 122, left: 0,top: 38,),*/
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
                                      width: 4,
                                    ),
                                    Text(
                                      'Cash Deposite Receipt'.toUpperCase(),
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
                    ],
                  ),
                  content: Container(
                    height: 230,
                    margin: EdgeInsets.only(left: 0, right: 0, top: 10,bottom: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0XFFe8e8e8),
                            blurRadius: .5,
                            spreadRadius: 1,
                            offset: Offset(.0, .0), // shadow direction: bottom right
                          )
                        ],
                      ),
                      child: Container(
                        color: TextColor,
                        padding: EdgeInsets.only(top: 10, bottom: 0, left: 5, right: 5),
                        child: Column(
                          children: [
                            CustomerInfo(
                              firstText:getTranslated(context, 'Bank Name'),
                              secondText: userbankname,
                            ),
                            CustomerInfo(
                              firstText:"Name",
                              secondText: username,
                            ),
                            CustomerInfo(
                              firstText:getTranslated(context, 'Transaction Status'),
                              secondText: trnstatus,
                            ),
                            CustomerInfo(
                              firstText: getTranslated(context, 'Bank RRN'),
                              secondText: trnbnkrrn,
                            ),
                            CustomerInfo(
                                firstText:getTranslated(context, 'Amount'),
                                secondText: "\u{20B9} $trnsamount"
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: ()async{

                                    /*RenderRepaintBoundary boundary = previewContainer.currentContext.findRenderObject();
                                    ui.Image image = await boundary.toImage();
                                    final directory = (await getApplicationDocumentsDirectory()).path;
                                    ByteData byteData = await image.toByteData(format: ui.ImageByteFormat.png);
                                    Uint8List pngBytes = byteData.buffer.asUint8List();
                                    print(pngBytes);
                                    File imgFile =new File('$directory/ddd.png');
                                    imgFile.writeAsBytes(pngBytes);

                                    final result = await ImageGallerySaver.saveImage(pngBytes);

                                    final

                                    final imagePicker = ImagePicker();
                                    final pickedFile = await imagePicker.getImage(
                                      source: ImageSource.gallery,
                                    );
                                    if (pickedFile != null) {
                                      setState(() {
                                        imagePaths.add(pickedFile.path);
                                      });
                                    }

                                    _onShareData(context);*/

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
                                  onTap: (){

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
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
          );
        });
  }

  bool pytmshow = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkDeposit();
    getCurrentLocation();
  }
  Position _currentPosition;

  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: CenterAppbarTitleImage(
        svgImage: 'assets/pngImages/cashDeposit.png',
        topText: getTranslated(context, 'Selected Info'),
        selectedItemName:getTranslated(context, 'Cash Deposit'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              margin: EdgeInsets.only(left: 10,right: 10,top: 10),
              child: ElevatedButton(
                onPressed:banklistdialog,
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
                      Expanded(child: Text(bankhint,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal,fontSize: 18),overflow: TextOverflow.ellipsis,)),
                      SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),

            Visibility(
              visible: pytmshow ?false : true,
              child: Container(
                child:InputTextField(
                  controller: accountController,
                  keyBordType: TextInputType.number,
                  label: getTranslated(context, 'Account No'),
                  obscureText: false,
                  labelStyle: TextStyle(
                    color: PrimaryColor,
                  ),
                  borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                  onChange: (String value) {

                  },
                ),

              ),
              replacement: Container(
                child:InputTextField(
                  controller: namecontroler,
                  keyBordType: TextInputType.text,
                  label: "Name",
                  obscureText: false,
                  labelStyle: TextStyle(
                    color: PrimaryColor,
                  ),
                  borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                  onChange: (String value) {

                  },
                ),

              ),
            ),
            Container(
              child:InputTextField(
                controller: mobileController,
                keyBordType: TextInputType.number,
                label: getTranslated(context, 'Mobile Number'),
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
                controller: amountController,
                keyBordType: TextInputType.number,
                label: getTranslated(context, 'Enter Amount'),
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
                controller: reAmountController,
                keyBordType: TextInputType.number,
                label: getTranslated(context, 'Re-Enter Amount'),
                obscureText: false,
                errorText:  _validate ? '' : null,
                labelStyle: TextStyle(
                  color: PrimaryColor,
                ),
                borderSide: BorderSide(width: 2, style: BorderStyle.solid),

              ),

            ),
            Visibility(
              visible: otpInput,
              child: Container(
                child:InputTextField(
                  controller: otpController,
                  keyBordType: TextInputType.number,
                  label: getTranslated(context, 'Enter OTP'),
                  obscureText: false,
                  labelStyle: TextStyle(
                    color: PrimaryColor,
                  ),
                  borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                  onChange: (String value){

                    if(value.length == 6){

                      setState(() {
                        btnclick = true;
                      });
                    }else{
                      setState(() {
                        btnclick = false;
                      });

                    }

                  },

                ),

              ),
            ),

            Visibility(
              visible: benficiaryname,
              child: Container(
                child:InputTextField(
                  controller: beneController,
                  checkenable:  false,
                  keyBordType: TextInputType.number,
                  label: accountHoldername,
                  hint: getTranslated(context, 'Beneficiary Name'),
                  obscureText: false,

                  labelStyle: TextStyle(
                    color: PrimaryColor,
                  ),
                  borderSide: BorderSide(width: 2, style: BorderStyle.solid),

                ),

              ),
            ),


            Visibility(
              visible: otpButton,
              child: MainButtonSecodn(
                  onPressed:btnclick == false ? null :() async {

                    String enteramnt = amountController.text;
                    String reenteramntt = reAmountController.text;

                    if(enteramnt == reenteramntt){

                      setState(() {
                        _validate = false;
                      });


                      final prefs = await SharedPreferences.getInstance();
                      var dd= IpHelper().getCurrentLocation();
                      var hu= IpHelper().getconnectivity();
                      var hdddu= IpHelper().getLocalIpAddress();

                      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                      modelname = androidDeviceInfo.model;
                      androidid = androidDeviceInfo.androidId;

                      if(bankhint == "Paytm Bank"){

                        double amount = double.parse(amountController.text);

                        if(amount < 100 || amount > 5000){



                          final snackBar = SnackBar(
                            backgroundColor: Colors.red[900],
                            content: Text('Amount Should be between \u{20B9} 100 To \u{20B9} 5000',style: TextStyle(color: Colors.yellowAccent),),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(snackBar);


                        }else{

                          Paymentsendotp(mobileController.text,amountController.text);
                        }



                      }else{

                        otpInput = true;
                        otpButton = false;
                        submitOtpButton = true;

                        generateOtp(lat,long,mobileController.text,bankiin,reAmountController.text,
                            accountController.text,androidid);

                      }



                    }else{

                      setState(() {
                        _validate = true;

                      });


                    }

                  },
                  color: SecondaryColor,
                  btnText:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child:
                          Text(getTranslated(context, 'Send Otp'),style: TextStyle(color: TextColor),textAlign: TextAlign.center,)
                      ),
                    ],
                  )
              ),
            ),

            Visibility(
              visible: submitOtpButton,
              child: MainButtonSecodn(
                  onPressed:btnclick == false ? null : () async {

                    final prefs = await SharedPreferences.getInstance();
                    var dd= IpHelper().getCurrentLocation();
                    var hu= IpHelper().getconnectivity();
                    var hdddu= IpHelper().getLocalIpAddress();

                    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                    modelname = androidDeviceInfo.model;
                    androidid = androidDeviceInfo.androidId;


                    var uniqid = uuid.v1().substring(0,16);

                    if(bankhint == "Payment Bank"){

                     Paymentsubmitotp(otpController.text, mobileController.text, amountController.text, uniqid, bankhint, namecontroler.text);

                    }else{

                      setState(() {

                        verifyOtp(lat,long,mobileController.text,bankiin,reAmountController.text,
                            accountController.text,fingPay,otpController.text,cdPkId,androidid);
                      });

                    }




                  },
                  color: SecondaryColor,
                  btnText:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child:
                          Text(getTranslated(context, 'Submit Otp'),textAlign: TextAlign.center,style: TextStyle(color: TextColor),)
                      ),
                    ],
                  )
              ),
            ),

            Visibility(
              visible: makepaymentButton,
              child: MainButtonSecodn(
                  onPressed: () async {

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

                    if(_currentPosition == null){

                      setState(() {
                        lat = "null";
                        long = "null";
                      });

                    }

                    makePaymentEncription(lat,long,mobileController.text,bankiin,
                        accountController.text,fingPay,otpController.text,bankhint,accountHoldername,androidid);

                  },
                  color: SecondaryColor,
                  btnText:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child:_isloading ? Center(child: SizedBox(
                            height: 20,
                            child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                          ),) :
                          Text(getTranslated(context, 'Make Payment'),textAlign: TextAlign.center,style: TextStyle(color: TextColor),)
                      ),
                    ],
                  )
              ),
            ),


          ],


        ),



      ),
    );


  }

  void makePaymentEncription(String lat1, String long1,String mobile1, String iin1,String account1,String fing1, String otp1,String bank,String benname, String device1) async{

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

    final encrypted1 =encrypter.encrypt(lat1, iv: iv);
    final encrypted2 =encrypter.encrypt(long1, iv: iv);
    final encrypted3 =encrypter.encrypt(mobile1, iv: iv);
    final encrypted4 =encrypter.encrypt(iin1, iv: iv);
    final encrypted5 =encrypter.encrypt(account1, iv: iv);
    final encrypted6 =encrypter.encrypt(fing1, iv: iv);
    final encrypted7 =encrypter.encrypt(otp1, iv: iv);
    final encrypted8 =encrypter.encrypt(bank, iv: iv);
    final encrypted9 =encrypter.encrypt(benname, iv: iv);
    final encrypted10 =encrypter.encrypt(device1, iv: iv);

    String amount1 = reAmountController.text;
    String cdpk1 = cdPkId;

    String lat2 = encrypted1.base64;
    String long2 = encrypted2.base64;
    String mobile2 = encrypted3.base64;
    String iin2 = encrypted4.base64;
    String account2 = encrypted5.base64;
    String fing2 = encrypted6.base64;
    String otp2 = encrypted7.base64;
    String device2 = encrypted10.base64;
    String bank2 = encrypted8.base64;
    String benname2 = encrypted9.base64;


    makePayment(amount1,lat2,long2,mobile2,iin2,account2,fing2,otp2,cdpk1,
        bank2,benname2,device2,keyencoded,viencoded);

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
      });


    } catch (e) {
      print(e);
    }
  }

}


class CustomerInfo extends StatelessWidget {
  final String firstText, secondText;
  final Widget test;

  const CustomerInfo({
    Key key,
    this.firstText,
    this.secondText, this.test,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 3, bottom: 3),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                  child: Text(firstText)),
              Expanded(
                  child: Text(secondText,
                      style: TextStyle(fontSize: 16,),
                      textAlign: TextAlign.right))
            ],
          ),
        ),
        Container(
          height: 1,

          color: PrimaryColor.withOpacity(0.1),
        )
      ],
    );
  }
}
