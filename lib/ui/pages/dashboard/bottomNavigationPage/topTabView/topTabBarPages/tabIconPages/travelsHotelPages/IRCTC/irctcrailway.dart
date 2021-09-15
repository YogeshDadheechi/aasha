import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';

import '../../../../../../dashboard.dart';

class IrctcRailway extends StatefulWidget {
  const IrctcRailway({Key key}) : super(key: key);

  @override
  _IrctcRailwayState createState() => _IrctcRailwayState();
}

class _IrctcRailwayState extends State<IrctcRailway> {

  TextEditingController _firstname = TextEditingController();
  TextEditingController _lastname = TextEditingController();
  TextEditingController _mobilenum = TextEditingController();
  TextEditingController _firmname = TextEditingController();
  TextEditingController _address = TextEditingController();
  TextEditingController _emailid = TextEditingController();
  TextEditingController _pannumber = TextEditingController();
  TextEditingController _secondarynum = TextEditingController();
  TextEditingController _secondaryemail = TextEditingController();
  TextEditingController _gstnum = TextEditingController();
  TextEditingController _pincode = TextEditingController();
  TextEditingController _charge = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Material(
      child: AppBarWidget(
        title: Text("Train Booking"),
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(
                    10,
                  ),
                  decoration: BoxDecoration(
                    color: PrimaryColor.withOpacity(0.8),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          top: 0,
                          left: 0,
                          bottom: 10,
                          right: 0,
                        ),
                        decoration: BoxDecoration(),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 1,
                                      color: TextColor,
                                    ),
                                    borderRadius: const BorderRadius.all(
                                      const Radius.circular(50.0),
                                    ),
                                    color: TextColor),
                                child: Image.asset(
                                  'assets/pngImages/train.png',
                                  width: 40,
                                )),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text("Add Passanger Details",
                        style: TextStyle(
                          color: TextColor,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _firstname,
                              readOnly: true,
                              enabled: false,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "First Name",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _lastname,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Last Name",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.number,
                              controller: _mobilenum,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Mobile Number",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              maxLength: 10,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _emailid,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Email Id",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _address,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Address",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  padding:
                  EdgeInsets.only(top: 0, left: 10, right: 10,bottom: 8),
                  child: Column(
                    children: [
                      OutlineButton(
                        onPressed: null,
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
                                  "State",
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
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                  EdgeInsets.only(top: 0, left: 10, right: 10,bottom: 8),
                  child: Column(
                    children: [
                      OutlineButton(
                        onPressed: null,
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
                                  "District",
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
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _firmname,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Firm Name",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _charge,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Charge",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _pannumber,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Pan Card Number",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              maxLength: 10,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.number,
                              controller: _pincode,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Pin Code",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _gstnum,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Gst Number",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.number,
                              controller: _secondarynum,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Secondary Number",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              maxLength: 10,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        child: Column(
                          children: [
                            TextFormField(
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              keyboardType: TextInputType.text,
                              controller: _secondaryemail,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: PrimaryColor)),
                                isDense: true,
                                isCollapsed: true,
                                contentPadding: EdgeInsets.fromLTRB(15, 16, 8, 16),
                                labelText: "Secondary Email",
                                labelStyle: TextStyle(color: PrimaryColor),
                                hintStyle: TextStyle(color: PrimaryColor),
                              ),
                              cursorColor: Colors.black,
                              maxLength: 10,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(height: 15,),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(child: MainButton(
                      color: SecondaryColor,
                      btnText:getTranslated(context, 'Submit'),
                      style: TextStyle(color: TextColor),
                      onPressed: (){
                        //Navigator.push(context, MaterialPageRoute(builder: (_) => BusBookingList()));
                      },
                    ))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
