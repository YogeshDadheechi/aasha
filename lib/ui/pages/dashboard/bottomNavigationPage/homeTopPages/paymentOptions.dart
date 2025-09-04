
import 'dart:collection';
import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:cashfree_pg/cashfree_pg.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/IntroSliderPages/SliderImageText.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/Account.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/DebitcardPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/NetbankingPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPageDealerUpiId.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/phonepeupi.dart';
//import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/phonpeurl.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/qrCodePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/requestToAdmin.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPage.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

//import '../../../../../CommanWidget/Paytmqr.dart';
//import '../../../../../CommanWidget/PhonePeUrl.dart';
//import '../../../../../CommanWidget/PhonepayQr.dart';

//import '../../../../../CommanWidget/Phonepeqr.dart';
import '../../../../../CommanWidget/Bharatpeqr.dart';
//import '../../../../../CommanWidget/PhonepayQr.dart';
//import '../../../../../CommanWidget/Qrcode2.dart';
import '../../../../../CommanWidget/Paytmqr.dart';
import '../../../../../CommanWidget/Phonepeqr.dart';
import '../../../../../CommanWidget/phonepeUrl.dart';
import '../../dashboard.dart';
import 'CreditcardPage.dart';
import 'WalletPage.dart';
import 'enteramntqrcode.dart';
import 'requestToDistributor.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;

class PaymentOptions extends StatefulWidget {
  final String amount;
  String qrshow;
  String qrcode1;
  final String debitcharge2;
  final String debitnet2;
  final String prepaidcharge2;
  final String prepaidnet2;
  final String rupaycharge2;
  final String rupaynet2;
  final String creditcharge2;
  final String creditnet2;
  final String netbankingcharge2;
  final String netbankingnet2;
  final String amexcharge2;
  final String amexnet2;
  final String internationalcharge2;
  final String internationalnet2;
  final String walletcharge2;
  final String walletnet2;
  final String gatewaycharge2;
  final String gatewaynet2;
  final String upicharge2;
  final String upinet3;
  final String axischarge2;
  final String axisnet2;
  final String otherscharge2;
  final String othersnet2;

  PaymentOptions({
    Key key,
    this.amount,
    this.qrcode1,
    this.debitcharge2,
    this.debitnet2,
    this.prepaidcharge2,
    this.prepaidnet2,
    this.rupaycharge2,
    this.rupaynet2,
    this.creditcharge2,
    this.creditnet2,
    this.netbankingcharge2,
    this.netbankingnet2,
    this.amexcharge2,
    this.amexnet2,
    this.internationalcharge2,
    this.internationalnet2,
    this.walletcharge2,
    this.walletnet2,
    this.gatewaycharge2,
    this.gatewaynet2,
    this.upicharge2,
    this.upinet3,
    this.axischarge2,
    this.axisnet2,
    this.otherscharge2,
    this.othersnet2,
  }) : super(key: key);
  /*const PaymentOptions({
    Key keyz, this.amount,
  }) : super(key: key);*/

  @override
  _PaymentOptionsState createState() => _PaymentOptionsState();
}

bool check = true;
bool check1 = false;
bool check2 = false;
bool check3 = false;
bool check4 = false;
bool check5 = false;
bool check6 = false;
bool check7 = false;
bool check8 = false;
bool check9 = false;
String text = "";

class _PaymentOptionsState extends State<PaymentOptions> {
  String upiid = "";
  String minamnt = "1";
  String maxamnt = "10";
  String name1 = "";
  String mobile1 = "";
  String email1 = "";
  String uniqid;
  String typee;
  String perdaylimit, uselimit, limitmessage;
  String dealerUpiid = "";
  String dealerCapping = "";

  var selfupistatus;
  var Merchantkey,
      Merchantid,
      USERID,
      Privatekey,
      txnsuccessUrl,
      txnfailureUrl,
      mrchname,
      merchemail,
      merchmobile;
  Position _currentPosition;
  String netname,
      ipadd,
      modelname,
      androidid,
      lat,
      long,
      city,
      address,
      postcode,
      status,
      _message;
  var statuss, marsalt;

  bool CashFreeUpiOptions = false;
  bool PhonepeUpiOptions = false;
  bool MainButtonVisible = true;
  bool viewVisible = true;
  bool viewVisible1 = false;
  bool payUrl = false;
  bool _isloading = false;
  bool _isloading2 = false;
  TextEditingController upiController = TextEditingController();
  String cashFreeType = "UPIAPP";
  String phonepeType = "UPIAPP";
  String phonepeMin, phonepeMax;

  String cashFreeMob,
      cashFreeEmail,
      cashFreeRetailer,
      cashFreeFirm,
      cashFreeUrl,
      cashFreeXclient,
      cashFreeSecret,
      cashFreeOrderId,
      cashFreeMin,
      cashFreeMax;

  String dealerUpiStatus, dealerAmmount, dealerId;

  Future<void> remProfile() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "/Retailer/api/v1.1/data/Rem_profile");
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
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var result = dataa1["data"];
      var keyy = dataa1["value1"];
      var vii = dataa1["value2"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted1 =
      encrypter.decrypt(encrypt.Encrypted.fromBase64(result), iv: iv);

      var data2 = json.decode(decrypted1);

      name1 = data2["Name"];
      mobile1 = data2["Mobile"];
      email1 = data2["Email"];

      final prefs = await SharedPreferences.getInstance();

      prefs.setString("name", name1);
      prefs.setString("email", email1);
      prefs.setString("mobi", mobile1);
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> gatewaytype(String type) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/Common/api/data/GatewayAuth", {
        "type": type,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        print(data);
        var resp = data["Response"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
          _isloading2 = false;
        });

        if (resp == "Success") {
          Merchantkey = data["Merchantkey"];
          Merchantid = data["Merchantid"];
          marsalt = data["MerchantSalt"];
          USERID = data["USERID"];
          Privatekey = data["Privatekey"];
          txnsuccessUrl = data["txnsuccessUrl"];
          txnfailureUrl = data["txnfailureUrl"];

          merchemail = data["email"];
          merchmobile = data["mobile"];
          mrchname = data["name"];

          if (type == "CC") {
            setState(() {
              typee = "CC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "CC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "DC") {
            setState(() {
              typee = "DC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "DC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "WA") {
            setState(() {
              typee = "WA";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "WA", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "NB") {
            setState(() {
              typee = "NB";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "NB", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "UPI") {
            setState(() {
              typee = "UPI";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "UP", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> paymodegate(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss,
      String value1,
      String value2) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/Common/api/data/sendgateway_request", {
        "txtamt": amount,
        "txnid": uniqid,
        "ddltypes": type,
        "Devicetoken": devtoke,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": model,
        "City": city,
        "PostalCode": post,
        "InternetTYPE": InternetTYPE,
        "IP": ip,
        "Addresss": addesss,
        "value1": value1,
        "value2": value2,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 15), onTimeout: () {
        setState(() {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),
                style: TextStyle(color: Colors.black),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        //var msz = data["txnid"];

        if (resp == "Success") {
          if (typee == "CC") {
            gatwaypay("CC");
          } else if (typee == "DC") {
            gatwaypay("DC");
          } else if (typee == "WA") {
            gatwaypay("WA");
          } else if (typee == "NB") {
            gatwaypay("NB");
          } else if (typee == "UPI") {
            gatwaypay("UPI");
          }
        } else {
          var msz = data["txnid"];

          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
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
  Future<void> chkUpistatus2() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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

  Future<void> chkUpistatus() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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
        upiid = data["VPAID"].toString();
        minamnt = data["Minamount"].toString();
        maxamnt = data["Maxamount"].toString();
        perdaylimit = data["PerdayLimit"].toString();
        uselimit = data["UpiUseLimit"].toString();
        limitmessage = data["PerdayLimitmsg"].toString();
        dealerUpiStatus = data["Dealer status"].toString();
        dealerUpiid = data["Dealer_VPAID"].toString();
        dealerCapping = data["Dealer_caption"].toString();

        double perday = double.parse(perdaylimit);
        double useday = double.parse(uselimit);

        double amount = double.parse(widget.amount);
        double min = double.parse(minamnt);
        double maxx = double.parse(maxamnt);
        double cappAmount = double.parse(dealerCapping);

        if (dealerUpiStatus == "true") {
          dealerAmmount = data["Dealer Balance"].toString();
          dealerId = data["Dealerid"].toString();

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

  void upitrncheckFirst() {
    setState(() {
      _isloading2 = true;
      upitrncheck3();
      //upitrncheck2();
      //Qrcodestatus(widget.amount);
      //Navigator.push(context, MaterialPageRoute(builder: (context) => Qrcode2(),));
    });
  }

  void cashfreeFisrt() {
    setState(() {
      _isloading2 = true;
      cashFreeStatus();
    });
  }

  void phonepeFisrt() {
    setState(() {
      _isloading2 = true;
      phnpeStatus();
    });
  }

  void payUFisrt() {
    setState(() {
      _isloading2 = true;
      gatewaytype("UPI");
    });
  }

  Future<void> remProfile2() async {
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
      var msg  =data["msg"];
      var name  =data["name"];
      var QR  =data["QR"];
      var qrstatus  =data["qrstatus"];
      if(name=="PAYTM" && msg=="OKss"){
        Navigator.push(context, MaterialPageRoute(builder: (context) => Qrcode2(amount:widget.amount,name:name),));
      } else{

      }
      setState(() {
        _isloading2 = false;
      });

      /* var msz=data["msg"];
      name=data["name"];
      var Qrstat=data["qrstatus"];
      var qr=data["QR"];
      if(Status==true || msz=="OK" ){
        if( Qrstat != "OK"){
          if(name=="ICICI" || name=="PAYU"){
            generateQr();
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
      }*/
    } else {
      throw Exception('Failed to load themes');
    }
  }




  var name,id;
  bool statusss=false;
  Future<void> upitrncheck2() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "UPINEW/api/data/APIQrsts");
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
      List data = json.decode(response.body);
      for(int i=0;i<data.length;i++){
        name= data[i]["Name"];
        id = data[i]["Idno"];
        statusss = data[i]["Sts"];

        setState(() {
          name;
          id;
          statusss;
        });

        if(name=="PAYTM" && statusss==true ){
          upitrncheck3();
          break;
        }else if(statusss != true && name != "PAYTM" && name != "RADIANT" && name != "PAYU" && name != "ICICI" ){
          upitrncheck();
          break;
        }else{}
      }

    } else {
      throw Exception('Failed');
    }
  }

  Future<void> upitrncheck3() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/UPITRANSFERChekStatuss");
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

      setState(() {
        _isloading2 = false;
      });

      statuss = data["ShowQR"];
      var msz = data["msg"];

      if (statuss == "PRICEBASE") {
        var min = msz["minmium"].toString();
        var max = msz["maximium"].toString();

        double amount1 = double.parse(widget.amount);
        double min1 = double.parse(min);
        double maxx1 = double.parse(max);

        if (amount1 >= min1 && amount1 <= maxx1) {
          Qrcodestatus(widget.amount);

          /* Navigator.push(context, MaterialPageRoute(builder: (_) => Qrwithamnt(minamnt: min,maxamnt: max,status: statuss,) ));
*/
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${min1} To \u{20B9} ${maxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {

      }
    } else {
      throw Exception('Failed');
    }
  }

  Future<void> upitrncheck() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/UPITRANSFERChekStatuss");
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

      setState(() {
        _isloading2 = false;
      });

      statuss = data["ShowQR"];
      var msz = data["msg"];

      if (statuss == "PRICEBASE") {
        var min = msz["minmium"].toString();
        var max = msz["maximium"].toString();

        double amount1 = double.parse(widget.amount);
        double min1 = double.parse(min);
        double maxx1 = double.parse(max);

        if (amount1 >= min1 && amount1 <= maxx1) {
          Qrcodestatus(widget.amount);

          /* Navigator.push(context, MaterialPageRoute(builder: (_) => Qrwithamnt(minamnt: min,maxamnt: max,status: statuss,) ));
*/

        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${min1} To \u{20B9} ${maxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        Qrcodestatus("1");
      }
    } else {
      throw Exception('Failed');
    }
  }

  var qrshow, generatedid;
  String qrcode1, qrts;
  Future<void> Qrcodestatus(String amntaq) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Transfer",
        {"amountqr": amntaq});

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
      var status = data["Status"];
      var msz = data["Message"];
      qrts = data["Success"];
      generatedid = data["GeneratedUniqueid"];
      qrcode1 = data["QRCODE"];
      //qrshow  = base64Decode(qrcode1);
      //qrshow = base64.decode(qrcode1);
      setState(() {
        _isloading2 = false;
      });
      if (qrcode1 == "PAYTM") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Qrcode2(amount:widget.amount,name:qrcode1),));
      } else if(qrcode1 == "PHONEPEQR"){
        Navigator.push(context, MaterialPageRoute(builder: (context) => PhonepayQr(amount:widget.amount,name:qrcode1),));
      }else if(qrcode1 == "BHARATPEQR"){
        Navigator.push(context, MaterialPageRoute(builder: (context) => BharatQr(amount:widget.amount,name:qrcode1),));
      }
      else if (status == "Success") {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => QRCodePage(
                  qramount: widget.amount,
                  qrcode1: qrcode1,
                  qrts: qrts,
                  qrshow: qrshow,
                  generatedid: generatedid,
                  status: statuss,
                )));
      } else {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed');
    }
  }

  var uuid = Uuid();

  void detailss() async {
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

  void internationcard() {
    setState(() {
      _isloading2 = false;
    });

    final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text("International Card Status is off" + " !!!",
          style: TextStyle(color: Colors.yellowAccent),
          textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);
  }

  static const platform = const MethodChannel('com.aasha/credoPay');

  Future<dynamic> gatwaypay(String type) async {
    try {
      final String result = await platform.invokeMethod('paygatway', {
        'type': type,
        'pyamount': widget.amount,
        'pysurl': txnsuccessUrl,
        'pyfurl': txnfailureUrl,
        'pykey': Merchantkey,
        'pysalt': marsalt,
        'pyname': mrchname,
        'pyemail': merchemail,
        'pymobile': merchmobile,
        'txnid': uniqid
      });
      print(result);

      if (result != null) {
        sendpgresponse(result);
      }
    } on PlatformException catch (e) {
      String _message = "Can't do native stuff ${e.message}.";
    }
  }

  void sendpgresponse(String sendresp) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/PaymentGateway/api/data/Gatewayresponse");
    Map map = {
      "Response": sendresp,
    };

    String body = json.encode(map);

    http.Response response = await http.post(
      url,
      headers: {
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      print(dataa);
    } else {
      throw Exception('Failed');
    }
  }

  List _selectedApp = [];
  String cashToken;
  String applicationId;

  Future<void> phnpeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/phonepestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);
      print(response.statusCode);
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        phonepeMin = data["minmium"].toString();
        phonepeMax = data["maximium"].toString();
        print(data);
        setState(() {
          _isloading2 = false;
        });

        double phonepeam = double.parse(widget.amount);
        double phonepeMin1 = double.parse(phonepeMin);
        double phonepemaxx1 = double.parse(phonepeMax);

        if (phonepeam >= phonepeMin1 && phonepeam <= phonepemaxx1) {
          if (resp == "Success") {
            test(widget.amount);

            //    Navigator.push(context, MaterialPageRoute(builder: (_) => (amount: widget.amount,)));

            //  Navigator.push(context, MaterialPageRoute(builder: (_) => Phonepemainpage(amount: widget.amount,)));

          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${phonepeMin1} To \u{20B9} ${phonepemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> test(String amount) async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    // Include parameters in the URL
    final Uri url = Uri.http("api.ganeshpay.in",
        "/UPI/api/data/Phonepegateway", {"Amount":widget.amount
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
      var Status = data["Status"];
      var url = data["RESULT"];
      if (Status == true) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => PhonePeUrl(
                  url: url,
                )));
      }
      // Handle successful response here
    } else {
      // Handle unsuccessful response here
    }
  }

  Future<void> cashFreeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        cashFreeMob = data["Mobile"];
        cashFreeEmail = data["Email"];
        cashFreeFirm = data["FrmName"];
        cashFreeUrl = data["url"];
        cashFreeSecret = data["xsecretkey"];
        cashFreeXclient = data["xclientid"];
        cashFreeMin = data["minmium"].toString();
        cashFreeMax = data["maximium"].toString();

        setState(() {
          _isloading2 = false;
        });

        double cashFreeam = double.parse(widget.amount);
        double cashfreemin1 = double.parse(cashFreeMin);
        double cashfreemaxx1 = double.parse(cashFreeMax);

        if (cashFreeam >= cashfreemin1 && cashFreeam <= cashfreemaxx1) {
          if (resp == "Success") {
            setState(() {
              MainButtonVisible = false;
              CashFreeUpiOptions = true;
              if (cashFreeType == "UPIAPP") {
                UpiGrid = true;
              } else {
                UpiGrid = false;
              }
            });
          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${cashfreemin1} To \u{20B9} ${cashfreemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeGenrateToken(
      String cashFreeid, String cashFreeAmount) async {
    var url = new Uri.https("api.cashfree.com", "/api/v2/cftoken/order");

    Map map = {
      "orderId": cashFreeid,
      "orderAmount": cashFreeAmount,
      "orderCurrency": "INR",
    };

    String body = json.encode(map);

    final http.Response response = await http
        .post(
      url,
      headers: {
        'Accept': 'application/json',
        'x-client-id': cashFreeXclient,
        'x-client-secret': cashFreeSecret,
      },
      body: body,
    )
        .timeout(Duration(seconds: 15), onTimeout: () {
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
      var status = data["status"];
      var messaz = data["message"];
      cashToken = data["cftoken"];

      if (status == "OK") {
        cashFreeReturn(cashFreeid, widget.amount);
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

  Future<void> cashFreeReturn(String odrrr, String Ammmt) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreeorder", {
        "orderid": odrrr,
        "amount": Ammmt,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
        });

        if (resp == "Success") {
          if (cashFreeType == "UPIAPP") {
            cashFreeInitPaymentApp();
          } else {
            cashFreeInitPaymentRequest();
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeUpdateRes(String cfid, String camount, String cStatus,
      String respo, String bankrr) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/UPI/api/data/cashfreerespsave", {
        "cfid": cfid,
        "amount": camount,
        "paymentstatus": cStatus,
        "response	": respo,
        "bankrr": bankrr,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["response"].toString();

        if (resp == "SUCCESS") {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.success,
            text: "Add SuccessFully",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        } else {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.error,
            text: "Not Add",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.red,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  String abc;
  Map<String, String> dataresponse;
  var cashFreeResList = {};
  var cashFreeAppList = {};
  bool UpiGrid = false;
  String AppNameid;

  final Map<int, String> planets = HashMap();

  Uint8List _imageBytesDecoded;
  var app;
  List AppValue = [];

  Future<void> GETupiApp() async {
    final value = await CashfreePGSDK.getUPIApps();

    // if(value != null && value.length > 0) {
    //   _imageBytesDecoded = Base64Codec().decode(app["icon"]);
    // }

    for (var i = 0; i < value.length; i++) {
      // AppValue = value[i][""];
      var val = value[i];
      val["icon"] = base64.decode(val["icon"]);
      setState(() {
        AppValue.add(val);
        print(AppValue);
      });
    }
  }

  Future<void> cashFreeInitPaymentApp() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl,
      "orderNote": "orderNote",
      "appName": AppNameid,
      /*"upi_vpa":"8696573851@ybl",*/
      /*"paymentOption":"upi",*/
      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doUPIPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    /* var finalType = cashFreeResList["type"];*/
    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    /*final snackBar2 = SnackBar(
     backgroundColor: Colors.red[900],
     content: Text(finalStatus  +  finalMessage ,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
   );

   ScaffoldMessenger.of(context).showSnackBar(snackBar2);*/
  }

  Future<void> cashFreeInitPaymentRequest() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl, //addditionalparam
      "orderNote": "orderNote",
      "paymentOption": "upi",
      /*"appName":_selectedApp["id"],*/
      "upi_vpa": upiController.text,
      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    /* var finalType = cashFreeResList["type"];*/
    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    /* final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text(finalStatus + finalMessage,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);*/

    /* CashfreePGSDK.doPayment(inputs)
        .then((value) => value?.forEach((key, value) {
    print("$key : $value");
    //Do something with the result
    }));*/
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentLocation();
    detailss();
    remProfile();
    GETupiApp();
  }

  @override
  Widget build(BuildContext context) {
    void onTap() {
      setState(() {
        check = true;
        check1 = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check9 = false;

        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap1() {
      setState(() {
        check1 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap2() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = true;
        check3 = false;
        check4 = false;
        check9 = false;

        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap3() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = false;
        check3 = true;
        check9 = false;

        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap4() async {
      setState(() {
        check4 = true;
        check = false;
        check2 = false;
        check3 = false;
        check1 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check9 = false;

        check8 = false;
      });
    }

    void onTap5() async {
      setState(() {
        check5 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check1 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap6() async {
      setState(() {
        check6 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check1 = false;
        check7 = false;
        check8 = false;
        check9 = false;
      });
    }

    void onTap7() async {
      setState(() {
        check7 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check1 = false;
        check8 = false;
      });
    }

    void onTap8() async {
      setState(() {
        check8 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
        check9 = false;
      });
    }

    void onTap9() async {
      setState(() {
        check9 = true;
        check8 = false;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
      });
    }

    TextStyle style = TextStyle(fontSize: 12, color: PrimaryColor);

    /* final List<Map> myProducts =
    List.generate(100000, (index) => {"id": index, "name": "Product $index"})
        .toList();*/

    return Material(
        child: Scaffold(
          backgroundColor: TextColor,
          body: SingleChildScrollView(
            child: SafeArea(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          color: PrimaryColor,
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 10, right: 10, top: 15, bottom: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  child: Center(
                                      child: Text(
                                          getTranslated(context, 'Add Amount'),
                                          style: TextStyle(
                                              fontSize: 18, color: TextColor))),
                                ),
                                Container(
                                  margin: EdgeInsets.only(
                                    top: 5,
                                  ),
                                  child: Text(
                                    "\u{20B9} " + widget.amount,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 50,
                                        color: TextColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          color: PrimaryColor.withOpacity(0.8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 10, right: 10, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Trans. Charges Include GST",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: TextColor, fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upicharge2
                                                : check1
                                                ? widget.upicharge2
                                                : check2
                                                ? widget.creditcharge2
                                                : check3
                                                ? widget.debitcharge2
                                                : check4
                                                ? widget.netbankingcharge2 +
                                                " | " +
                                                widget
                                                    .axischarge2 +
                                                " | " +
                                                widget
                                                    .otherscharge2
                                                : check5
                                                ? widget
                                                .walletcharge2
                                                : check6
                                                ? widget
                                                .prepaidcharge2
                                                : "0.0",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                height: 35,
                                width: 1,
                                color: TextColor,
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 2, right: 2, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        getTranslated(context, 'Net Amount'),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 12, color: TextColor),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upinet3
                                                : check1
                                                ? widget.upinet3
                                                : check2
                                                ? widget.creditnet2
                                                : check3
                                                ? widget.debitnet2
                                                : check4
                                                ? widget.netbankingnet2 +
                                                " | " +
                                                widget
                                                    .axisnet2 +
                                                " | " +
                                                widget
                                                    .othersnet2
                                                : check5
                                                ? widget
                                                .walletnet2
                                                : check6
                                                ? widget
                                                .prepaidnet2
                                                : check7
                                                ? widget
                                                .amount
                                                : check8
                                                ? widget.amount
                                                : "0.0",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: TextColor,
                                                fontSize: 12),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Visibility(
                          visible: CashFreeUpiOptions == true ? false : true,
                          replacement: Container(
                            margin: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIAPP";
                                      viewVisible = true;
                                      viewVisible1 = false;
                                      payUrl = false;
                                      UpiGrid = true;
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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI APP",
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
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIREQ";
                                      viewVisible = false;
                                      viewVisible1 = true;
                                      payUrl = true;
                                      UpiGrid = false;
                                      /* checkAepsOutlet();*/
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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible1
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible1 ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible1 ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI Request",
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
                          ),
                          child: Container(
                            margin: EdgeInsets.only(top: 30, left: 10, right: 10),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap();
                                              },
                                              color1: check
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/UPI.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'UPI'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap1();
                                              },
                                              color1: check1
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check1
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check1
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/qr-code.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'QR Code'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap2();
                                              },
                                              color1: check2
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check2
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check2
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/creditCard.png',
                                                height: 38,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Credit Card'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap3();
                                              },
                                              color1: check3
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check3
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check3
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Debitcard.png',
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Debit Card01'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap6();
                                              },
                                              color1: check6
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check6
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check6
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/internationalCard.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "International Card",
                                            textAlign: TextAlign.center,
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap5();
                                              },
                                              color1: check5
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check5
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check5
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/wallets.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Wallets'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap4();
                                              },
                                              color1: check4
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check4
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check4
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/netBanking.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Net Banking'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap7();
                                              },
                                              color1: check7
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check7
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check7
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Distributor.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(
                                                context, 'Request Distributor'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap8();
                                              },
                                              color1: check8
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check8
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check8
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/reqToAdmin.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Request Admin'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 60,
                                      width: 60,
                                      child: PaymentsButtons(
                                        onPressed: () {
                                          onTap9();
                                        },
                                        color1: check9
                                            ? Colors.white
                                            : Colors.transparent,
                                        color2:
                                        check9 ? Colors.green : Colors.black38,
                                        color3: check9
                                            ? Colors.green
                                            : Colors.transparent,
                                        widget: Image.asset(
                                          'assets/pngImages/UPI.png',
                                          height: 35,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      ' Self UPI',
                                      style: style,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible: UpiGrid,
                          child: Container(
                            padding: EdgeInsets.all(10),
                            height: 500,
                            child: GridView.builder(
                                gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 100,
                                    childAspectRatio: 3 / 2,
                                    crossAxisSpacing: 50,
                                    mainAxisSpacing: 50),
                                itemCount: AppValue.length,
                                itemBuilder: (BuildContext ctx, index) {
                                  return AppValue.length == 0
                                      ? Container(
                                    height: 200,
                                    width: 200,
                                    child: Center(
                                        child: Text("No UPI APP Found")),
                                  )
                                      : GestureDetector(
                                    onTap: () {
                                      AppNameid = AppValue[index]["id"];
                                      cashFreeOrderId =
                                          uuid.v1().substring(0, 16);
                                      cashFreeGenrateToken(
                                          cashFreeOrderId, widget.amount);
                                    },
                                    child: Container(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                                child: Image.memory(
                                                  AppValue[index]["icon"],
                                                  fit: BoxFit.fill,
                                                )),
                                          ),
                                          Text(
                                            AppValue[index]["displayName"],
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ),
                        Visibility(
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
                                          margin:
                                          EdgeInsets.only(left: 10, right: 10),
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              padding: EdgeInsets.all(0),
                                              backgroundColor: SecondaryColor,
                                              shadowColor: Colors.transparent,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _isloading = true;
                                              });

                                              cashFreeOrderId =
                                                  uuid.v1().substring(0, 16);
                                              cashFreeGenrateToken(
                                                  cashFreeOrderId, widget.amount);
                                            },
                                            child: _isloading
                                                ? Center(
                                              child: SizedBox(
                                                height: 20,
                                                child:
                                                LinearProgressIndicator(
                                                  backgroundColor:
                                                  PrimaryColor,
                                                  valueColor:
                                                  AlwaysStoppedAnimation<
                                                      Color>(
                                                      Colors.white),
                                                ),
                                              ),
                                            )
                                                : Text("Pay",
                                                style: TextStyle(
                                                  color: TextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                )),
                                          )),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: MainButtonVisible,
                      child: Container(
                        child: Column(
                          children: [
                            Container(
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
                                  onPressed: () {
                                    check8
                                        ? Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToAdmin(
                                              adminamount: widget.amount,
                                            )))
                                        : check1
                                        ? upitrncheckFirst()
                                        : check2
                                        ? gatewaytype("CC")
                                        : //gatwaypay("CC"):
                                    check3
                                        ? gatewaytype("DC")
                                        : check5
                                        ? gatewaytype("WA")
                                        : check4
                                        ? gatewaytype("NB")
                                        : check
                                        ? chkUpistatus()
                                        : check9
                                        ? selfchkUpistatus()
                                        : check6
                                        ? internationcard()
                                        : Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToDistributor(
                                              distributeramount: widget.amount,
                                            )));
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
                                  )
                                      : Text(
                                    check9
                                        ? "Pay By Self UPI"
                                        : check
                                        ? getTranslated(
                                        context, 'Pay By UPI')
                                        : check1
                                        ? getTranslated(
                                        context, 'Pay By QR')
                                        : check2
                                        ? getTranslated(context,
                                        'Pay By Credit Card')
                                        : check3
                                        ? getTranslated(
                                        context,
                                        'Pay By Debit Card')
                                        : check4
                                        ? getTranslated(
                                        context,
                                        'Pay By Net Banking')
                                        : check5
                                        ? getTranslated(
                                        context,
                                        'Pay By Wallets')
                                        : check6
                                        ? getTranslated(
                                        context,
                                        'Pay By International Card')
                                        : check7
                                        ? getTranslated(
                                        context,
                                        'Request to Distributor')
                                        : check8
                                        ? getTranslated(context, 'Request to Admin')
                                        : getTranslated(context, 'Pay By UPI'),
                                    style: TextStyle(
                                        color: TextColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                )),
                            Container(
                              child: Row(
                                children: [
                                  BackButtons(
                                    btnText: getTranslated(context, 'back'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void Apitransitionsencrypt(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss) async {
    final storage = new FlutterSecureStorage();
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

    final encrypted1 = encrypter.encrypt(type, iv: iv);
    final encrypted2 = encrypter.encrypt(devtoke, iv: iv);
    final encrypted3 = encrypter.encrypt(lat, iv: iv);
    final encrypted4 = encrypter.encrypt(long, iv: iv);
    final encrypted5 = encrypter.encrypt(model, iv: iv);
    final encrypted6 = encrypter.encrypt(city, iv: iv);
    final encrypted7 = encrypter.encrypt(post, iv: iv);
    final encrypted8 = encrypter.encrypt(InternetTYPE, iv: iv);
    final encrypted9 = encrypter.encrypt(ip, iv: iv);
    final encrypted10 = encrypter.encrypt(addesss, iv: iv);

    String trnstpee = encrypted1.base64;
    String ipadde = encrypted2.base64;
    String typee = encrypted3.base64;
    String latt = encrypted4.base64;
    String longg = encrypted5.base64;
    String modell = encrypted6.base64;
    String city1 = encrypted7.base64;
    String pinn = encrypted8.base64;
    String inttypee = encrypted9.base64;
    String addrsss = encrypted10.base64;

    paymodegate(amount, trnstpee, ipadde, typee, latt, longg, modell, city1,
        pinn, inttypee, addrsss, keyencoded, viencoded);
  }

  getCurrentLocation() {
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.medium)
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

class PaymentsButtons extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget widget;
  final Color color1, color2, color3;
  const PaymentsButtons({
    Key key,
    this.onPressed,
    this.widget,
    this.color1,
    this.color2,
    this.color3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        fit: StackFit.loose,
        alignment: Alignment.center,
        children: [
          ConstrainedBox(
              constraints: BoxConstraints.tightFor(
                width: 100,
                height: 100,
              ),
              child: TextButton(
                style: ButtonStyle(
                    backgroundColor:
                    MaterialStateProperty.all(Colors.transparent),
                    shape: MaterialStateProperty.all(
                      BeveledRectangleBorder(
                          side: BorderSide(width: 1, color: color2)),
                    )),
                //  color: Colors.transparent,
                onPressed: onPressed,
                child: widget,
              )),
          Positioned(
            top: -1,
            right: -2,
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(100),
                  ),
                  color: color1,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: color3,
                )),
          ),
        ],
      ),
    );
  }
}
























/*
import 'dart:collection';
import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:cashfree_pg/cashfree_pg.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/IntroSliderPages/SliderImageText.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/Account.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/DebitcardPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/NetbankingPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPageDealerUpiId.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/phonepeupi.dart';

import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/qrCodePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/requestToAdmin.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPage.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../../CommanWidget/PhonePeUrl.dart';
import '../../dashboard.dart';
import 'CreditcardPage.dart';
import 'WalletPage.dart';
import 'enteramntqrcode.dart';
import 'requestToDistributor.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;

class PaymentOptions extends StatefulWidget {
  final String amount;
  String qrshow;
  String qrcode1;
  final String debitcharge2;
  final String debitnet2;
  final String prepaidcharge2;
  final String prepaidnet2;
  final String rupaycharge2;
  final String rupaynet2;
  final String creditcharge2;
  final String creditnet2;
  final String netbankingcharge2;
  final String netbankingnet2;
  final String amexcharge2;
  final String amexnet2;
  final String internationalcharge2;
  final String internationalnet2;
  final String walletcharge2;
  final String walletnet2;
  final String gatewaycharge2;
  final String gatewaynet2;
  final String upicharge2;
  final String upinet3;
  final String axischarge2;
  final String axisnet2;
  final String otherscharge2;
  final String othersnet2;

  PaymentOptions({
    Key key,
    this.amount,
    this.qrcode1,
    this.debitcharge2,
    this.debitnet2,
    this.prepaidcharge2,
    this.prepaidnet2,
    this.rupaycharge2,
    this.rupaynet2,
    this.creditcharge2,
    this.creditnet2,
    this.netbankingcharge2,
    this.netbankingnet2,
    this.amexcharge2,
    this.amexnet2,
    this.internationalcharge2,
    this.internationalnet2,
    this.walletcharge2,
    this.walletnet2,
    this.gatewaycharge2,
    this.gatewaynet2,
    this.upicharge2,
    this.upinet3,
    this.axischarge2,
    this.axisnet2,
    this.otherscharge2,
    this.othersnet2,
  }) : super(key: key);
  *//*const PaymentOptions({
    Key keyz, this.amount,
  }) : super(key: key);*//*

  @override
  _PaymentOptionsState createState() => _PaymentOptionsState();
}

bool check = true;
bool check1 = false;
bool check2 = false;
bool check3 = false;
bool check4 = false;
bool check5 = false;
bool check6 = false;
bool check7 = false;
bool check8 = false;
bool check9 = false;
String text = "";

class _PaymentOptionsState extends State<PaymentOptions> {
  String upiid = "";
  String minamnt = "1";
  String maxamnt = "10";
  String name1 = "";
  String mobile1 = "";
  String email1 = "";
  String uniqid;
  String typee;
  String perdaylimit, uselimit, limitmessage;
  String dealerUpiid = "";
  String dealerCapping = "";

  var selfupistatus;
  var Merchantkey,
      Merchantid,
      USERID,
      Privatekey,
      txnsuccessUrl,
      txnfailureUrl,
      mrchname,
      merchemail,
      merchmobile;
  Position _currentPosition;
  String netname,
      ipadd,
      modelname,
      androidid,
      lat,
      long,
      city,
      address,
      postcode,
      status,
      _message;
  var statuss, marsalt;

  bool CashFreeUpiOptions = false;
  bool PhonepeUpiOptions = false;
  bool MainButtonVisible = true;
  bool viewVisible = true;
  bool viewVisible1 = false;
  bool payUrl = false;
  bool _isloading = false;
  bool _isloading2 = false;
  TextEditingController upiController = TextEditingController();
  String cashFreeType = "UPIAPP";
  String phonepeType = "UPIAPP";
  String phonepeMin, phonepeMax;

  String cashFreeMob,
      cashFreeEmail,
      cashFreeRetailer,
      cashFreeFirm,
      cashFreeUrl,
      cashFreeXclient,
      cashFreeSecret,
      cashFreeOrderId,
      cashFreeMin,
      cashFreeMax;

  String dealerUpiStatus, dealerAmmount, dealerId;

  Future<void> remProfile() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "/Retailer/api/v1.1/data/Rem_profile");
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
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var result = dataa1["data"];
      var keyy = dataa1["value1"];
      var vii = dataa1["value2"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted1 =
      encrypter.decrypt(encrypt.Encrypted.fromBase64(result), iv: iv);

      var data2 = json.decode(decrypted1);

      name1 = data2["Name"];
      mobile1 = data2["Mobile"];
      email1 = data2["Email"];

      final prefs = await SharedPreferences.getInstance();

      prefs.setString("name", name1);
      prefs.setString("email", email1);
      prefs.setString("mobi", mobile1);
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> gatewaytype(String type) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/Common/api/data/GatewayAuth", {
        "type": type,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        print(data);
        var resp = data["Response"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
          _isloading2 = false;
        });

        if (resp == "Success") {
          Merchantkey = data["Merchantkey"];
          Merchantid = data["Merchantid"];
          marsalt = data["MerchantSalt"];
          USERID = data["USERID"];
          Privatekey = data["Privatekey"];
          txnsuccessUrl = data["txnsuccessUrl"];
          txnfailureUrl = data["txnfailureUrl"];

          merchemail = data["email"];
          merchmobile = data["mobile"];
          mrchname = data["name"];

          if (type == "CC") {
            setState(() {
              typee = "CC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "CC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "DC") {
            setState(() {
              typee = "DC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "DC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "WA") {
            setState(() {
              typee = "WA";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "WA", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "NB") {
            setState(() {
              typee = "NB";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "NB", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "UPI") {
            setState(() {
              typee = "UPI";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "UP", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> paymodegate(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss,
      String value1,
      String value2) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/Common/api/data/sendgateway_request", {
        "txtamt": amount,
        "txnid": uniqid,
        "ddltypes": type,
        "Devicetoken": devtoke,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": model,
        "City": city,
        "PostalCode": post,
        "InternetTYPE": InternetTYPE,
        "IP": ip,
        "Addresss": addesss,
        "value1": value1,
        "value2": value2,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 15), onTimeout: () {
        setState(() {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),
                style: TextStyle(color: Colors.black),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        //var msz = data["txnid"];

        if (resp == "Success") {
          if (typee == "CC") {
            gatwaypay("CC");
          } else if (typee == "DC") {
            gatwaypay("DC");
          } else if (typee == "WA") {
            gatwaypay("WA");
          } else if (typee == "NB") {
            gatwaypay("NB");
          } else if (typee == "UPI") {
            gatwaypay("UPI");
          }
        } else {
          var msz = data["txnid"];

          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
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
  Future<void> chkUpistatus2() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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

  Future<void> chkUpistatus() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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
        upiid = data["VPAID"].toString();
        minamnt = data["Minamount"].toString();
        maxamnt = data["Maxamount"].toString();
        perdaylimit = data["PerdayLimit"].toString();
        uselimit = data["UpiUseLimit"].toString();
        limitmessage = data["PerdayLimitmsg"].toString();
        dealerUpiStatus = data["Dealer status"].toString();
        dealerUpiid = data["Dealer_VPAID"].toString();
        dealerCapping = data["Dealer_caption"].toString();

        double perday = double.parse(perdaylimit);
        double useday = double.parse(uselimit);

        double amount = double.parse(widget.amount);
        double min = double.parse(minamnt);
        double maxx = double.parse(maxamnt);
        double cappAmount = double.parse(dealerCapping);

        if (dealerUpiStatus == "true") {
          dealerAmmount = data["Dealer Balance"].toString();
          dealerId = data["Dealerid"].toString();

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

  void upitrncheckFirst() {
    setState(() {
      _isloading2 = true;
      upitrncheck();
    });
  }

  void cashfreeFisrt() {
    setState(() {
      _isloading2 = true;
      cashFreeStatus();
    });
  }

  void phonepeFisrt() {
    setState(() {
      _isloading2 = true;
      phnpeStatus();
    });
  }

  void payUFisrt() {
    setState(() {
      _isloading2 = true;
      gatewaytype("UPI");
    });
  }

  Future<void> upitrncheck() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/UPITRANSFERChekStatuss");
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

      setState(() {
        _isloading2 = false;
      });

      statuss = data["ShowQR"];
      var msz = data["msg"];

      if (statuss == "PRICEBASE") {
        var min = msz["minmium"].toString();
        var max = msz["maximium"].toString();

        double amount1 = double.parse(widget.amount);
        double min1 = double.parse(min);
        double maxx1 = double.parse(max);

        if (amount1 >= min1 && amount1 <= maxx1) {
          Qrcodestatus(widget.amount);

          *//* Navigator.push(context, MaterialPageRoute(builder: (_) => Qrwithamnt(minamnt: min,maxamnt: max,status: statuss,) ));
*//*

        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${min1} To \u{20B9} ${maxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        Qrcodestatus("1");
      }
    } else {
      throw Exception('Failed');
    }
  }

  var qrshow, generatedid;
  String qrcode1, qrts;
  Future<void> Qrcodestatus(String amntaq) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Transfer",
        {"amountqr": amntaq});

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
      var status = data["Status"];
      var msz = data["Message"];
      qrts = data["Success"];
      generatedid = data["GeneratedUniqueid"];
      qrcode1 = data["QRCODE"];
      //qrshow  = base64Decode(qrcode1);
      //qrshow = base64.decode(qrcode1);
      setState(() {
        _isloading2 = false;
      });
      if (status == "Success") {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => QRCodePage(
                  qramount: widget.amount,
                  qrcode1: qrcode1,
                  qrts: qrts,
                  qrshow: qrshow,
                  generatedid: generatedid,
                  status: statuss,
                )));
      } else if (msz == "Create") {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => QRCodePage(
                  qramount: widget.amount,
                  qrcode1: qrcode1,
                  qrts: qrts,
                  qrshow: qrshow,
                  generatedid: generatedid,
                  status: statuss,
                )));
      } else {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed');
    }
  }

  var uuid = Uuid();

  void detailss() async {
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

  void internationcard() {
    setState(() {
      _isloading2 = false;
    });

    final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text("International Card Status is off" + " !!!",
          style: TextStyle(color: Colors.yellowAccent),
          textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);
  }

  static const platform = const MethodChannel('com.aasha/credoPay');

  Future<dynamic> gatwaypay(String type) async {
    try {
      final String result = await platform.invokeMethod('paygatway', {
        'type': type,
        'pyamount': widget.amount,
        'pysurl': txnsuccessUrl,
        'pyfurl': txnfailureUrl,
        'pykey': Merchantkey,
        'pysalt': marsalt,
        'pyname': mrchname,
        'pyemail': merchemail,
        'pymobile': merchmobile,
        'txnid': uniqid
      });
      print(result);

      if (result != null) {
        sendpgresponse(result);
      }
    } on PlatformException catch (e) {
      String _message = "Can't do native stuff ${e.message}.";
    }
  }

  void sendpgresponse(String sendresp) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/PaymentGateway/api/data/Gatewayresponse");
    Map map = {
      "Response": sendresp,
    };

    String body = json.encode(map);

    http.Response response = await http.post(
      url,
      headers: {
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      print(dataa);
    } else {
      throw Exception('Failed');
    }
  }

  List _selectedApp = [];
  String cashToken;
  String applicationId;

  Future<void> phnpeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/phonepestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);
      print(response.statusCode);
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        phonepeMin = data["minmium"].toString();
        phonepeMax = data["maximium"].toString();
        print(data);
        setState(() {
          _isloading2 = false;
        });

        double phonepeam = double.parse(widget.amount);
        double phonepeMin1 = double.parse(phonepeMin);
        double phonepemaxx1 = double.parse(phonepeMax);

        if (phonepeam >= phonepeMin1 && phonepeam <= phonepemaxx1) {
          if (resp == "Success") {
            test(widget.amount);

            //    Navigator.push(context, MaterialPageRoute(builder: (_) => (amount: widget.amount,)));

            //  Navigator.push(context, MaterialPageRoute(builder: (_) => Phonepemainpage(amount: widget.amount,)));

          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${phonepeMin1} To \u{20B9} ${phonepemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> test(String amount) async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    // Include parameters in the URL
    final Uri url = Uri.http("api.ganeshpay.in",
        "/UPI/api/data/Phonepegateway", {"Amount":widget.amount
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
      var Status = data["Status"];
      var url = data["RESULT"];
      if (Status == true) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => PhonePeUrl(
                  url: url,
                )));
      }
      // Handle successful response here
    } else {
      // Handle unsuccessful response here
    }
  }

  Future<void> cashFreeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        cashFreeMob = data["Mobile"];
        cashFreeEmail = data["Email"];
        cashFreeFirm = data["FrmName"];
        cashFreeUrl = data["url"];
        cashFreeSecret = data["xsecretkey"];
        cashFreeXclient = data["xclientid"];
        cashFreeMin = data["minmium"].toString();
        cashFreeMax = data["maximium"].toString();

        setState(() {
          _isloading2 = false;
        });

        double cashFreeam = double.parse(widget.amount);
        double cashfreemin1 = double.parse(cashFreeMin);
        double cashfreemaxx1 = double.parse(cashFreeMax);

        if (cashFreeam >= cashfreemin1 && cashFreeam <= cashfreemaxx1) {
          if (resp == "Success") {
            setState(() {
              MainButtonVisible = false;
              CashFreeUpiOptions = true;
              if (cashFreeType == "UPIAPP") {
                UpiGrid = true;
              } else {
                UpiGrid = false;
              }
            });
          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${cashfreemin1} To \u{20B9} ${cashfreemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeGenrateToken(
      String cashFreeid, String cashFreeAmount) async {
    var url = new Uri.https("api.cashfree.com", "/api/v2/cftoken/order");

    Map map = {
      "orderId": cashFreeid,
      "orderAmount": cashFreeAmount,
      "orderCurrency": "INR",
    };

    String body = json.encode(map);

    final http.Response response = await http
        .post(
      url,
      headers: {
        'Accept': 'application/json',
        'x-client-id': cashFreeXclient,
        'x-client-secret': cashFreeSecret,
      },
      body: body,
    )
        .timeout(Duration(seconds: 15), onTimeout: () {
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
      var status = data["status"];
      var messaz = data["message"];
      cashToken = data["cftoken"];

      if (status == "OK") {
        cashFreeReturn(cashFreeid, widget.amount);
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

  Future<void> cashFreeReturn(String odrrr, String Ammmt) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreeorder", {
        "orderid": odrrr,
        "amount": Ammmt,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
        });

        if (resp == "Success") {
          if (cashFreeType == "UPIAPP") {
            cashFreeInitPaymentApp();
          } else {
            cashFreeInitPaymentRequest();
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeUpdateRes(String cfid, String camount, String cStatus,
      String respo, String bankrr) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/UPI/api/data/cashfreerespsave", {
        "cfid": cfid,
        "amount": camount,
        "paymentstatus": cStatus,
        "response	": respo,
        "bankrr": bankrr,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["response"].toString();

        if (resp == "SUCCESS") {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.success,
            text: "Add SuccessFully",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        } else {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.error,
            text: "Not Add",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.red,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  String abc;
  Map<String, String> dataresponse;
  var cashFreeResList = {};
  var cashFreeAppList = {};
  bool UpiGrid = false;
  String AppNameid;

  final Map<int, String> planets = HashMap();

  Uint8List _imageBytesDecoded;
  var app;
  List AppValue = [];

  Future<void> GETupiApp() async {
    final value = await CashfreePGSDK.getUPIApps();

    // if(value != null && value.length > 0) {
    //   _imageBytesDecoded = Base64Codec().decode(app["icon"]);
    // }

    for (var i = 0; i < value.length; i++) {
      // AppValue = value[i][""];
      var val = value[i];
      val["icon"] = base64.decode(val["icon"]);
      setState(() {
        AppValue.add(val);
        print(AppValue);
      });
    }
  }

  Future<void> cashFreeInitPaymentApp() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl,
      "orderNote": "orderNote",
      "appName": AppNameid,
      *//*"upi_vpa":"8696573851@ybl",*//*
      *//*"paymentOption":"upi",*//*
      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doUPIPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    *//* var finalType = cashFreeResList["type"];*//*
    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    *//*final snackBar2 = SnackBar(
     backgroundColor: Colors.red[900],
     content: Text(finalStatus  +  finalMessage ,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
   );

   ScaffoldMessenger.of(context).showSnackBar(snackBar2);*//*
  }

  Future<void> cashFreeInitPaymentRequest() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl, //addditionalparam
      "orderNote": "orderNote",
      "paymentOption": "upi",
      *//*"appName":_selectedApp["id"],*//*
      "upi_vpa": upiController.text,
      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    *//* var finalType = cashFreeResList["type"];*//*
    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    *//* final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text(finalStatus + finalMessage,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);*//*

    *//* CashfreePGSDK.doPayment(inputs)
        .then((value) => value?.forEach((key, value) {
    print("$key : $value");
    //Do something with the result
    }));*//*
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentLocation();
    detailss();
    remProfile();
    GETupiApp();
  }

  @override
  Widget build(BuildContext context) {
    void onTap() {
      setState(() {
        check = true;
        check1 = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check9 = false;

        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap1() {
      setState(() {
        check1 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap2() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = true;
        check3 = false;
        check4 = false;
        check9 = false;

        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap3() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = false;
        check3 = true;
        check9 = false;

        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap4() async {
      setState(() {
        check4 = true;
        check = false;
        check2 = false;
        check3 = false;
        check1 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check9 = false;

        check8 = false;
      });
    }

    void onTap5() async {
      setState(() {
        check5 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check1 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap6() async {
      setState(() {
        check6 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check1 = false;
        check7 = false;
        check8 = false;
        check9 = false;
      });
    }

    void onTap7() async {
      setState(() {
        check7 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check1 = false;
        check8 = false;
      });
    }

    void onTap8() async {
      setState(() {
        check8 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
        check9 = false;
      });
    }

    void onTap9() async {
      setState(() {
        check9 = true;
        check8 = false;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
      });
    }

    TextStyle style = TextStyle(fontSize: 12, color: PrimaryColor);

    *//* final List<Map> myProducts =
    List.generate(100000, (index) => {"id": index, "name": "Product $index"})
        .toList();*//*

    return Material(
        child: Scaffold(
          backgroundColor: TextColor,
          body: SingleChildScrollView(
            child: SafeArea(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          color: PrimaryColor,
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 10, right: 10, top: 15, bottom: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  child: Center(
                                      child: Text(
                                          getTranslated(context, 'Add Amount'),
                                          style: TextStyle(
                                              fontSize: 18, color: TextColor))),
                                ),
                                Container(
                                  margin: EdgeInsets.only(
                                    top: 5,
                                  ),
                                  child: Text(
                                    "\u{20B9} " + widget.amount,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 50,
                                        color: TextColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          color: PrimaryColor.withOpacity(0.8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 10, right: 10, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Trans. Charges Include GST",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: TextColor, fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upicharge2
                                                : check1
                                                ? widget.upicharge2
                                                : check2
                                                ? widget.creditcharge2
                                                : check3
                                                ? widget.debitcharge2
                                                : check4
                                                ? widget.netbankingcharge2 +
                                                " | " +
                                                widget
                                                    .axischarge2 +
                                                " | " +
                                                widget
                                                    .otherscharge2
                                                : check5
                                                ? widget
                                                .walletcharge2
                                                : check6
                                                ? widget
                                                .prepaidcharge2
                                                : "0.0",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                height: 35,
                                width: 1,
                                color: TextColor,
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 2, right: 2, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        getTranslated(context, 'Net Amount'),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 12, color: TextColor),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upinet3
                                                : check1
                                                ? widget.upinet3
                                                : check2
                                                ? widget.creditnet2
                                                : check3
                                                ? widget.debitnet2
                                                : check4
                                                ? widget.netbankingnet2 +
                                                " | " +
                                                widget
                                                    .axisnet2 +
                                                " | " +
                                                widget
                                                    .othersnet2
                                                : check5
                                                ? widget
                                                .walletnet2
                                                : check6
                                                ? widget
                                                .prepaidnet2
                                                : check7
                                                ? widget
                                                .amount
                                                : check8
                                                ? widget.amount
                                                : "0.0",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: TextColor,
                                                fontSize: 12),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Visibility(
                          visible: CashFreeUpiOptions == true ? false : true,
                          replacement: Container(
                            margin: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIAPP";
                                      viewVisible = true;
                                      viewVisible1 = false;
                                      payUrl = false;
                                      UpiGrid = true;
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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI APP",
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
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIREQ";
                                      viewVisible = false;
                                      viewVisible1 = true;
                                      payUrl = true;
                                      UpiGrid = false;
                                      *//* checkAepsOutlet();*//*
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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible1
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible1 ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible1 ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI Request",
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
                          ),
                          child: Container(
                            margin: EdgeInsets.only(top: 30, left: 10, right: 10),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap();
                                              },
                                              color1: check
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/UPI.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'UPI'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap1();
                                              },
                                              color1: check1
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check1
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check1
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/qr-code.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'QR Code'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap2();
                                              },
                                              color1: check2
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check2
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check2
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/creditCard.png',
                                                height: 38,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Credit Card'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap3();
                                              },
                                              color1: check3
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check3
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check3
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Debitcard.png',
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Debit Card01'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap6();
                                              },
                                              color1: check6
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check6
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check6
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/internationalCard.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "International Card",
                                            textAlign: TextAlign.center,
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap5();
                                              },
                                              color1: check5
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check5
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check5
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/wallets.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Wallets'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap4();
                                              },
                                              color1: check4
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check4
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check4
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/netBanking.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Net Banking'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap7();
                                              },
                                              color1: check7
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check7
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check7
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Distributor.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(
                                                context, 'Request Distributor'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap8();
                                              },
                                              color1: check8
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check8
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check8
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/reqToAdmin.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Request Admin'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 60,
                                      width: 60,
                                      child: PaymentsButtons(
                                        onPressed: () {
                                          onTap9();
                                        },
                                        color1: check9
                                            ? Colors.white
                                            : Colors.transparent,
                                        color2:
                                        check9 ? Colors.green : Colors.black38,
                                        color3: check9
                                            ? Colors.green
                                            : Colors.transparent,
                                        widget: Image.asset(
                                          'assets/pngImages/UPI.png',
                                          height: 35,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      ' Self UPI',
                                      style: style,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible: UpiGrid,
                          child: Container(
                            padding: EdgeInsets.all(10),
                            height: 500,
                            child: GridView.builder(
                                gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 100,
                                    childAspectRatio: 3 / 2,
                                    crossAxisSpacing: 50,
                                    mainAxisSpacing: 50),
                                itemCount: AppValue.length,
                                itemBuilder: (BuildContext ctx, index) {
                                  return AppValue.length == 0
                                      ? Container(
                                    height: 200,
                                    width: 200,
                                    child: Center(
                                        child: Text("No UPI APP Found")),
                                  )
                                      : GestureDetector(
                                    onTap: () {
                                      AppNameid = AppValue[index]["id"];
                                      cashFreeOrderId =
                                          uuid.v1().substring(0, 16);
                                      cashFreeGenrateToken(
                                          cashFreeOrderId, widget.amount);
                                    },
                                    child: Container(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                                child: Image.memory(
                                                  AppValue[index]["icon"],
                                                  fit: BoxFit.fill,
                                                )),
                                          ),
                                          Text(
                                            AppValue[index]["displayName"],
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ),
                        Visibility(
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
                                          margin:
                                          EdgeInsets.only(left: 10, right: 10),
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              padding: EdgeInsets.all(0),
                                              backgroundColor: SecondaryColor,
                                              shadowColor: Colors.transparent,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _isloading = true;
                                              });

                                              cashFreeOrderId =
                                                  uuid.v1().substring(0, 16);
                                              cashFreeGenrateToken(
                                                  cashFreeOrderId, widget.amount);
                                            },
                                            child: _isloading
                                                ? Center(
                                              child: SizedBox(
                                                height: 20,
                                                child:
                                                LinearProgressIndicator(
                                                  backgroundColor:
                                                  PrimaryColor,
                                                  valueColor:
                                                  AlwaysStoppedAnimation<
                                                      Color>(
                                                      Colors.white),
                                                ),
                                              ),
                                            )
                                                : Text("Pay",
                                                style: TextStyle(
                                                  color: TextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                )),
                                          )),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: MainButtonVisible,
                      child: Container(
                        child: Column(
                          children: [
                            Container(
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
                                  onPressed: () {
                                    check8
                                        ? Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToAdmin(
                                              adminamount: widget.amount,
                                            )))
                                        : check1
                                        ? upitrncheckFirst()
                                        : check2
                                        ? gatewaytype("CC")
                                        : //gatwaypay("CC"):
                                    check3
                                        ? gatewaytype("DC")
                                        : check5
                                        ? gatewaytype("WA")
                                        : check4
                                        ? gatewaytype("NB")
                                        : check
                                        ? chkUpistatus()
                                        : check9
                                        ? selfchkUpistatus()
                                        : check6
                                        ? internationcard()
                                        : Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToDistributor(
                                              distributeramount: widget.amount,
                                            )));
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
                                  )
                                      : Text(
                                    check9
                                        ? "Pay By Self UPI"
                                        : check
                                        ? getTranslated(
                                        context, 'Pay By UPI')
                                        : check1
                                        ? getTranslated(
                                        context, 'Pay By QR')
                                        : check2
                                        ? getTranslated(context,
                                        'Pay By Credit Card')
                                        : check3
                                        ? getTranslated(
                                        context,
                                        'Pay By Debit Card')
                                        : check4
                                        ? getTranslated(
                                        context,
                                        'Pay By Net Banking')
                                        : check5
                                        ? getTranslated(
                                        context,
                                        'Pay By Wallets')
                                        : check6
                                        ? getTranslated(
                                        context,
                                        'Pay By International Card')
                                        : check7
                                        ? getTranslated(
                                        context,
                                        'Request to Distributor')
                                        : check8
                                        ? getTranslated(context, 'Request to Admin')
                                        : getTranslated(context, 'Pay By UPI'),
                                    style: TextStyle(
                                        color: TextColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                )),
                            Container(
                              child: Row(
                                children: [
                                  BackButtons(
                                    btnText: getTranslated(context, 'back'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void Apitransitionsencrypt(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss) async {
    final storage = new FlutterSecureStorage();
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

    final encrypted1 = encrypter.encrypt(type, iv: iv);
    final encrypted2 = encrypter.encrypt(devtoke, iv: iv);
    final encrypted3 = encrypter.encrypt(lat, iv: iv);
    final encrypted4 = encrypter.encrypt(long, iv: iv);
    final encrypted5 = encrypter.encrypt(model, iv: iv);
    final encrypted6 = encrypter.encrypt(city, iv: iv);
    final encrypted7 = encrypter.encrypt(post, iv: iv);
    final encrypted8 = encrypter.encrypt(InternetTYPE, iv: iv);
    final encrypted9 = encrypter.encrypt(ip, iv: iv);
    final encrypted10 = encrypter.encrypt(addesss, iv: iv);

    String trnstpee = encrypted1.base64;
    String ipadde = encrypted2.base64;
    String typee = encrypted3.base64;
    String latt = encrypted4.base64;
    String longg = encrypted5.base64;
    String modell = encrypted6.base64;
    String city1 = encrypted7.base64;
    String pinn = encrypted8.base64;
    String inttypee = encrypted9.base64;
    String addrsss = encrypted10.base64;

    paymodegate(amount, trnstpee, ipadde, typee, latt, longg, modell, city1,
        pinn, inttypee, addrsss, keyencoded, viencoded);
  }

  getCurrentLocation() {
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.medium)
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

class PaymentsButtons extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget widget;
  final Color color1, color2, color3;
  const PaymentsButtons({
    Key key,
    this.onPressed,
    this.widget,
    this.color1,
    this.color2,
    this.color3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        fit: StackFit.loose,
        alignment: Alignment.center,
        children: [
          ConstrainedBox(
              constraints: BoxConstraints.tightFor(
                width: 100,
                height: 100,
              ),
              child: TextButton(
                style: ButtonStyle(
                    backgroundColor:
                    MaterialStateProperty.all(Colors.transparent),
                    shape: MaterialStateProperty.all(
                      BeveledRectangleBorder(
                          side: BorderSide(width: 1, color: color2)),
                    )),
                //  color: Colors.transparent,
                onPressed: onPressed,
                child: widget,
              )),
          Positioned(
            top: -1,
            right: -2,
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(100),
                  ),
                  color: color1,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: color3,
                )),
          ),
        ],
      ),
    );
  }
}*/





















/*
import 'dart:collection';
import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:cashfree_pg/cashfree_pg.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/IntroSliderPages/SliderImageText.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/Account.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/DebitcardPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/NetbankingPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPageDealerUpiId.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/phonepeupi.dart';
//import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/phonpeurl.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/qrCodePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/requestToAdmin.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/UpiPage.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../../CommanWidget/PhonePeUrl.dart';
import '../../../../../CommanWidget/Qrcode2.dart';
//import '../../../../../CommanWidget/Qrcodepage.dart';
import '../../dashboard.dart';
import 'CreditcardPage.dart';
import 'WalletPage.dart';
import 'enteramntqrcode.dart';
import 'requestToDistributor.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;

class PaymentOptions extends StatefulWidget {
  final String amount;
  String qrshow;
  String qrcode1;
  final String debitcharge2;
  final String debitnet2;
  final String prepaidcharge2;
  final String prepaidnet2;
  final String rupaycharge2;
  final String rupaynet2;
  final String creditcharge2;
  final String creditnet2;
  final String netbankingcharge2;
  final String netbankingnet2;
  final String amexcharge2;
  final String amexnet2;
  final String internationalcharge2;
  final String internationalnet2;
  final String walletcharge2;
  final String walletnet2;
  final String gatewaycharge2;
  final String gatewaynet2;
  final String upicharge2;
  final String upinet3;
  final String axischarge2;
  final String axisnet2;
  final String otherscharge2;
  final String othersnet2;

  PaymentOptions({
    Key key,
    this.amount,
    this.qrcode1,
    this.debitcharge2,
    this.debitnet2,
    this.prepaidcharge2,
    this.prepaidnet2,
    this.rupaycharge2,
    this.rupaynet2,
    this.creditcharge2,
    this.creditnet2,
    this.netbankingcharge2,
    this.netbankingnet2,
    this.amexcharge2,
    this.amexnet2,
    this.internationalcharge2,
    this.internationalnet2,
    this.walletcharge2,
    this.walletnet2,
    this.gatewaycharge2,
    this.gatewaynet2,
    this.upicharge2,
    this.upinet3,
    this.axischarge2,
    this.axisnet2,
    this.otherscharge2,
    this.othersnet2,
  }) : super(key: key);
  */
/*const PaymentOptions({
    Key keyz, this.amount,
  }) : super(key: key);*//*


  @override
  _PaymentOptionsState createState() => _PaymentOptionsState();
}

bool check = true;
bool check1 = false;
bool check2 = false;
bool check3 = false;
bool check4 = false;
bool check5 = false;
bool check6 = false;
bool check7 = false;
bool check8 = false;
bool check9 = false;
String text = "";

class _PaymentOptionsState extends State<PaymentOptions> {
  String upiid = "";
  String minamnt = "1";
  String maxamnt = "10";
  String name1 = "";
  String mobile1 = "";
  String email1 = "";
  String uniqid;
  String typee;
  String perdaylimit, uselimit, limitmessage;
  String dealerUpiid = "";
  String dealerCapping = "";

  var selfupistatus;
  var Merchantkey,
      Merchantid,
      USERID,
      Privatekey,
      txnsuccessUrl,
      txnfailureUrl,
      mrchname,
      merchemail,
      merchmobile;
  Position _currentPosition;
  String netname,
      ipadd,
      modelname,
      androidid,
      lat,
      long,
      city,
      address,
      postcode,
      status,
      _message;
  var statuss, marsalt;

  bool CashFreeUpiOptions = false;
  bool PhonepeUpiOptions = false;
  bool MainButtonVisible = true;
  bool viewVisible = true;
  bool viewVisible1 = false;
  bool payUrl = false;
  bool _isloading = false;
  bool _isloading2 = false;
  TextEditingController upiController = TextEditingController();
  String cashFreeType = "UPIAPP";
  String phonepeType = "UPIAPP";
  String phonepeMin, phonepeMax;

  String cashFreeMob,
      cashFreeEmail,
      cashFreeRetailer,
      cashFreeFirm,
      cashFreeUrl,
      cashFreeXclient,
      cashFreeSecret,
      cashFreeOrderId,
      cashFreeMin,
      cashFreeMax;

  String dealerUpiStatus, dealerAmmount, dealerId;

  Future<void> remProfile() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http(
        "api.ganeshpay.in", "/Retailer/api/v1.1/data/Rem_profile");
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
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var result = dataa1["data"];
      var keyy = dataa1["value1"];
      var vii = dataa1["value2"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted1 =
      encrypter.decrypt(encrypt.Encrypted.fromBase64(result), iv: iv);

      var data2 = json.decode(decrypted1);

      name1 = data2["Name"];
      mobile1 = data2["Mobile"];
      email1 = data2["Email"];

      final prefs = await SharedPreferences.getInstance();

      prefs.setString("name", name1);
      prefs.setString("email", email1);
      prefs.setString("mobi", mobile1);
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> gatewaytype(String type) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/Common/api/data/GatewayAuth", {
        "type": type,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        print(data);
        var resp = data["Response"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
          _isloading2 = false;
        });

        if (resp == "Success") {
          Merchantkey = data["Merchantkey"];
          Merchantid = data["Merchantid"];
          marsalt = data["MerchantSalt"];
          USERID = data["USERID"];
          Privatekey = data["Privatekey"];
          txnsuccessUrl = data["txnsuccessUrl"];
          txnfailureUrl = data["txnfailureUrl"];

          merchemail = data["email"];
          merchmobile = data["mobile"];
          mrchname = data["name"];

          if (type == "CC") {
            setState(() {
              typee = "CC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "CC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "DC") {
            setState(() {
              typee = "DC";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "DC", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "WA") {
            setState(() {
              typee = "WA";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "WA", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "NB") {
            setState(() {
              typee = "NB";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "NB", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          } else if (type == "UPI") {
            setState(() {
              typee = "UPI";
              uniqid = uuid.v1().substring(0, 16);
            });

            Apitransitionsencrypt(widget.amount, "UP", androidid, "lat", "long",
                modelname, "city", "postcode", netname, ipadd, "address");
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> paymodegate(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss,
      String value1,
      String value2) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/Common/api/data/sendgateway_request", {
        "txtamt": amount,
        "txnid": uniqid,
        "ddltypes": type,
        "Devicetoken": devtoke,
        "Latitude": lat,
        "Longitude": long,
        "ModelNo": model,
        "City": city,
        "PostalCode": post,
        "InternetTYPE": InternetTYPE,
        "IP": ip,
        "Addresss": addesss,
        "value1": value1,
        "value2": value2,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 15), onTimeout: () {
        setState(() {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),
                style: TextStyle(color: Colors.black),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        });
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        //var msz = data["txnid"];

        if (resp == "Success") {
          if (typee == "CC") {
            gatwaypay("CC");
          } else if (typee == "DC") {
            gatwaypay("DC");
          } else if (typee == "WA") {
            gatwaypay("WA");
          } else if (typee == "NB") {
            gatwaypay("NB");
          } else if (typee == "UPI") {
            gatwaypay("UPI");
          }
        } else {
          var msz = data["txnid"];

          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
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
  Future<void> chkUpistatus2() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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

  Future<void> chkUpistatus() async {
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
      if (active == "PAYU") {
        double payuamount = double.parse(widget.amount);
        double paymin = double.parse(payuMin);
        double paymaxx = double.parse(payuMax);

        if (payuamount >= paymin && payuamount <= paymaxx) {
          payUFisrt();
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${payuMin} To \u{20B9} ${payuMax}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else if (active == "CFREE") {
        cashfreeFisrt();
      } else if (active == "PHONEPE") {
        phonepeFisrt();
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
        upiid = data["VPAID"].toString();
        minamnt = data["Minamount"].toString();
        maxamnt = data["Maxamount"].toString();
        perdaylimit = data["PerdayLimit"].toString();
        uselimit = data["UpiUseLimit"].toString();
        limitmessage = data["PerdayLimitmsg"].toString();
        dealerUpiStatus = data["Dealer status"].toString();
        dealerUpiid = data["Dealer_VPAID"].toString();
        dealerCapping = data["Dealer_caption"].toString();

        double perday = double.parse(perdaylimit);
        double useday = double.parse(uselimit);

        double amount = double.parse(widget.amount);
        double min = double.parse(minamnt);
        double maxx = double.parse(maxamnt);
        double cappAmount = double.parse(dealerCapping);

        if (dealerUpiStatus == "true") {
          dealerAmmount = data["Dealer Balance"].toString();
          dealerId = data["Dealerid"].toString();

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

  void upitrncheckFirst() {
    setState(() {
      _isloading2 = true;
      upitrncheck2();
      //upitrncheck2();

      //Navigator.push(context, MaterialPageRoute(builder: (context) => Qrcode2(),));
    });
  }

  void cashfreeFisrt() {
    setState(() {
      _isloading2 = true;
      cashFreeStatus();
    });
  }

  void phonepeFisrt() {
    setState(() {
      _isloading2 = true;
      phnpeStatus();
    });
  }

  void payUFisrt() {
    setState(() {
      _isloading2 = true;
      gatewaytype("UPI");
    });
  }

  Future<void> remProfile2() async {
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
      var msg  =data["msg"];
      var name  =data["name"];
      var QR  =data["QR"];
      var qrstatus  =data["qrstatus"];
      if(name=="PAYTM" && msg=="OKss"){
        Navigator.push(context, MaterialPageRoute(builder: (context) => Qrcode2(amount:widget.amount,name:name),));
      } else{

      }
      setState(() {
        _isloading2 = false;
      });

      */
/* var msz=data["msg"];
      name=data["name"];
      var Qrstat=data["qrstatus"];
      var qr=data["QR"];
      if(Status==true || msz=="OK" ){
        if( Qrstat != "OK"){
          if(name=="ICICI" || name=="PAYU"){
            generateQr();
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
      }*//*

    } else {
      throw Exception('Failed to load themes');
    }
  }




  var name,id;
  bool statusss=false;
  Future<void> upitrncheck2() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "UPINEW/api/data/APIQrsts");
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
      List data = json.decode(response.body);
      for(int i=0;i<data.length;i++){
        name= data[i]["Name"];
        id = data[i]["Idno"];
        statusss = data[i]["Sts"];

        setState(() {
          name;
          id;
          statusss;
        });

        if(name=="PAYTM" && statusss==true ){
          upitrncheck3();
          break;
        }else if(name!="PAYTM" && statusss!=true || name!="RADIANT" && statusss!=true || name!="PAYU" && statusss!=true || name!="ICICI" && statusss!=true ){
          upitrncheck();
          break;
        }else{}
      }

    } else {
      throw Exception('Failed');
    }
  }

  Future<void> upitrncheck3() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/UPITRANSFERChekStatuss");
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

      setState(() {
        _isloading2 = false;
      });

      statuss = data["ShowQR"];
      var msz = data["msg"];

      if (statuss == "PRICEBASE") {
        var min = msz["minmium"].toString();
        var max = msz["maximium"].toString();

        double amount1 = double.parse(widget.amount);
        double min1 = double.parse(min);
        double maxx1 = double.parse(max);

        if (amount1 >= min1 && amount1 <= maxx1) {
          remProfile2();

          */
/* Navigator.push(context, MaterialPageRoute(builder: (_) => Qrwithamnt(minamnt: min,maxamnt: max,status: statuss,) ));
*//*


        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${min1} To \u{20B9} ${maxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {

      }
    } else {
      throw Exception('Failed');
    }
  }

  Future<void> upitrncheck() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/UPI/api/data/UPITRANSFERChekStatuss");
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

      setState(() {
        _isloading2 = false;
      });

      statuss = data["ShowQR"];
      var msz = data["msg"];

      if (statuss == "PRICEBASE") {
        var min = msz["minmium"].toString();
        var max = msz["maximium"].toString();

        double amount1 = double.parse(widget.amount);
        double min1 = double.parse(min);
        double maxx1 = double.parse(max);

        if (amount1 >= min1 && amount1 <= maxx1) {
          Qrcodestatus(widget.amount);

          */
/* Navigator.push(context, MaterialPageRoute(builder: (_) => Qrwithamnt(minamnt: min,maxamnt: max,status: statuss,) ));
*//*


        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${min1} To \u{20B9} ${maxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        Qrcodestatus("1");
      }
    } else {
      throw Exception('Failed');
    }
  }

  var qrshow, generatedid;
  String qrcode1, qrts;
  Future<void> Qrcodestatus(String amntaq) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "",
        {"amountqr": amntaq});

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
      var status = data["Status"];
      var msz = data["Message"];
      qrts = data["Success"];
      generatedid = data["GeneratedUniqueid"];
      qrcode1 = data["QRCODE"];
      //qrshow  = base64Decode(qrcode1);
      //qrshow = base64.decode(qrcode1);
      setState(() {
        _isloading2 = false;
      });
      if (status == "Success") {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => QRCodePage(
                  qramount: widget.amount,
                  qrcode1: qrcode1,
                  qrts: qrts,
                  qrshow: qrshow,
                  generatedid: generatedid,
                  status: statuss,
                )));
      } else if (msz == "Create") {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => QRCodePage(
                  qramount: widget.amount,
                  qrcode1: qrcode1,
                  qrts: qrts,
                  qrshow: qrshow,
                  generatedid: generatedid,
                  status: statuss,
                )));
      } else {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(msz,
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      }
    } else {
      throw Exception('Failed');
    }
  }

  var uuid = Uuid();

  void detailss() async {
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

  void internationcard() {
    setState(() {
      _isloading2 = false;
    });

    final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text("International Card Status is off" + " !!!",
          style: TextStyle(color: Colors.yellowAccent),
          textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);
  }

  static const platform = const MethodChannel('com.aasha/credoPay');

  Future<dynamic> gatwaypay(String type) async {
    try {
      final String result = await platform.invokeMethod('paygatway', {
        'type': type,
        'pyamount': widget.amount,
        'pysurl': txnsuccessUrl,
        'pyfurl': txnfailureUrl,
        'pykey': Merchantkey,
        'pysalt': marsalt,
        'pyname': mrchname,
        'pyemail': merchemail,
        'pymobile': merchmobile,
        'txnid': uniqid
      });
      print(result);

      if (result != null) {
        sendpgresponse(result);
      }
    } on PlatformException catch (e) {
      String _message = "Can't do native stuff ${e.message}.";
    }
  }

  void sendpgresponse(String sendresp) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http(
        "api.ganeshpay.in", "/PaymentGateway/api/data/Gatewayresponse");
    Map map = {
      "Response": sendresp,
    };

    String body = json.encode(map);

    http.Response response = await http.post(
      url,
      headers: {
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      print(dataa);
    } else {
      throw Exception('Failed');
    }
  }

  List _selectedApp = [];
  String cashToken;
  String applicationId;

  Future<void> phnpeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/phonepestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);
      print(response.statusCode);
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        phonepeMin = data["minmium"].toString();
        phonepeMax = data["maximium"].toString();
        print(data);
        setState(() {
          _isloading2 = false;
        });

        double phonepeam = double.parse(widget.amount);
        double phonepeMin1 = double.parse(phonepeMin);
        double phonepemaxx1 = double.parse(phonepeMax);

        if (phonepeam >= phonepeMin1 && phonepeam <= phonepemaxx1) {
          if (resp == "Success") {
            test(widget.amount);

            //    Navigator.push(context, MaterialPageRoute(builder: (_) => (amount: widget.amount,)));

            //  Navigator.push(context, MaterialPageRoute(builder: (_) => Phonepemainpage(amount: widget.amount,)));

          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${phonepeMin1} To \u{20B9} ${phonepemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> test(String amount) async {
    final storage = FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    // Include parameters in the URL
    final Uri url = Uri.http("api.ganeshpay.in",
        "/UPI/api/data/Phonepegateway", {"Amount":widget.amount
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
      var Status = data["Status"];
      var url = data["RESULT"];
      if (Status == true) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => PhonePeUrl(
                  url: url,
                )));
      }
      // Handle successful response here
    } else {
      // Handle unsuccessful response here
    }
  }

  Future<void> cashFreeStatus() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreestatus");
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["Status"];
        var msz = data["Message"];
        cashFreeMob = data["Mobile"];
        cashFreeEmail = data["Email"];
        cashFreeFirm = data["FrmName"];
        cashFreeUrl = data["url"];
        cashFreeSecret = data["xsecretkey"];
        cashFreeXclient = data["xclientid"];
        cashFreeMin = data["minmium"].toString();
        cashFreeMax = data["maximium"].toString();

        setState(() {
          _isloading2 = false;
        });

        double cashFreeam = double.parse(widget.amount);
        double cashfreemin1 = double.parse(cashFreeMin);
        double cashfreemaxx1 = double.parse(cashFreeMax);

        if (cashFreeam >= cashfreemin1 && cashFreeam <= cashfreemaxx1) {
          if (resp == "Success") {
            setState(() {
              MainButtonVisible = false;
              CashFreeUpiOptions = true;
              if (cashFreeType == "UPIAPP") {
                UpiGrid = true;
              } else {
                UpiGrid = false;
              }
            });
          } else {
            final snackBar2 = SnackBar(
              backgroundColor: Colors.red[900],
              content: Text(msz + " !!!",
                  style: TextStyle(color: Colors.yellowAccent),
                  textAlign: TextAlign.center),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar2);
          }
        } else {
          final snackBar = SnackBar(
            content: Text(
              'For UPI Amount Shold be between \u{20B9} ${cashfreemin1} To \u{20B9} ${cashfreemaxx1}  ',
              style: TextStyle(color: Colors.yellowAccent),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeGenrateToken(
      String cashFreeid, String cashFreeAmount) async {
    var url = new Uri.https("api.cashfree.com", "/api/v2/cftoken/order");

    Map map = {
      "orderId": cashFreeid,
      "orderAmount": cashFreeAmount,
      "orderCurrency": "INR",
    };

    String body = json.encode(map);

    final http.Response response = await http
        .post(
      url,
      headers: {
        'Accept': 'application/json',
        'x-client-id': cashFreeXclient,
        'x-client-secret': cashFreeSecret,
      },
      body: body,
    )
        .timeout(Duration(seconds: 15), onTimeout: () {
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
      var status = data["status"];
      var messaz = data["message"];
      cashToken = data["cftoken"];

      if (status == "OK") {
        cashFreeReturn(cashFreeid, widget.amount);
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

  Future<void> cashFreeReturn(String odrrr, String Ammmt) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri =
      new Uri.http("api.ganeshpay.in", "/UPI/api/data/cashfreeorder", {
        "orderid": odrrr,
        "amount": Ammmt,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["Message"];

        setState(() {
          _isloading = false;
        });

        if (resp == "Success") {
          if (cashFreeType == "UPIAPP") {
            cashFreeInitPaymentApp();
          } else {
            cashFreeInitPaymentRequest();
          }
        } else {
          final snackBar2 = SnackBar(
            backgroundColor: Colors.red[900],
            content: Text(msz + " !!!",
                style: TextStyle(color: Colors.yellowAccent),
                textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> cashFreeUpdateRes(String cfid, String camount, String cStatus,
      String respo, String bankrr) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try {
      var uri = new Uri.http(
          "api.ganeshpay.in", "/UPI/api/data/cashfreerespsave", {
        "cfid": cfid,
        "amount": camount,
        "paymentstatus": cStatus,
        "response	": respo,
        "bankrr": bankrr,
      });
      final http.Response response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 30), onTimeout: () {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });

      print(response);

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var resp = data["status"];
        var msz = data["response"].toString();

        if (resp == "SUCCESS") {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.success,
            text: "Add SuccessFully",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        } else {
          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.error,
            text: "Not Add",
            title: resp,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.red,
            onConfirmBtnTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Dashboard()));
            },
          );
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      print(e);
    }
  }

  String abc;
  Map<String, String> dataresponse;
  var cashFreeResList = {};
  var cashFreeAppList = {};
  bool UpiGrid = false;
  String AppNameid;

  final Map<int, String> planets = HashMap();

  Uint8List _imageBytesDecoded;
  var app;
  List AppValue = [];

  Future<void> GETupiApp() async {
    final value = await CashfreePGSDK.getUPIApps();

    // if(value != null && value.length > 0) {
    //   _imageBytesDecoded = Base64Codec().decode(app["icon"]);
    // }

    for (var i = 0; i < value.length; i++) {
      // AppValue = value[i][""];
      var val = value[i];
      val["icon"] = base64.decode(val["icon"]);
      setState(() {
        AppValue.add(val);
        print(AppValue);
      });
    }
  }

  Future<void> cashFreeInitPaymentApp() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl,
      "orderNote": "orderNote",
      "appName": AppNameid,
      */
/*"upi_vpa":"8696573851@ybl",*//*

      */
/*"paymentOption":"upi",*//*

      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doUPIPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    */
/* var finalType = cashFreeResList["type"];*//*

    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    */
/*final snackBar2 = SnackBar(
     backgroundColor: Colors.red[900],
     content: Text(finalStatus  +  finalMessage ,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
   );

   ScaffoldMessenger.of(context).showSnackBar(snackBar2);*//*

  }

  Future<void> cashFreeInitPaymentRequest() async {
    Map<String, String> inputs = {
      "orderId": cashFreeOrderId,
      "orderAmount": widget.amount,
      "customerName": cashFreeFirm,
      "orderCurrency": "INR",
      "appId": cashFreeXclient,
      "customerPhone": cashFreeMob,
      "customerEmail": cashFreeEmail,
      "stage": "PROD",
      "notifyUrl": cashFreeUrl, //addditionalparam
      "orderNote": "orderNote",
      "paymentOption": "upi",
      */
/*"appName":_selectedApp["id"],*//*

      "upi_vpa": upiController.text,
      "tokenData": cashToken,
    };

    final resp = await CashfreePGSDK.doPayment(inputs);

    resp?.forEach((key, value) {
      cashFreeResList[key] = value;
    });

    var finalStatus = cashFreeResList["txStatus"];
    var finalOrderId = cashFreeResList["orderId"];
    var finalMessage = cashFreeResList["txMsg"];
    */
/* var finalType = cashFreeResList["type"];*//*

    var finalAmmount = cashFreeResList["orderAmount"];
    var finalrefferId = cashFreeResList["referenceId"];

    if (finalStatus == "SUCCESS") {
      cashFreeUpdateRes(
          finalrefferId, finalAmmount, finalStatus, finalMessage, "");
    } else {
      cashFreeUpdateRes(
          finalOrderId, widget.amount, finalStatus, finalMessage, "");
    }

    */
/* final snackBar2 = SnackBar(
      backgroundColor: Colors.red[900],
      content: Text(finalStatus + finalMessage,style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar2);*//*


    */
/* CashfreePGSDK.doPayment(inputs)
        .then((value) => value?.forEach((key, value) {
    print("$key : $value");
    //Do something with the result
    }));*//*

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentLocation();
    detailss();
    remProfile();
    GETupiApp();
  }

  @override
  Widget build(BuildContext context) {
    void onTap() {
      setState(() {
        check = true;
        check1 = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check9 = false;

        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap1() {
      setState(() {
        check1 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap2() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = true;
        check3 = false;
        check4 = false;
        check9 = false;

        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap3() async {
      setState(() {
        check1 = false;
        check = false;
        check2 = false;
        check3 = true;
        check9 = false;

        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check8 = false;
      });
    }

    void onTap4() async {
      setState(() {
        check4 = true;
        check = false;
        check2 = false;
        check3 = false;
        check1 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check9 = false;

        check8 = false;
      });
    }

    void onTap5() async {
      setState(() {
        check5 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check1 = false;
        check6 = false;
        check9 = false;

        check7 = false;
        check8 = false;
      });
    }

    void onTap6() async {
      setState(() {
        check6 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check1 = false;
        check7 = false;
        check8 = false;
        check9 = false;
      });
    }

    void onTap7() async {
      setState(() {
        check7 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check9 = false;

        check1 = false;
        check8 = false;
      });
    }

    void onTap8() async {
      setState(() {
        check8 = true;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
        check9 = false;
      });
    }

    void onTap9() async {
      setState(() {
        check9 = true;
        check8 = false;
        check = false;
        check2 = false;
        check3 = false;
        check4 = false;
        check5 = false;
        check6 = false;
        check7 = false;
        check1 = false;
      });
    }

    TextStyle style = TextStyle(fontSize: 12, color: PrimaryColor);

    */
/* final List<Map> myProducts =
    List.generate(100000, (index) => {"id": index, "name": "Product $index"})
        .toList();*//*


    return Material(
        child: Scaffold(
          backgroundColor: TextColor,
          body: SingleChildScrollView(
            child: SafeArea(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          color: PrimaryColor,
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 10, right: 10, top: 15, bottom: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  child: Center(
                                      child: Text(
                                          getTranslated(context, 'Add Amount'),
                                          style: TextStyle(
                                              fontSize: 18, color: TextColor))),
                                ),
                                Container(
                                  margin: EdgeInsets.only(
                                    top: 5,
                                  ),
                                  child: Text(
                                    "\u{20B9} " + widget.amount,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 50,
                                        color: TextColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          color: PrimaryColor.withOpacity(0.8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 10, right: 10, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Trans. Charges Include GST",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: TextColor, fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upicharge2
                                                : check1
                                                ? widget.upicharge2
                                                : check2
                                                ? widget.creditcharge2
                                                : check3
                                                ? widget.debitcharge2
                                                : check4
                                                ? widget.netbankingcharge2 +
                                                " | " +
                                                widget
                                                    .axischarge2 +
                                                " | " +
                                                widget
                                                    .otherscharge2
                                                : check5
                                                ? widget
                                                .walletcharge2
                                                : check6
                                                ? widget
                                                .prepaidcharge2
                                                : "0.0",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                height: 35,
                                width: 1,
                                color: TextColor,
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 8, left: 2, right: 2, bottom: 8),
                                  child: Column(
                                    children: [
                                      Text(
                                        getTranslated(context, 'Net Amount'),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 12, color: TextColor),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "\u{20B9}",
                                            style: TextStyle(
                                                color: TextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            check
                                                ? widget.upinet3
                                                : check1
                                                ? widget.upinet3
                                                : check2
                                                ? widget.creditnet2
                                                : check3
                                                ? widget.debitnet2
                                                : check4
                                                ? widget.netbankingnet2 +
                                                " | " +
                                                widget
                                                    .axisnet2 +
                                                " | " +
                                                widget
                                                    .othersnet2
                                                : check5
                                                ? widget
                                                .walletnet2
                                                : check6
                                                ? widget
                                                .prepaidnet2
                                                : check7
                                                ? widget
                                                .amount
                                                : check8
                                                ? widget.amount
                                                : "0.0",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: TextColor,
                                                fontSize: 12),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Visibility(
                          visible: CashFreeUpiOptions == true ? false : true,
                          replacement: Container(
                            margin: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIAPP";
                                      viewVisible = true;
                                      viewVisible1 = false;
                                      payUrl = false;
                                      UpiGrid = true;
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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI APP",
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
                                  onTap: () {
                                    setState(() {
                                      cashFreeType = "UPIREQ";
                                      viewVisible = false;
                                      viewVisible1 = true;
                                      payUrl = true;
                                      UpiGrid = false;
                                      */
/* checkAepsOutlet();*//*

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
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(50))),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          viewVisible1
                                              ? Icons.check_circle
                                              : Icons.check_circle,
                                          color: SecondaryColor,
                                          size: viewVisible1 ? 19 : 0,
                                        ),
                                        SizedBox(
                                          width: viewVisible1 ? 5 : 0,
                                        ),
                                        Container(
                                          child: Text(
                                            "UPI Request",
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
                          ),
                          child: Container(
                            margin: EdgeInsets.only(top: 30, left: 10, right: 10),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap();
                                              },
                                              color1: check
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/UPI.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'UPI'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap1();
                                              },
                                              color1: check1
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check1
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check1
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/qr-code.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'QR Code'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap2();
                                              },
                                              color1: check2
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check2
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check2
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/creditCard.png',
                                                height: 38,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Credit Card'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap3();
                                              },
                                              color1: check3
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check3
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check3
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Debitcard.png',
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Debit Card01'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap6();
                                              },
                                              color1: check6
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check6
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check6
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/internationalCard.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "International Card",
                                            textAlign: TextAlign.center,
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap5();
                                              },
                                              color1: check5
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check5
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check5
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/wallets.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Wallets'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap4();
                                              },
                                              color1: check4
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check4
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check4
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/netBanking.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Net Banking'),
                                            style: style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap7();
                                              },
                                              color1: check7
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check7
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check7
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/Distributor.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(
                                                context, 'Request Distributor'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 60,
                                            width: 60,
                                            child: PaymentsButtons(
                                              onPressed: () {
                                                onTap8();
                                              },
                                              color1: check8
                                                  ? Colors.white
                                                  : Colors.transparent,
                                              color2: check8
                                                  ? Colors.green
                                                  : Colors.black38,
                                              color3: check8
                                                  ? Colors.green
                                                  : Colors.transparent,
                                              widget: Image.asset(
                                                'assets/pngImages/reqToAdmin.png',
                                                height: 35,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            getTranslated(context, 'Request Admin'),
                                            style: style,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 60,
                                      width: 60,
                                      child: PaymentsButtons(
                                        onPressed: () {
                                          onTap9();
                                        },
                                        color1: check9
                                            ? Colors.white
                                            : Colors.transparent,
                                        color2:
                                        check9 ? Colors.green : Colors.black38,
                                        color3: check9
                                            ? Colors.green
                                            : Colors.transparent,
                                        widget: Image.asset(
                                          'assets/pngImages/UPI.png',
                                          height: 35,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      ' Self UPI',
                                      style: style,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible: UpiGrid,
                          child: Container(
                            padding: EdgeInsets.all(10),
                            height: 500,
                            child: GridView.builder(
                                gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 100,
                                    childAspectRatio: 3 / 2,
                                    crossAxisSpacing: 50,
                                    mainAxisSpacing: 50),
                                itemCount: AppValue.length,
                                itemBuilder: (BuildContext ctx, index) {
                                  return AppValue.length == 0
                                      ? Container(
                                    height: 200,
                                    width: 200,
                                    child: Center(
                                        child: Text("No UPI APP Found")),
                                  )
                                      : GestureDetector(
                                    onTap: () {
                                      AppNameid = AppValue[index]["id"];
                                      cashFreeOrderId =
                                          uuid.v1().substring(0, 16);
                                      cashFreeGenrateToken(
                                          cashFreeOrderId, widget.amount);
                                    },
                                    child: Container(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                                child: Image.memory(
                                                  AppValue[index]["icon"],
                                                  fit: BoxFit.fill,
                                                )),
                                          ),
                                          Text(
                                            AppValue[index]["displayName"],
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ),
                        Visibility(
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
                                          margin:
                                          EdgeInsets.only(left: 10, right: 10),
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              padding: EdgeInsets.all(0),
                                              backgroundColor: SecondaryColor,
                                              shadowColor: Colors.transparent,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _isloading = true;
                                              });

                                              cashFreeOrderId =
                                                  uuid.v1().substring(0, 16);
                                              cashFreeGenrateToken(
                                                  cashFreeOrderId, widget.amount);
                                            },
                                            child: _isloading
                                                ? Center(
                                              child: SizedBox(
                                                height: 20,
                                                child:
                                                LinearProgressIndicator(
                                                  backgroundColor:
                                                  PrimaryColor,
                                                  valueColor:
                                                  AlwaysStoppedAnimation<
                                                      Color>(
                                                      Colors.white),
                                                ),
                                              ),
                                            )
                                                : Text("Pay",
                                                style: TextStyle(
                                                  color: TextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                )),
                                          )),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: MainButtonVisible,
                      child: Container(
                        child: Column(
                          children: [
                            Container(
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
                                  onPressed: () {
                                    check8
                                        ? Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToAdmin(
                                              adminamount: widget.amount,
                                            )))
                                        : check1
                                        ? upitrncheckFirst()
                                        : check2
                                        ? gatewaytype("CC")
                                        : //gatwaypay("CC"):
                                    check3
                                        ? gatewaytype("DC")
                                        : check5
                                        ? gatewaytype("WA")
                                        : check4
                                        ? gatewaytype("NB")
                                        : check
                                        ? chkUpistatus()
                                        : check9
                                        ? selfchkUpistatus()
                                        : check6
                                        ? internationcard()
                                        : Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => RequestToDistributor(
                                              distributeramount: widget.amount,
                                            )));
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
                                  )
                                      : Text(
                                    check9
                                        ? "Pay By Self UPI"
                                        : check
                                        ? getTranslated(
                                        context, 'Pay By UPI')
                                        : check1
                                        ? getTranslated(
                                        context, 'Pay By QR')
                                        : check2
                                        ? getTranslated(context,
                                        'Pay By Credit Card')
                                        : check3
                                        ? getTranslated(
                                        context,
                                        'Pay By Debit Card')
                                        : check4
                                        ? getTranslated(
                                        context,
                                        'Pay By Net Banking')
                                        : check5
                                        ? getTranslated(
                                        context,
                                        'Pay By Wallets')
                                        : check6
                                        ? getTranslated(
                                        context,
                                        'Pay By International Card')
                                        : check7
                                        ? getTranslated(
                                        context,
                                        'Request to Distributor')
                                        : check8
                                        ? getTranslated(context, 'Request to Admin')
                                        : getTranslated(context, 'Pay By UPI'),
                                    style: TextStyle(
                                        color: TextColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                )),
                            Container(
                              child: Row(
                                children: [
                                  BackButtons(
                                    btnText: getTranslated(context, 'back'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void Apitransitionsencrypt(
      String amount,
      String type,
      String devtoke,
      String lat,
      String long,
      String model,
      String city,
      String post,
      String InternetTYPE,
      String ip,
      String addesss) async {
    final storage = new FlutterSecureStorage();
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

    final encrypted1 = encrypter.encrypt(type, iv: iv);
    final encrypted2 = encrypter.encrypt(devtoke, iv: iv);
    final encrypted3 = encrypter.encrypt(lat, iv: iv);
    final encrypted4 = encrypter.encrypt(long, iv: iv);
    final encrypted5 = encrypter.encrypt(model, iv: iv);
    final encrypted6 = encrypter.encrypt(city, iv: iv);
    final encrypted7 = encrypter.encrypt(post, iv: iv);
    final encrypted8 = encrypter.encrypt(InternetTYPE, iv: iv);
    final encrypted9 = encrypter.encrypt(ip, iv: iv);
    final encrypted10 = encrypter.encrypt(addesss, iv: iv);

    String trnstpee = encrypted1.base64;
    String ipadde = encrypted2.base64;
    String typee = encrypted3.base64;
    String latt = encrypted4.base64;
    String longg = encrypted5.base64;
    String modell = encrypted6.base64;
    String city1 = encrypted7.base64;
    String pinn = encrypted8.base64;
    String inttypee = encrypted9.base64;
    String addrsss = encrypted10.base64;

    paymodegate(amount, trnstpee, ipadde, typee, latt, longg, modell, city1,
        pinn, inttypee, addrsss, keyencoded, viencoded);
  }

  getCurrentLocation() {
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.medium)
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

class PaymentsButtons extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget widget;
  final Color color1, color2, color3;
  const PaymentsButtons({
    Key key,
    this.onPressed,
    this.widget,
    this.color1,
    this.color2,
    this.color3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        fit: StackFit.loose,
        alignment: Alignment.center,
        children: [
          ConstrainedBox(
              constraints: BoxConstraints.tightFor(
                width: 100,
                height: 100,
              ),
              child: TextButton(
                style: ButtonStyle(
                    backgroundColor:
                    MaterialStateProperty.all(Colors.transparent),
                    shape: MaterialStateProperty.all(
                      BeveledRectangleBorder(
                          side: BorderSide(width: 1, color: color2)),
                    )),
                //  color: Colors.transparent,
                onPressed: onPressed,
                child: widget,
              )),
          Positioned(
            top: -1,
            right: -2,
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(100),
                  ),
                  color: color1,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: color3,
                )),
          ),
        ],
      ),
    );
  }
}
*/
