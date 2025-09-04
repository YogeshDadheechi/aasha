//@dart =2.9
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';


class TestPage extends StatefulWidget {
  const TestPage({Key key}) : super(key: key);

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {


  Uint8List showqr;
  var qrcode1 = "";

  Future<void> showqrcode() async {


    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Transfer",{
      "amountqr":"15"
    });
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
      var status1 = data["Status"];
      var msz1 = data["Message"];
      var charge1 = data["charge"];
      var min1 = data["min"];
      qrcode1 = data["QRCODE"];

      showqr = base64.decode(qrcode1);


      setState(() {
        showqr;
      });


    } else {
      throw Exception('Failed to load themes');
    }

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showqrcode();
  }


  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Image.memory(showqr),
        ),
      ),
    );
  }
}
