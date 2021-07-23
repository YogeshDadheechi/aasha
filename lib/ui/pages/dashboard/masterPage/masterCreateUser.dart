import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterDashboard.dart';
import 'package:myapp/ui/pages/login/join.dart';
import 'package:http/http.dart' as http;


class MasterCreateUser extends StatefulWidget {
  const MasterCreateUser({Key key}) : super(key: key);

  @override
  _MasterCreateUserState createState() => _MasterCreateUserState();
}

class _MasterCreateUserState extends State<MasterCreateUser> {
  TextEditingController nameController = TextEditingController();
  TextEditingController firmController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController panController = TextEditingController();
  TextEditingController aadharController = TextEditingController();
  TextEditingController gstController = TextEditingController();
  TextEditingController cappingController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  bool valuefirst = false;
  bool valuesecond = false;
  bool _isVisible = false;
  int _value = 1;
  int _values = 1;
  List statename = [];

  String stname = "";

  List statesList;
  List districtlist;
  String _myState;
  String _mydis;

  var status,msz;

  Future<void> statelist() async {


    String token = "";

    var url = new Uri.http("api.vastwebindia.com", "/api/data/statelist");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);

      setState(() {
        statesList = dataa;
      });

    } else {
      throw Exception('Failed');
    }


  }

  Future<void> distrilist(String code) async {


    String token = "";

    var url1 = new Uri.http("api.vastwebindia.com", "/api/data/districtList", {
      "stateid": code,
    });
    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);

      setState(() {
        districtlist = dataa;
      });

    } else {
      throw Exception('Failed');
    }


  }

  bool _obscureText = true;

  String _password;
  bool _isloading = false;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(

      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),

      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Container(
              child: Form(
                autovalidateMode: AutovalidateMode.always, key: _formKey,
                child: Column(
                  children: [
                    SignInInput(
                      controller: nameController,
                      labelName: "User Name",

                    ),
                    SignInInput(
                      controller: firmController,
                      labelName: "Firm Name",

                    ),
                    SignInInput(
                      controller: numberController,
                      labelName: "Mobile No.",
                    ),
                    SignInInput(
                      controller: emailController,
                      labelName: "Email",
                    ),
                    SignInInput(
                      controller: panController,
                      labelName: "Pancard",

                    ),
                    SignInInput(
                      controller: aadharController,
                      labelName: "Aadhar Card",

                    ),
                    SignInInput(
                      controller: gstController,
                      labelName: "Gst Number",

                    ),
                    SignInInput(
                      controller: cappingController,
                      labelName: "Capping",

                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10, left: 10, right: 10),
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Select State",
                          contentPadding: EdgeInsets.fromLTRB(10, 18, 10, 18),
                        ),
                        items:statesList?.map((item) {
                          return new DropdownMenuItem(
                            child:   Text(item['State Name']),
                            value: item['Sate Id'].toString(),
                          );
                        })?.toList() ??
                            [],
                        onChanged: (String val) {

                          setState(() {
                            _myState = val;
                            distrilist(_myState);
                          });

                        },
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10, left: 10, right: 10),
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Select Distric",
                          contentPadding: EdgeInsets.fromLTRB(10, 18, 10, 18),
                        ),
                        items:districtlist?.map((item) {
                          return new DropdownMenuItem(
                            child: new Text(item['Dist Name']),
                            value: item['Dist Id'].toString(),
                          );
                        })?.toList() ??
                            [],
                        onChanged: (String val) {

                          setState(() {
                            _mydis = val;
                          });

                        },
                      ),
                    ),
                    SignInInput(
                      controller: pincodeController,
                      labelName: "Pin Code",
                    ),
                    InputTextField(
                      controller: passwordController,
                      label: "Password",
                      labelStyle: TextStyle(
                        color: PrimaryColor,
                      ),
                      borderSide: BorderSide(width: 5, color: PrimaryColor),


                      iButton: IconButton(
                          onPressed: () {
                            _toggle();
                          },
                          icon: Icon(_obscureText
                              ? Icons.visibility_off
                              : Icons.visibility)),
                      suffixStyle: const TextStyle(color: Colors.blue),
                      onSaved: (val) => _password = val,
                      obscureText: _obscureText,
                    ),

                    SignInInput(
                      controller: addressController,
                      labelName: "Address",
                    ),
                  ],
                ),
              ),
            ),
            Container(
                height: 50,
                margin: EdgeInsets.fromLTRB(10, 20, 10, 0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Theme.of(context).accentColor,
                    Theme.of(context).primaryColor
                  ]),
                  borderRadius: const BorderRadius.all(
                    const Radius.circular(5.0),
                  ),
                ),
                child:
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.all(15),
                        backgroundColor:SecondaryColor ,
                        shadowColor:Colors.transparent,
                      ),
                      onPressed:(){

                      },
                      child: _isloading ? Center(child: SizedBox(height: 20, child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                      ),) : Text(
                          "Create User",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          )
                      ),
                    ),
                  ),
                ])),
            Container(
                margin: EdgeInsets.only(left: 10,bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    BackButtons(
                      btnText: "Back",
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
