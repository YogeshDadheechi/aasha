import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/IntroSliderPages/AppSignUpButton.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/login/join.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'package:http/http.dart' as http;
import 'package:sms_autofill/sms_autofill.dart';


class AppLoginButton extends StatefulWidget {
  const AppLoginButton({Key key}) : super(key: key);

  @override
  _AppLoginButtonState createState() => _AppLoginButtonState();
}

class _AppLoginButtonState extends State<AppLoginButton> {

  Future<void> generatesig(String signature) async {

    var uri = new Uri.http("api.vastwebindia.com", "/Common/api/data/App_Signiture_WebsiteUpdate", {
      "appSignitureencript": signature,
    });
    final http.Response response = await http.post(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer',
      },
    );
    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);

      setState(() {
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
      });


    } else {

      throw Exception('Failed');
    }


  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            // ignore: deprecated_member_use
            child: MainButton(btnText: getTranslated(context, 'Login'),color: SecondaryColor,
              onPressed: () async {
              /*Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));*/

              final signature = await SmsAutoFill().getAppSignature;
              generatesig(signature);

            },),
          ),
          Container(
            padding: EdgeInsets.only(left: 20,right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(getTranslated(context, 'Version'),
                  style: TextStyle(color: Colors.white),),
                TextButtons(
                  onPressed:  () {
                    Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (context) => JoinPage()));
                  },
                  textButtonText:getTranslated(context, 'notaccount'),
                  buttonText: getTranslated(context, 'Sign Up'),
                  textButtonStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          )

        ],
      ),
    );
  }
}
