import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterSellToken.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterTokenPurchase.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

import '../DealerMainPage.dart';

class MasterToken extends StatefulWidget {
  const MasterToken({Key key}) : super(key: key);

  @override
  _MasterTokenState createState() => _MasterTokenState();
}

class _MasterTokenState extends State<MasterToken> {

  bool isVisible = false ;
  bool issVisible = true ;


  int selectedIndex = 0;
  static List<StatefulWidget> _widgetOptions = [
    MasterPurchaseToken(),
    MasterSellToken(),
  ];
  bool firstTap = true;
  bool secondTap = false;
  bool onTap = true;
  bool onTap1 = false;

  void changeLay(int number) {
    if (number == 1) {
      setState(() {
        firstTap = true;
        secondTap = false;
        selectedIndex = 0;
      });
    } else if (number == 2) {
      setState(() {
        secondTap = true;
        firstTap = false;
        selectedIndex = 1;
      });
    }
  }

  TextStyle tabTextStyle= TextStyle(fontSize: 14,color: Colors.white);
  TextStyle tabTextStyle2= TextStyle(fontSize: 14,color: Colors.white);
  @override
  Widget build(BuildContext context) {
    TextStyle style = TextStyle(color: Colors.white, fontSize: 16);
    TextStyle labelStyle = TextStyle(
      color: PrimaryColor,
      fontSize: 14,
    );
    Color color = PrimaryColor;
    return AppBarWidget(
      title: LeftAppBar(
        topText: "Purchase Use Token",
        selectedItemName: "Now Remain",
        sellName: "'50'",
      ),

      body: SingleChildScrollView(
        child: StickyHeader(
            header: Container(
              color: PrimaryColor.withOpacity(0.8),
              child: Column(
                children: [

                  Visibility(
                    visible: issVisible,
                    child: Container(
                      clipBehavior: Clip.none,
                      margin: EdgeInsets.only(
                          left: 10, right: 10, top: 10, bottom: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              maxLength: 10,
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              inputFormatters: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                filled: true,
                                focusedBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                contentPadding: EdgeInsets.only(
                                    left: 10,
                                    right: 16,
                                    top: 14.5,
                                    bottom: 14.5),
                                hintText: "Enter Token",
                                labelStyle: labelStyle,
                                fillColor: Colors.white,
                                hintStyle: labelStyle,
                              ),
                              style: TextStyle(
                                color: PrimaryColor,
                                fontSize: 18,
                              ),
                              onChanged: (value){
                                setState(() {
                                  if(value.length > 9){
                                    setState(() {
                                      if (onTap == true) {
                                        setState(() {

                                        });
                                      }
                                    });
                                  }
                                  else if(value.length < 11){
                                    setState(() {
                                      if (onTap1 == true) {
                                        setState(() {
                                          onTap1 = false;
                                          onTap = true;
                                        });
                                      }
                                    });
                                  }
                                });

                              },
                            ),
                          ),
                          Container(
                              width: 150,
                              margin: EdgeInsets.only(
                                right: 2,
                                top: 1,
                                bottom: 1,
                              ),
                              decoration: BoxDecoration(
                                border:
                                Border.all(width: 1, color: SecondaryColor),
                                color: SecondaryColor,
                              ),
                              child: TextButton(
                                style: ButtonStyle(
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                        side: BorderSide(
                                            width: 0,
                                            color: Colors.transparent)),
                                  ),
                                  padding: MaterialStateProperty.all(
                                      EdgeInsets.zero),
                                ),
                                child: onTap1
                                    ? Visibility(
                                  visible: onTap1,
                                  maintainSize: false,
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                                    : Visibility(
                                  visible: onTap,
                                  maintainSize: false,
                                  child: Text(
                                    "Go To Purchase".toUpperCase(),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (onTap == true) {

                                    }
                                  });
                                },
                              )),
                        ],
                      ),
                    ),
                  ),

                  Visibility(
                    visible: isVisible,
                    child: Container(
                      clipBehavior: Clip.none,
                      margin: EdgeInsets.only(
                          left: 10, right: 10, top: 10, bottom: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              maxLength: 10,
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              inputFormatters: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                filled: true,
                                focusedBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                contentPadding: EdgeInsets.only(
                                    left: 10,
                                    right: 16,
                                    top: 14.5,
                                    bottom: 14.5),
                                hintText: "Select Distributor",
                                labelStyle: labelStyle,
                                fillColor: Colors.white,
                                hintStyle: labelStyle,
                              ),
                              style: TextStyle(
                                color: PrimaryColor,
                                fontSize: 18,
                              ),
                              onChanged: (value){
                                setState(() {
                                  if(value.length > 9){
                                    setState(() {
                                      if (onTap == true) {
                                        setState(() {

                                        });
                                      }
                                    });
                                  }
                                  else if(value.length < 11){
                                    setState(() {
                                      if (onTap1 == true) {
                                        setState(() {
                                          onTap1 = false;
                                          onTap = true;
                                        });
                                      }
                                    });
                                  }
                                });

                              },
                            ),
                          ),
                          Container(
                              width: 50,
                              margin: EdgeInsets.only(
                                right: 2,
                                top: 1,
                                bottom: 1,
                              ),
                              decoration: BoxDecoration(
                                border:
                                Border.all(width: 1, color: SecondaryColor),
                                color: SecondaryColor,
                              ),
                              child: TextButton(
                                style: ButtonStyle(
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                        side: BorderSide(
                                            width: 0,
                                            color: Colors.transparent)),
                                  ),
                                  padding: MaterialStateProperty.all(
                                      EdgeInsets.zero),
                                ),
                                child: onTap1
                                    ? Visibility(
                                  visible: onTap1,
                                  maintainSize: false,
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                                    : Visibility(
                                  visible: onTap,
                                  maintainSize: false,
                                  child: Icon(Icons.arrow_drop_down_sharp,
                                  color: Colors.white,
                                  size: 40,)
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (onTap == true) {

                                    }
                                  });
                                },
                              )),
                        ],
                      ),
                    ),
                  ),

                  Visibility(
                    visible: isVisible,
                    child: Container(
                      clipBehavior: Clip.none,
                      margin: EdgeInsets.only(
                          left: 10, right: 10, top: 5, bottom: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              maxLength: 10,
                              buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                              inputFormatters: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                filled: true,
                                focusedBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(width: 1, color: SecondaryColor),
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                contentPadding: EdgeInsets.only(
                                    left: 10,
                                    right: 16,
                                    top: 14.5,
                                    bottom: 14.5),
                                hintText: "Enter Token",
                                labelStyle: labelStyle,
                                fillColor: Colors.white,
                                hintStyle: labelStyle,
                              ),
                              style: TextStyle(
                                color: PrimaryColor,
                                fontSize: 18,
                              ),
                              onChanged: (value){
                                setState(() {
                                  if(value.length > 9){
                                    setState(() {
                                      if (onTap == true) {
                                        setState(() {

                                        });
                                      }
                                    });
                                  }
                                  else if(value.length < 11){
                                    setState(() {
                                      if (onTap1 == true) {
                                        setState(() {
                                          onTap1 = false;
                                          onTap = true;
                                        });
                                      }
                                    });
                                  }
                                });

                              },
                            ),
                          ),
                          Container(
                              width: 150,
                              margin: EdgeInsets.only(
                                right: 2,
                                top: 1,
                                bottom: 1,
                              ),
                              decoration: BoxDecoration(
                                border:
                                Border.all(width: 1, color: SecondaryColor),
                                color: SecondaryColor,
                              ),
                              child: TextButton(
                                style: ButtonStyle(
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                        side: BorderSide(
                                            width: 0,
                                            color: Colors.transparent)),
                                  ),
                                  padding: MaterialStateProperty.all(
                                      EdgeInsets.zero),
                                ),
                                child: onTap1
                                    ? Visibility(
                                  visible: onTap1,
                                  maintainSize: false,
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                                    : Visibility(
                                  visible: onTap,
                                  maintainSize: false,
                                  child: Text(
                                    "Sale Token".toUpperCase(),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (onTap == true) {

                                    }
                                  });
                                },
                              )),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    child: Container(
                      color: Colors.white,
                      padding: EdgeInsets.only(bottom: 0,top: 0),
                      child: Container(
                        height: 40,
                        margin: EdgeInsets.only(left: 0,right: 0,top: 0),
                        padding: EdgeInsets.all(0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color:firstTap ? PrimaryColor: PrimaryColor,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(0)),
                                  color: secondTap ? PrimaryColor.withOpacity(0.8) : PrimaryColor.withOpacity(0.9),
                                ),
                                child: FlatButton(
                                  shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                  padding: EdgeInsets.all(0),
                                  onPressed: () {
                                    setState(() {
                                      isVisible = false;
                                      issVisible = true;

                                    });
                                    changeLay(1);
                                  },
                                  child:firstTap ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.check_circle,size: 18,color: Colors.white,),
                                      SizedBox(width: 2,),
                                      Text(
                                        "Purchased Token".toUpperCase(),
                                        style: tabTextStyle2,
                                      ),
                                    ],
                                  ):Text(
                                    "Purchased Token".toUpperCase(),
                                    style: tabTextStyle,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 0,),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color:secondTap ? PrimaryColor: PrimaryColor,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(0)),
                                  color:firstTap ? PrimaryColor.withOpacity(0.8): PrimaryColor.withOpacity(0.9),
                                ),
                                child: FlatButton(
                                  shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                  padding: EdgeInsets.all(0),
                                  onPressed: () {
                                    setState(() {
                                      isVisible = true;
                                      issVisible = false;

                                    });
                                    changeLay(2);

                                  },
                                  child:secondTap ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.check_circle,size: 18,color: Colors.white,),
                                      SizedBox(width: 2,),
                                      Text(
                                        "Sale Token".toUpperCase(),
                                        style: tabTextStyle2,
                                      ),
                                    ],
                                  ): Text("Sale Token".toUpperCase(),
                                    style: tabTextStyle,
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            content: Container(
              color: Colors.white,
              child: Container(
                padding: EdgeInsets.only(top: 0),
                child: _widgetOptions.elementAt(selectedIndex),
              ),
            )
        ),
      ),

    );
  }
}
