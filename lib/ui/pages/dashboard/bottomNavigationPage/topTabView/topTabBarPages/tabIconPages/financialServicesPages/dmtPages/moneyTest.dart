import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';

import '../../../../../../dashboard.dart';

class Test extends StatelessWidget {
  const Test({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextStyle style = TextStyle(color: Colors.white, fontSize: 16);
    TextStyle labelStyle = TextStyle(
      color: PrimaryColor,
      fontSize: 14,
    );
    Color color = PrimaryColor;

    return AppBarWidget(
        title: CenterAppbarTitle(
          svgImage: 'assets/pngImages/BBPS.png',
        topText: "Selected Info",
        selectedItemName: "Money Transfer",
    ),
      body: Container(
        child:Container(
          child: SingleChildScrollView(
            child: SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.only(bottom: 10),
                    color: PrimaryColor.withOpacity(0.8),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 20, left: 10, right: 10),
                         /* child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text("Enter Remitter Registered Number",
                                    style: style),
                              ),
                            ],
                          ),*/
                        ),
                        Container(
                          clipBehavior: Clip.none,
                          margin: EdgeInsets.only(
                              left: 10, right: 10, top: 10, bottom: 20),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  inputFormatters: [ FilteringTextInputFormatter.allow(RegExp("[0-9]")),],
                                  decoration: InputDecoration(
                                    filled: true,
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(width: 2, color: color),
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(width: 2, color: color),
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(width: 2, color: color),
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(width: 2, color: color),
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    contentPadding: EdgeInsets.only(
                                        left: 10,
                                        right: 16,
                                        top: 14.5,
                                        bottom: 14.5),
                                    hintText: "Enter 10 Digit Mobile Number",
                                    labelStyle: labelStyle,
                                    fillColor: Colors.white,
                                    hintStyle: labelStyle,
                                  ),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              Container(
                                  margin: EdgeInsets.only(
                                    right: 2,
                                    top: 1,
                                    bottom: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    border:
                                    Border.all(width: 1, color: PrimaryColor),
                                    color: PrimaryColor.withOpacity(0.9),
                                  ),
                                  child: TextButton(
                                    style: ButtonStyle(
                                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(30),

                                        ),
                                      ),
                                      padding: MaterialStateProperty.all(EdgeInsets.zero),

                                    ),
                                    child:Icon(Icons.swap_horizontal_circle_sharp,
                                      color:SecondaryColor,size: 40,),
                                    onPressed: () {
                                    },
                                  )
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
