import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import '../dashboard.dart';

class AddAccountAndWallet extends StatefulWidget {
  @override
  _AddAccountAndWalletState createState() => _AddAccountAndWalletState();
}

class _AddAccountAndWalletState extends State<AddAccountAndWallet> {
  bool editbtn = true;
  bool savebtn = false;
  bool editbtn2 = true;
  bool savebtn2 = false;
  TextEditingController NameController = TextEditingController();
  TextEditingController DobController = TextEditingController();
  TextEditingController MobileController = TextEditingController();
  TextEditingController EmailController = TextEditingController();
  TextEditingController PositionController = TextEditingController();
  TextEditingController BusinessController = TextEditingController();
  ScrollController listSlide = ScrollController();


  String  name1 = "";
  String firmName1 = "";
  String mobile1 = "";
  String pinCode1 = "";
  String email1  = "";
  String dobDate1  = "";
  String businessType1 = "";
  String businessTypeCode1 = "";


  @override
  Widget build(BuildContext context) {

    return Material(
        child: SimpleAppBarWidget(
          title:Align(
              alignment:  Alignment(-.3, 0),
              child: Text("Add Account & Add Wallet",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,)),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Visibility(
                  visible: editbtn,
                  child:Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: Colors.white.withOpacity(0.5),
                        padding: EdgeInsets.only(top: 5, bottom: 0, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Bank Account Information",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = false;
                                              savebtn = true;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_outlined,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              Text("Add",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              controller: listSlide,
                              shrinkWrap: true,
                              itemCount: 3,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                  padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                      border: Border.all(
                                            color: PrimaryColor.withOpacity(0.1),
                                            width: 1,
                                          )),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(top: 5, bottom: 5),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                                  color: PrimaryColor.withOpacity(0.1),
                                                  width: 1,
                                                ))),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Bank Name",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "IFSC Code",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.right,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child:name1 == null ? DoteLoader():  Text(name1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.left,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                                Expanded(
                                                  child:dobDate1 == null ? DoteLoader():  Text(dobDate1,style: TextStyle(
                                                      fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.right,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(top: 5, bottom: 5),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                                  color: PrimaryColor.withOpacity(0.1),
                                                  width: 1,
                                                ))),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Account Holder Name",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Account No",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.right,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: mobile1 == null ? DoteLoader(): Text(mobile1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.left,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                                Expanded(
                                                  child:email1 == null ? DoteLoader():  Text(email1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.right,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(top: 5, bottom: 5),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Branch",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Account Type",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.right,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child:businessType1 == null ? DoteLoader():  Text(businessType1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.left,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                                Expanded(
                                                  child:businessTypeCode1 == null ? DoteLoader():  Text(businessTypeCode1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.right,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Visibility(
                  visible: savebtn,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: Colors.white.withOpacity(0.5),
                        padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Add Bank Account",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = true;
                                              savebtn = false;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              /*Icon(
                                                Icons.save_rounded,
                                                size: 14,
                                                color: Colors.white,
                                              ),*/
                                              Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.1),
                                        width: 1,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Bank Name",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),

                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: NameController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),

                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "IFSC Code",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: DobController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.1),
                                        width: 1,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Account Holder Name",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: MobileController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Account No",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: EmailController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Branch",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: PositionController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Account Type",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: BusinessController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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

                SizedBox(
                  height: 10,
                ),

                Visibility(
                  visible: editbtn2,
                  child:Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 0),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: Colors.white.withOpacity(0.5),
                        padding: EdgeInsets.only(top: 5, bottom: 0, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Wallet Information",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn2 = false;
                                              savebtn2 = true;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_outlined,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              Text("Add",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              controller: listSlide,
                              shrinkWrap: true,
                              itemCount: 2,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                  padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                        color: PrimaryColor.withOpacity(0.1),
                                        width: 1,
                                      )),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(top: 5, bottom: 5),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                                  color: PrimaryColor.withOpacity(0.1),
                                                  width: 1,
                                                ))),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Company Name: ",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Expanded(
                                                  child:name1 == null ? DoteLoader():  Container(
                                                    alignment: Alignment.centerRight,
                                                    child: Text(name1,
                                                      style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.left,
                                                      overflow: TextOverflow.clip,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(top: 5, bottom: 5),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Wallet No.",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Wallet Holder",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.right,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: mobile1 == null ? DoteLoader(): Text(mobile1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.left,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                                Expanded(
                                                  child:email1 == null ? DoteLoader():  Text(email1,
                                                    style: TextStyle(
                                                        fontSize: 14,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.right,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Visibility(
                  visible: savebtn2,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 0),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: Colors.white.withOpacity(0.5),
                        padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Add Wallet",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn2 = true;
                                              savebtn2 = false;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              /*Icon(
                                                Icons.save_rounded,
                                                size: 14,
                                                color: Colors.white,
                                              ),*/
                                              Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.1),
                                        width: 1,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Company Name",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),

                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: NameController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),

                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Wallet No",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: MobileController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Wallet Holder",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: EmailController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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

              ],
            ),
          ),
        )
    );
  }


}
