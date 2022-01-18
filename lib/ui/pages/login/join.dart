import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/app_logo.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/IntroSliderPages/AppSignUpButton.dart';
import 'package:myapp/IntroSliderPages/IntroSlider.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/data/localSecureStorage/flutterStorageHelper.dart';
import 'package:myapp/networkConfig/ApiBaseHelper.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/login/OtpTest.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:encrypt/encrypt.dart' as encrypt;


class JoinPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => new _State();
}

class _State extends State<JoinPage> with SingleTickerProviderStateMixin{

  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController repasswordController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController refcodeController = TextEditingController();
  TextEditingController compnameController = TextEditingController();

  static const platform = const MethodChannel('com.aasha/credoPay');

  bool valuefirst = false;
  bool valuesecond = false;
  bool _isVisible = false;
  List statename = [];
  bool disbtn = false;
  String stname = "";
  List statesList;
  List districtlist;
  String aadharstate,aadhardis;

  var status, msz;

  bool righttikvisi = false;

  Future<void> statelist() async {

    String token = "";

    var url = new Uri.http("api.vastwebindia.com", "/Common/api/data/statelist");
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

      for(var i = 0; i<dataa.length;i++){

        var stsname = dataa[i]["State Name"];

        if(stsname == aadharstate){

        setState(() {
          stateid = dataa[i]["Sate Id"];
        });

          distrilist(stateid.toString());

        }

      }

      setState(() {
        statesList = dataa;
      });


    } else {
      throw Exception('Failed');
    }
  }

  Future<void> distrilist(String code) async {
    String token = "";
    var url1 =
        new Uri.http("api.vastwebindia.com", "/Common/api/data/districtList", {
      "stateid": code,
    });
    final http.Response response = await http.get(
      url1,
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

      for(var i = 0; i<dataa.length;i++){

        var disname = dataa[i]["Dist Name"];

        if(disname == aadhardis){

          setState(() {
            distid = dataa[i]["Dist Id"];
          });


        }

      }

      setState(() {
        districtlist = dataa;
        disbtn = true;
      });
    } else {
      throw Exception('Failed');
    }
  }
  // ignore: non_constant_identifier_names
  Future<void> Registeruser(String name, String number, String email, String state, String dis, String pincode, String pass, String key, String vi, String usercmp) async {
    var url = new Uri.http("api.vastwebindia.com", "/api/Account/Register");
    Map map = {
      "Email": email,
      "Password": pass,
      "phone": number,
      "DealerId": "",
      "Name": name,
      "state": state,
      "distict": dis,
      "PIN": "1234",
      "PinCode": pincode,
      "ReferralCode": refcodeController.text,
      "CompanyName": usercmp,
      "valuess1": key,
      "valuesss2": vi
    };

    String body = json.encode(map);

    http.Response response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    print(response);



    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      status = dataa["Response"];
      msz = dataa["Message"];

      if (status == "Success") {
        _isloading = false;
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText:getTranslated(context, 'ok'),
                color: Colors.green,
                description: msz,
                title: status,
                icon: Icons.check_circle,
                onpress: () {
                  _executeLogin(emailController.text, passwordController.text, context);
                  Navigator.of(context).pop();
                },
              );
            });
      } else {
        setState(() {
          _isloading = false;
        });

        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText:getTranslated(context, 'ok'),
                color: Colors.red,
                description: msz,
                title: getTranslated(context, 'Warning'),
                icon: Icons.cancel,
                onpress: () {
                  Navigator.of(context).pop();
                },
              );
            });
      }
    } else {
      throw Exception('Failed');
    }
  }

  Future<void> _executeLogin(String username, String password, BuildContext ctx) async {
    Map body = {
      'UserName': username,
      'Password': password,
      'grant_type': 'password'
    };
    try {
      final Map response = await ApiBaseHelper().post('/token', {}, body);
      var flutterStorage = FlutterStorageHelper();
      flutterStorage.addNewItem('accessToken', response['access_token']);
      flutterStorage.addNewItem('userId', response['userId']);
      flutterStorage.addNewItem('role', response['role']);

      verifyusers();
    } catch (e) {
      print(e);
      _isloading = false;
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return CustomDialog(
              buttonText:getTranslated(context, 'ok'),
              color: Colors.red,
              description: "Service Error",
              title: getTranslated(context, 'Warning'),
              icon: Icons.cancel,
              onpress: () {
                Navigator.of(context).pop();
              },
            );
          });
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

  Future<void> responsefromaaadharscan() async {
    String response = "";
    try {
      final result = await platform.invokeMethod('aadhar');

      setState(() {
        nameController.text = result['1'].toString();
        state = result['2'].toString();
        district = result['3'].toString();
        pincodeController.text = result['4'].toString();
        aadharstate = state;
        aadhardis = district;
        righttikvisi = true;

        setState(() {
          statelist();
        });


      });

    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }



  }

  /*Future<void> checkpannumr(String pannum) async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var uri = new Uri.http("api.vastwebindia.com", "/Common/api/data/PancardCardValidationCheck", {
      "pannumber": pannum,
    });
    final http.Response response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 12), onTimeout: (){

    });

    print(response);

    if (response.statusCode == 200) {

      var data = json.decode(response.body);
      var status = data["status"];

      if(status == true){



      }else{

        setState(() {
          _isloading = false;
        });

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Invalid Pan Card Number" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      }


    } else {


      throw Exception('Failed to load data from internet');
    }
  }
*/
  void showToast() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();

  void statedialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee) {
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10, right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color: PrimaryColor,
                        padding: EdgeInsets.only(
                          top: 8,
                        ),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8, left: 8, right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                getTranslated(context, 'Select Your State'),
                                style: TextStyle(
                                    color: TextColor, fontSize: 20),
                                textAlign: TextAlign.center,
                              ),
                              CloseButton(color: SecondaryColor,)
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            top: 8, bottom: 8, left: 10, right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {});
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText:getTranslated(context, 'Search'),
                            hintText:getTranslated(context, 'Search'),
                            labelStyle: TextStyle(color: TextColor),
                            hintStyle: TextStyle(color: TextColor),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon: Icon(
                              Icons.search,
                              color: TextColor,
                            ),
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                            focusedBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                          ),
                          style: TextStyle(color: TextColor, fontSize: 20),
                          cursorColor: TextColor,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(
                    // Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: statesList.length,
                          itemBuilder: (context, index) {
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
                                            overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            shadowColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              state = statesList[index]
                                                  ["State Name"];
                                            });
                                            stateid = statesList[index]["Sate Id"];
                                            String stid = stateid.toString();
                                            distrilist(stid);
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              statesList[index]["State Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else if (statesList[index]["State Name"]
                                .toLowerCase()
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
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              state = statesList[index]
                                                  ["State Name"];
                                            });
                                            stateid =
                                                statesList[index]["Sate Id"];
                                            String stid = stateid.toString();
                                            distrilist(stid);

                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              statesList[index]["State Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    )),
              ),
            );
          });
        });
  }

  void districtdialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee) {
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10, right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color: PrimaryColor,
                        padding: EdgeInsets.only(
                          top: 8,
                        ),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8, left: 8, right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Select Your district",
                                style: TextStyle(
                                  color: TextColor,
                                  fontSize: 18,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              CloseButton(color: SecondaryColor,)
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            top: 8, bottom: 8, left: 10, right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {});
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText:"Search",
                            hintText:"Search",
                            labelStyle: TextStyle(color: TextColor),
                            hintStyle: TextStyle(color: TextColor),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon: Icon(
                              Icons.search,
                              color: TextColor,
                            ),
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                            focusedBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                    BorderSide(width: 1, color: TextColor)),
                          ),
                          style: TextStyle(
                            color: TextColor,
                            fontSize: 18,
                          ),
                          cursorColor: TextColor,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(
                    // Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: districtlist.length,
                          itemBuilder: (context, index) {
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
                                            overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            shadowColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.transparent),
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              district = districtlist[index]
                                                  ["Dist Name"];
                                              distid = districtlist[index]
                                                  ["Dist Id"];
                                              Navigator.of(context).pop();
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              districtlist[index]["Dist Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else if (districtlist[index]["Dist Name"]
                                .toLowerCase()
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
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              district = districtlist[index]
                                                  ["Dist Name"];
                                              distid = districtlist[index]
                                                  ["Dist Id"];
                                              _textController.clear();
                                              Navigator.of(context).pop();
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              districtlist[index]["Dist Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    )),
              ),
            );
          });
        });
  }

  bool _obscureText = true;
  bool _obscureText1 = true;

  String _password;
  bool _isloading = false;

  // Toggles the password show hide status
  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _toggle1() {
    setState(() {
      _obscureText1 = !_obscureText1;
    });
  }

  final _formKey = GlobalKey<FormState>();
  final _animationDuration = Duration(seconds: 1);
  Timer _timer;
  Color _color;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    statelist();
    _timer = Timer.periodic(_animationDuration, (timer) => _changeColor());
    _color = Colors.white;
  }

  Future<bool> _onbackpress() {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => IntroSlider()));
  }

  void _changeColor() {
    final newColor = _color == Colors.white ? PrimaryColor : Colors.white;
    setState(() {
      _color = newColor;
    });
  }

  bool _validate = false;
  bool _validate1 = false;
  bool _validate2 = false;
  bool _validate3 = false;
  bool _validate4 = false;
  bool _validate5 = false;
  bool _validate6 = false;
  bool _validate7 = false;
  bool _validate8 = false;
  String state = "Select State";
  String district = "Select District";
  var distid;
  var stateid;
  @override
  void dispose() {
    super.dispose();
    _timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onbackpress,
      child: Material(
        child: Scaffold(
          backgroundColor: TextColor,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width * .30,
                    decoration: BoxDecoration(color: PrimaryColor),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          child: AppLogo(),
                        ),
                        Container(
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Container(
                                width: 250,
                                child: Text(
                                  "Aasha Digital India",
                                  style: TextStyle(
                                      height: 1.5,
                                      color: TextColor,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(height: 3,),
                              Container(
                                width: 250,
                                child: Text(getTranslated(context, 'details'),
                                  style: TextStyle(
                                      color:SecondaryColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11),
                                  overflow: TextOverflow.clip,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: PrimaryColor,
                    child: Row(
                      children: [
                        Expanded(
                            child: TextButton(
                              style: ButtonStyle(
                                shape: MaterialStateProperty.all<OutlinedBorder>(
                                    RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                        side: BorderSide(color: TextColor)
                                    )
                                ),
                                backgroundColor: MaterialStateProperty.all(SecondaryColor),
                                padding: MaterialStateProperty.all(EdgeInsets.only(top: 12,bottom: 13,left: 10,right: 10))
                              ),
                              onPressed: (){
                                responsefromaaadharscan();
                              },
                              child: Container(
                                child: Stack(
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.qr_code_sharp,color: TextColor,size: 28,),
                                        SizedBox(width: 5,),
                                        Row(
                                          children: [
                                            AnimatedContainer(
                                                duration: _animationDuration,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      padding: EdgeInsets.only(left: 5,right: 5,top: 1,bottom: 1),
                                                      decoration: BoxDecoration(
                                                          color: TextColor,
                                                          shape: BoxShape.rectangle,
                                                          borderRadius: BorderRadius.circular(5)
                                                      ),
                                                      child: Text(getTranslated(context, 'Click Here'),style: TextStyle(fontSize: 8,color: SecondaryColor),),
                                                    ),
                                                    Container(
                                                      width: MediaQuery.of(context).size.width/1.2,
                                                        margin: EdgeInsets.only(top: 3),
                                                        child: Text(getTranslated(context, 'aadhaarscan'),style: TextStyle(color: _color),overflow: TextOverflow.ellipsis,)),
                                                  ],
                                                )),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Positioned(
                                      top: 0,
                                      left: 30,
                                        child: Container(
                                          padding: EdgeInsets.only(left: 5,right: 5,top: 1,bottom: 1),
                                      decoration: BoxDecoration(
                                        color: TextColor,
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(5)
                                      ),
                                      child: Text(getTranslated(context, 'Click Here'),style: TextStyle(fontSize: 8,color: SecondaryColor),),
                                    ))
                                  ],
                                ),
                              ),
                            )
                        )
                      ],
                    )
                  ),
                  Container(
                    child: Form(
                      autovalidateMode: AutovalidateMode.always,
                      key: _formKey,
                      child: Column(
                        children: [
                          SignInInput(
                            keyBordType: TextInputType.text,
                            controller: nameController,
                            sideicon: Visibility(
                              visible: righttikvisi,
                              child: Icon(Icons.check_circle,color: Colors.green,),
                            ),
                            labelName:getTranslated(context, 'User Name'),
                            errorText: _validate ? '' : null,
                          ),
                          SignInInput(
                            keyBordType: TextInputType.number,
                            controller: numberController,
                            labelName:getTranslated(context, 'Mobile No'),
                            errorText: _validate1 ? '' : null,
                          ),
                          SignInInput(
                            keyBordType: TextInputType.emailAddress,
                            controller: emailController,
                            labelName:getTranslated(context, 'Email'),
                            errorText: _validate2 ? '' : null,
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(top: 10, left: 10, right: 10),
                            child: OutlineButton(
                              onPressed: statedialog,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              splashColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              clipBehavior: Clip.none,
                              autofocus: false,
                              disabledBorderColor: PrimaryColor,
                              color: Colors.transparent,
                              highlightColor: Colors.transparent,
                              highlightedBorderColor: PrimaryColor,
                              focusColor: PrimaryColor,
                              padding: EdgeInsets.only(
                                  top: 16, bottom: 16, left: 10, right: 10),
                              borderSide:
                                  BorderSide(width: 1, color: PrimaryColor),
                              child: Container(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        state,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        softWrap: true,
                                        style: TextStyle(
                                          color: PrimaryColor,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 20,
                                      child: Visibility(
                                        visible: righttikvisi,
                                        child: Icon(Icons.check_circle,color: Colors.green,),
                                        replacement: Icon(
                                          Icons.arrow_drop_down,
                                          color: PrimaryColor,
                                        ),
                                      ),

                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(top: 18, left: 10, right: 10,bottom: 8),
                            child: Column(
                              children: [
                                OutlineButton(
                                  onPressed: districtdialog,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  splashColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  clipBehavior: Clip.none,
                                  autofocus: false,
                                  disabledBorderColor: PrimaryColor,
                                  color: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  highlightedBorderColor: PrimaryColor,
                                  focusColor: PrimaryColor,
                                  padding: EdgeInsets.only(
                                      top: 16, bottom: 16, left: 10, right: 10),
                                  borderSide:
                                      BorderSide(width: 1, color: PrimaryColor),
                                  child: Container(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            district,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            softWrap: true,
                                            style: TextStyle(
                                              color: PrimaryColor,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 18,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 20,
                                          child: Visibility(
                                            visible: righttikvisi,
                                            child: Icon(Icons.check_circle,color: Colors.green,),
                                            replacement: Icon(
                                              Icons.arrow_drop_down,
                                              color: PrimaryColor,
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
                          SignInInput(
                            keyBordType: TextInputType.number,
                            controller: pincodeController,
                            labelName:getTranslated(context, 'Pin Code'),
                            sideicon: Visibility(
                              visible: righttikvisi,
                              child: Icon(Icons.check_circle,color: Colors.green,),
                            ),
                            errorText: _validate5 ? '' : null,
                          ),
                          InputTextField(
                            keyBordType: TextInputType.text,
                            controller: passwordController,
                            label:getTranslated(context, 'Password'),
                            errorText: _validate6 ? '' : null,
                            labelStyle: TextStyle(
                              color: PrimaryColor,
                            ),
                            borderSide: BorderSide(width: 5, color: PrimaryColor),
                            suffixStyle: const TextStyle(color: PrimaryColor),
                            onSaved: (val) => _password = val,
                            obscureText: _obscureText,
                          ),
                          InputTextField(
                            keyBordType: TextInputType.text,
                            controller: repasswordController,
                            label:getTranslated(context, 'Re-enter password'),
                            errorText: _validate6 ? '' : null,
                            labelStyle: TextStyle(
                              color: PrimaryColor,
                            ),
                            borderSide: BorderSide(width: 5, color: PrimaryColor),
                            iButton: IconButton(
                                onPressed: () {
                                  _toggle1();
                                },
                                icon: Icon(_obscureText1
                                    ? Icons.visibility_off
                                    : Icons.visibility,color: PrimaryColor,)),
                            suffixStyle: const TextStyle(color: PrimaryColor),
                            onSaved: (val) => _password = val,
                            obscureText: _obscureText1,
                          ),
                          SignInInput(
                            keyBordType: TextInputType.number,
                            controller: refcodeController,
                            labelName:getTranslated(context, 'Referal Code'),
                            errorText: _validate7 ? '' : null,
                          ),
                          SignInInput(
                            keyBordType: TextInputType.text,
                            controller: compnameController,
                            errorText: _validate8 ? '' : null,
                            labelName:getTranslated(context, 'Company Name'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          const Radius.circular(5.0),
                        ),
                      ),
                      child: Row(children: [
                        Expanded(
                          child: MainButtonSecodn(
                            color: SecondaryColor,
                            onPressed: () {
                              if (nameController.text == "" || nameController.text == "0") {
                                setState(() {
                                  _validate = true;
                                });
                              } else if (numberController.text == "" || numberController.text == "0") {
                                setState(() {
                                  _validate1 = true;
                                });
                              } else if (emailController.text == "" || emailController.text == "0") {
                                setState(() {
                                  _validate2 = true;
                                });
                              } else if (pincodeController.text == "" || pincodeController.text == "0") {
                                setState(() {
                                  _validate5 = true;
                                });
                              } else if (passwordController.text == "" || passwordController.text == "0" || repasswordController.text != passwordController.text) {
                                setState(() {
                                  _validate6 = true;
                                });
                              }  else if (compnameController.text == "" || compnameController.text == "0") {
                                setState(() {
                                  _validate8 = true;
                                });
                              } else {

                                setState(() {
                                  _isloading = true;
                                });

                                newuserdata(nameController.text, numberController.text, emailController.text, stateid.toString(), distid.toString(), pincodeController.text, passwordController.text, compnameController.text);
                              }
                            },
                            btnText:  _isloading
                                ? Center(
                              child: SizedBox(
                                height: 20,
                                child: LinearProgressIndicator(
                                  backgroundColor: PrimaryColor,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              ),
                            )
                                : Text(getTranslated(context, 'Request To Join Us'),
                                style: TextStyle(
                                  color: TextColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                            ),
                          ),
                        ),
                      ]
                      ),
                  ),
                  Container(
                      margin: EdgeInsets.only(left: 10, bottom: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          BackButton(
                            color: SecondaryColor,
                          ),
                          TextButtons(
                            onPressed: () {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => LoginPage()));
                            },
                            buttonText: getTranslated(context, 'Login'),
                            textButtonText:getTranslated(context, 'I have an account'),
                            textButtonStyle: TextStyle(
                              color: PrimaryColor,
                              fontSize: 14,
                            ),
                          )
                        ],
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void newuserdata(String name, String mobile, String email, String state, String dis, String pincode, String pass, String compname) async {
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
    final encrypted2 = encrypter.encrypt(mobile, iv: iv);
    final encrypted3 = encrypter.encrypt(email, iv: iv);
    final encrypted4 = encrypter.encrypt(state, iv: iv);
    final encrypted5 = encrypter.encrypt(dis, iv: iv);
    final encrypted6 = encrypter.encrypt(pincode, iv: iv);
    final encrypted7 = encrypter.encrypt(pass, iv: iv);
    final encrypted9 = encrypter.encrypt(compname, iv: iv);

    String username = encrypted1.base64;
    String mobilenum = encrypted2.base64;
    String useremail = encrypted3.base64;
    String userstate = encrypted4.base64;
    String userdis = encrypted5.base64;
    String userpin = encrypted6.base64;
    String userpass = encrypted7.base64;
    String usercmp = encrypted9.base64;

    Registeruser(username, mobilenum, useremail, userstate, userdis, pincode,
        userpass, keyencoded, viencoded, usercmp);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('_password', _password));
  }
}

class SignInInput extends StatefulWidget {
  final String labelName, errorText;
  final TextEditingController controller;
  final TextInputType keyBordType;
  final Widget sideicon;
  final int maxlng;

  const SignInInput({
    Key key,
    this.nameController,
    this.labelName,
    this.controller,
    this.errorText, this.keyBordType, this.sideicon, this.maxlng,
  }) : super(key: key);

  final TextEditingController nameController;

  @override
  _SignInInputState createState() => _SignInInputState();
}

class _SignInInputState extends State<SignInInput> {
  @override
  Widget build(BuildContext context) {
    return InputTextField(
      inputFormatter: [ FilteringTextInputFormatter.allow(RegExp("[A-Z a-z 0-9 @ .]")),],
      keyBordType:widget.keyBordType ,
      controller: widget.controller,
      maxLength: widget.maxlng,
      label: widget.labelName,
      iButton: widget.sideicon,
      labelStyle: TextStyle(
        color: PrimaryColor,
      ),
      borderSide: BorderSide(
        width: 2,
      ),
      errorText: widget.errorText,
      obscureText: false,
      onChange: (String val) {


      },
    );
  }
}
