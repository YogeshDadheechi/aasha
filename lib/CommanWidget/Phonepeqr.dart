import 'dart:convert';
import 'dart:typed_data';
import 'dart:async';
import 'package:cool_alert/cool_alert.dart';
import 'package:custom_timer/custom_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/bharat%20gas.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ThemeColor/Color.dart';
import '../ui/pages/Languages/localization/language_constants.dart';
import '../ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPage.dart';
import '../ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPageDealerUpiId.dart';
import '../ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import '../ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import '../ui/pages/dashboard/dashboard.dart';
class PhonepayQr extends StatefulWidget {
  String amount,name;
  PhonepayQr({Key key,this.amount,this.name}) : super(key: key);

  @override
  State<PhonepayQr> createState() => _PhonepayQrState();
}

class _PhonepayQrState extends State<PhonepayQr> {
  String name,refid,otprefid,qrshow,mszz;
  Uint8List showqr, showqrr ;
  bool value=false;
  bool show=false;
  bool showback=false;
  bool value1=false;
  bool value2=false;
  bool value3=false;
  bool _isloading2=false;
  bool textButton1=true;
  bool textButton2=true;
  Timer _timerr;
  var _timer; var _seconds=120; var _limitInSeconds=0;
  void initState() {
    // TODO: implement initState
    super.initState();
    //remProfile2();
    Paytmqrgenerates();
    _startTimer();
  }
  void _startTimer() {
    // Initialize your timer here
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > _limitInSeconds) {
          _seconds--;
        } else {
          _timer?.cancel(); // Stop the timer when the limit is reached
          // Navigate to a new page after timer completion
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Dashboard()));
        }
      });
    });
  }
  void _restartTimer() {
    setState(() {
      _seconds = 120; // Reset the timer
    });
    _timer?.cancel();
    _startTimer(); // Restart the timer
  }
  @override
  void dispose() {
    super.dispose();
    // Cancel the timer when the widget is disposed
    _timer?.cancel();
    _timerr?.cancel();
  }
  Future<void> selfchkUpistatus() async {
    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/PayBYUPICHECKSTATUS");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var active = data["ActiveApi"];
      var selfupistatus = data["Status"];
      var payuMin = data["Minqr"].toString();
      var payuMax = data["Maxqr"].toString();
      print(data);
      if (selfupistatus == "Y") {
        Upistatus();
      } else {
        setState(() {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text("Not Active Self UPI" + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      }
    } else {
      throw Exception('Failed');
    }
  }
  Future<void> Upistatus() async {
    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/PayBYUPICHECKSTATUS");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["Status"];

      if (status == "Y") {
        upiuserdetails();
      } else {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(status,
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed');
    }
  }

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
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["Status"].toString();
      var msz = data["Message"];

      setState(() {
        _isloading2 = false;
      });

      if (status == "true") {
        var upiid = data["VPAID"].toString();
        var  minamnt = data["Minamount"].toString();
        var maxamnt = data["Maxamount"].toString();
        var perdaylimit = data["PerdayLimit"].toString();
        var uselimit = data["UpiUseLimit"].toString();
        var limitmessage = data["PerdayLimitmsg"].toString();
        var dealerUpiStatus = data["Dealer status"].toString();
        var  dealerUpiid = data["Dealer_VPAID"].toString();
        var dealerCapping = data["Dealer_caption"].toString();

        double perday = double.parse(perdaylimit);
        double useday = double.parse(uselimit);

        double amount = double.parse(widget.amount);
        double min = double.parse(minamnt);
        double maxx = double.parse(maxamnt);
        double cappAmount = double.parse(dealerCapping);

        if (dealerUpiStatus == "true") {
          var dealerAmmount = data["Dealer Balance"].toString();
          var dealerId = data["Dealerid"].toString();

          double dealerBal = double.parse(dealerAmmount);

          final payAmmot = (dealerBal - amount);

          if (amount <= dealerBal) {
            if (payAmmot > cappAmount) {
              if (amount >= min && amount <= maxx) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => UpipageDealerUpiId(
                          upiid: dealerUpiid,
                          minamnt: minamnt,
                          maxamnt: maxamnt,
                          amount: widget.amount,
                          dealeruserid: dealerId,
                        )));
              } else {
                final snackBar = SnackBar(
                  content: Text(
                    'For UPI Amount Shold be between \u{20B9} ${minamnt} To \u{20B9} ${maxamnt}  ',
                    style: TextStyle(color: Colors.yellowAccent),
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } else {
              final snackBar = SnackBar(
                content: Text(
                  "Dealer Capping Is Low Please Contact To Admin",
                  style: TextStyle(color: Colors.yellowAccent),
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } else {
            final snackBar = SnackBar(
              content: Text(
                "Dealer Amount Is Low Please Contact To Dealer",
                style: TextStyle(color: Colors.yellowAccent),
              ),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else {
          if (useday <= perday) {
            if (amount >= min && amount <= maxx) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => Upimainpage(
                        upiid: upiid,
                        minamnt: minamnt,
                        maxamnt: maxamnt,
                        amount: widget.amount,
                      )));
            } else {
              final snackBar = SnackBar(
                content: Text(
                  'For UPI Amount Shold be between \u{20B9} ${minamnt} To \u{20B9} ${maxamnt}  ',
                  style: TextStyle(color: Colors.yellowAccent),
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } else {
            final snackBar = SnackBar(
              content: Text(
                limitmessage.toString(),
                style: TextStyle(color: Colors.yellowAccent),
              ),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
      } else {
        final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Container(
              child: Text(
                msz + " !!",
                style: TextStyle(
                  color: Colors.yellow,
                ),
                textAlign: TextAlign.center,
              ),
            ));
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed');
    }
  }


  Future<void> Paytmqrresponse(Txnid) async {
    final Storage =  new FlutterSecureStorage();
    String Token = await Storage.read(key: "accessToken");

    var url="api.ganeshpay.in";
    var uri=new Uri.http(url,"/UPI/api/data/phonepeqrresponse",{"txnid":Txnid});
    final http.Response response= await http.post(uri,
        headers: {
          'Accept': 'Appliccation/json',
          'Authorization': 'Bearer $Token',
        }
    ).timeout(Duration(seconds: 15),onTimeout:()
    {
      setState(() {
        final snackBar2= SnackBar(  backgroundColor: Colors.red[900],
            content: Text(getTranslated(context, 'Data Not Found'),
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center));
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    }
    );

    print(response.statusCode);

    if(response.statusCode==200){
      String data = jsonDecode(response.body).toString().toUpperCase();
      var value=data;
      if(data=="NO"){
        print("Yogesh");

        /*   showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Dialog Title'),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text('This is a simple dialog.'),
                    Text('Would you like to approve of this message?'),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: Text('OK'),
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));// Close the dialog
                  },
                ),
              ],
            );
          },
        );*/

      }else if(value=="YES"){
        print("Yogesh Dadhich");
        _timerr?.cancel();
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: "Your Payment Done Succesfully",
          title: "Qr Payment",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => Dashboard()));
          },
        );

      }

    }
  }


  Future<void> Paytmqrgenerates ()  async{
    final Storage = FlutterSecureStorage();
    var a = await Storage.read(key: "accessToken");
    String token = a;
    var url= new Uri.http("api.ganeshpay.in", "/UPI/api/data/Phonepeqrgenerates",{"amount":widget.amount});
    final http.Response response = await http.post(url,headers: {
      'Accept':'Application/Json',
      'Authorization': 'Bearer $token'

    }).timeout(Duration(seconds: 15),onTimeout: (){
      setState(() {
        final snackBar2= SnackBar(  backgroundColor: Colors.red[900],
            content: Text(getTranslated(context, 'Data Not Found'),
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center));
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response.statusCode);

    if(response.statusCode==200){
      var data = jsonDecode(response.body);
      var Status=data['success'];
      var imagedata=data['image'];
      var Msz=data['message'];
      var txnid=data['txnid'];
      showqr =base64.decode(imagedata);

      var value5=data['txnid'];
      setState(() {
        showqr;
        value3=true;
      });
      //Paytmqrresponse(txnid);
      _timerr = Timer.periodic(Duration(seconds:3), (Timer timer) {
        Paytmqrresponse(txnid);
      });
    }



  }




  /* Future<void> generateQr3() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "UPINEW/api/data/VerifyQROtp",{"amount":amnt.text,"otp": otpvalue.text,"refid":refid ,"otprefid":otprefid });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        _isloading2=false;
      });
      print(data);
      var msz=data["msg"];
      qrshow=data["QR"];
      String removedString = qrshow.replaceFirst("data:image/png;base64,", "");
      // String removedSubstring = qrshow.substring(0, 22);
      showqr =base64.decode(removedString);
      value3=true;
      value1=false;

      setState((){
        showqr;
        textButton1=true;
        showback=true;
      });

      _restartTimer();
    } else {
      throw Exception('Failed to load themes');
    }
  }
  Future<void> generateQr() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPINEW/api/data/GenrateQR",{"amount":""});
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      setState(() {
        _isloading2=false;
        textButton2=true;
      });
      var data= json.decode(response.body);
      var Status = data["status"];
      mszz = data["msg"];
      refid=data["refid"];
      otprefid=data["otpRef_id"];
      if (Status == true) {
        remProfile2();
      } else {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(mszz + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        // Handle unsuccessful response here
      }

    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> generateqrradient() async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    // Include parameters in the URL
    final Uri url = Uri.http("api.ganeshpay.in",
        "UPINEW/api/data/GenrateQR", {"amount": amnt.text,
        });

    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      // Remove the 'body' parameter
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print(data);
      setState(() {
        _isloading2=false;
        textButton2=true;
      });
      var Status = data["status"];
      mszz = data["msg"];
      refid=data["refid"];
      otprefid=data["otpRef_id"];
      if (Status == true) {
        setState(() {
          refid;
          otprefid;
          value1=true;
          value=false;
        });
      }else{  final snackBar2 = SnackBar(
        backgroundColor: Colors.red[900],
        content: Text(mszz + " !!!",
            style: TextStyle(color: Colors.yellowAccent),
            textAlign: TextAlign.center),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
      // Handle successful response here
    } else {
      final snackBar2 = SnackBar(
        backgroundColor: Colors.red[900],
        content: Text(mszz + " !!!",
            style: TextStyle(color: Colors.yellowAccent),
            textAlign: TextAlign.center),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      // Handle unsuccessful response here
    }
  }*/
  TextEditingController amnt = TextEditingController();
  TextEditingController otpvalue = TextEditingController();

  /*Future<void> remProfile2() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "UPINEW/api/data/UPIQR");
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var Status=data["status"];
      var msz=data["msg"];
      name=data["name"];
      var Qrstat=data["qrstatus"];
      var qr=data["QR"];
      if(Status==true || msz=="OK" ){
        if( Qrstat != "OK"){
          if(name=="ICICI" || name=="PAYU"){
            //generateQr();
            setState(() {
              String removedString = qr.replaceFirst("data:image/png;base64,", "");
              showqrr =base64.decode(removedString);
              value2=true;
            });

          }else if(name=="RADIANT"){
            setState(() {
              value=true;
              _timer?.cancel();
            });
          }
        }else{
          if(name=="ICICI" || name=="PAY U"){
            //generateQr();
            setState(() {
              String removedString = qr.replaceFirst("data:image/png;base64,", "");
              showqrr =base64.decode(removedString);
              value2=true;
            });

          }else if(name=="RADIANT"){
            setState(() {
              value=true;
              _timer?.cancel();
            });
          }
        }

      }
      else{
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed to load themes');
    }
  }*/






  @override
  Widget build(BuildContext context) {
    return Material(
      child:
      AppBarWidget(
        title: CenterAppbarTitleImage(
          svgImage: 'assets/pngImages/qr-code.png',
          topText:"Qr",
          selectedItemName: "${widget.name} Qr Scanner",
        ),
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: 500,
          child: Column(
              children: [

                SizedBox(height: 50,),
                //Timeout(),
                value3
                    ? Column(
                  children: [
                    Container(
                      height: 400,
                      width: 300,
                      child: Image.memory(showqr),
                    ),
                    SizedBox(height: 15,),
                    Text('Timer: $_seconds seconds Remain',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),),
                  ],
                )
                    : value2
                    ? Column(
                  children: [
                    Container(
                      height: 400,
                      width: 300,
                      child: Image.memory(showqrr),
                    ),
                    SizedBox(height: 15,),
                    Text('Timer: $_seconds seconds Remain',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),),
                  ],
                )
                    : SizedBox(
                  height: 40,
                  child:
                  CircularProgressIndicator(
                    color: Colors.blueAccent,
                  ),
                ),

                //value3 ?Text('Timer: $_seconds seconds'):"",
                Visibility(
                  visible:value ,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("First Enter Your Amount",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Container(
                        height: 50,
                        width: 250,
                        child: TextFormField(
                            decoration: InputDecoration(
                                hintText: "Enter Your Amount"
                            ),
                            controller: amnt,
                            keyboardType: TextInputType.number,
                            onChanged: (String value){if (value.length > 0) {
                              setState(() {
                                textButton2 = false;
                              });
                            }}
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Visibility(
                  visible:value1 ,
                  child: Column(mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Enter Otp Here",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Container(
                        height: 50,
                        width: 250,
                        child: TextFormField(

                          controller: otpvalue,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: "Enter OTP",
                            /*    suffixIcon:TextButton(
                         style: ButtonStyle(backgroundColor:MaterialStateProperty.all(Color(0xffffff))),
                         onPressed: (){generateQr3();},
                         //child: Text("Submit",style: TextStyle(color: Colors.blueAccent)),
                       )*/),
                          onChanged: (String value){if (value.length > 3) {
                            setState(() {
                              textButton1 = false;
                            });
                          }} ,

                        ),
                      ),],
                  ),
                ),
                SizedBox(height: 10,),
                /*  value?Container(height: 45,
                  width: double.infinity,
                  margin:
                  EdgeInsets.only(top: 15, left: 15, right: 15),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.all(0),
                      backgroundColor: SecondaryColor,
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: textButton2?(){}:(){
                      setState(() {
                        _isloading2=true;
                      });
                      name==(name=="ICICI" || name=="PAY U");//generateQr():generateqrradient();
                    },
                    child: _isloading2
                        ? Center(
                      child: SizedBox(
                        height: 20,
                        child: LinearProgressIndicator(
                          backgroundColor: PrimaryColor,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(
                              Colors.white),
                        ),
                      ),
                    ):Text("Generate QR"),
                  ),
                )
                    :Container(
                  height: 45,
                  width: double.infinity,
                  margin:
                  EdgeInsets.only(top: 15, left: 15, right: 15),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.all(0),
                      backgroundColor: SecondaryColor,
                      shadowColor: Colors.transparent,
                    ),
                    onPressed:textButton1?(){}: (){
                      setState(() {
                        _isloading2=true;
                      });
                      //generateQr3();
                    },
                    child:  _isloading2
                        ? Center(
                      child: SizedBox(
                        height: 20,
                        child: LinearProgressIndicator(
                          backgroundColor: PrimaryColor,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(
                              Colors.white),
                        ),
                      ),
                    ):Text("Submit"),

                  ),
                ),*/
                Visibility(
                  child: IconButton(
                    onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard(),));},
                    icon: Icon(Icons.arrow_back_rounded,color: Colors.black),
                  ),
                )
/*
                Visibility(
                  child: TextButton(
                    onPressed: (){
                      selfchkUpistatus();
                    },
                    child:Text("Pay By Other Apps") ,
                  ),
                )*/
              ]
          ),
          color: Colors.white,
        ),
      ),
    );
  }
}
