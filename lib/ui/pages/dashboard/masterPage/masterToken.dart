import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterMainPage.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterTokenPurchase.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:http/http.dart'as http;

import '../DealerMainPage.dart';

class MasterToken extends StatefulWidget {
  const MasterToken({Key key}) : super(key: key);

  @override
  _MasterTokenState createState() => _MasterTokenState();
}

class _MasterTokenState extends State<MasterToken> {


  String remainToken= "";

  List  dealer = [];

  String userid = "";


  String retailerName = "Select Dealer Name";
  String retailerId = "";
  String retailerFirm = "";
  String retailerAmount = "";


  ScrollController listSlide = ScrollController();
  TextEditingController _textController = TextEditingController();

  TextEditingController tokenController = TextEditingController();

  Future<void> masteruserdetails() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.vastwebindia.com", "/Common/api/inform/Get_User_Information");
    final http.Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);
      var data = dataa["data"];
      remainToken = data["creationtoken"].toString();

      setState(() {

        remainToken;

      });

    } else {
      throw Exception('Failed to load themes');
    }

    setState(() {

    });
  }


  Future<void> masterPurchaseToken(String dealer1,String delTok,) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url = new Uri.http("api.vastwebindia.com", "/api/master/addJoiningToken_dlm",{
      "ddlDealer":dealer1,
      "tokenCount":delTok,
    });


    http.Response response = await http.post(url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },

    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {

      var data = json.decode(response.body);
      var  status = data["success"];


      if (status == "Token Debited Successfully.") {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText: "ok",
                color: Colors.green,
                description: status,
                title: "Success",
                icon: Icons.check_circle,
                onpress: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => MasterManinDashboard()));
                },
              );
            });
      } else {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return CustomDialog(
                buttonText: "ok",
                color: Colors.red,
                description: status,
                title: "Failed",
                icon: Icons.dangerous,
                onpress: () {
                  setState(() {
                  });

                  Navigator.of(context).pop();


                },
              );
            });
      }
    } else {

      throw Exception('Failed');
    }
  }



  void retailerListdialog(){
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee){
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10,right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color:PrimaryColor,
                        padding: EdgeInsets.only(top: 8,),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8,left: 8,right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text('Select Dealer'.toUpperCase(),
                                  style: TextStyle(color: Colors.white,fontSize: 20),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),

                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 8,bottom: 8,left: 10,right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {

                            });
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText: "Search",
                            hintText: "Search",
                            labelStyle: TextStyle(color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon:Icon(Icons.search,color: Colors.white,) ,
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                            focusedBorder:  OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: Colors.white)
                            ),
                          ),
                          style: TextStyle(color: Colors.white,fontSize: 20),
                          cursorColor: Colors.white,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(// Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: dealer.length,
                          itemBuilder: (context,  index) {
                            if (_textController.text.isEmpty) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: TextButton(
                                      style: ButtonStyle(
                                        overlayColor: MaterialStateProperty.all(Colors.transparent) ,
                                        shadowColor: MaterialStateProperty.all(Colors.transparent),
                                        backgroundColor:MaterialStateProperty.all(Colors.transparent) ,
                                        padding: MaterialStateProperty.all(EdgeInsets.all(0)),
                                      ),
                                      onPressed: (){

                                        setState(() {

                                          retailerName = dealer[index]["Name"];
                                          retailerFirm = dealer[index]["firmName"];
                                          retailerId = dealer[index]["UserID"].toString();


                                        });
                                        Navigator.of(context).pop();
                                      },
                                      child: Container(
                                        padding: EdgeInsets.only(top: 5),
                                        alignment: Alignment.centerLeft,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text( "Name :" +dealer[index]["Name"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                            Text( "FirmName :" +dealer[index]["firmName"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                            Container(margin: EdgeInsets.only(top: 5),height: 1,color: PrimaryColor,)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (dealer[index]["Name"]
                                .toLowerCase()
                                .contains(_textController.text) || dealer[index]["Name"]
                                .toUpperCase()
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
                                            padding: MaterialStateProperty.all(EdgeInsets.all(0)),
                                          ),
                                          onPressed: (){

                                            setState(() {

                                              retailerName = dealer[index]["Name"];
                                              retailerFirm = dealer[index]["firmName"];
                                              retailerId = dealer[index]["UserID"].toString();


                                            });
                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text( "Name" +dealer[index]["Name"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                                Text( "FirmName" +dealer[index]["firmName"].toString().toUpperCase() ,textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else {
                              return Container(
                              );
                            }

                          },
                        ),),
                    )
                ),
              ),
            );
          });
        });

  }

  Future<void> dealerList(String master) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.vastwebindia.com", "/api/master/distibutorlist",{
      "masterid" :master,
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
          content: Text("Data Not Found There Could Be a Network, Internet or Other Problem" + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);


      setState(() {
        dealer = dataa1;

      });


    } else {
      throw Exception('Failed to load themes');
    }


  }


  void masterid() async{

    final storage = new FlutterSecureStorage();
    var b = await storage.read(key: "userId");
    userid = b;

    dealerList(userid);


  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    masterid();
    masteruserdetails();
    dealerList(userid);
  }


  bool isVisible = true ;
  bool issVisible = true ;


  int selectedIndex = 0;
  static List<StatefulWidget> _widgetOptions = [
    MasterPurchaseToken(),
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
        sellName: remainToken.toString(),
      ),

      body: SingleChildScrollView(
        child: StickyHeader(
            header: Container(
              color: PrimaryColor.withOpacity(0.8),
              child: Column(
                children: [


                  Container(
                    margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                    child: OutlineButton(
                      shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                      splashColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      clipBehavior: Clip.none,
                      autofocus: false,
                      color:Colors.transparent ,
                      highlightColor:Colors.transparent ,
                      highlightedBorderColor: PrimaryColor,
                      focusColor:PrimaryColor ,
                      padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                      borderSide: BorderSide(width: 1,color: PrimaryColor),
                      onPressed: retailerListdialog,
                      child: Container(
                        child: Row(
                          children: [
                            Expanded(child: Text(retailerName,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal,fontSize: 16),)),
                            SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                          ],
                        ),
                      ),
                    ),
                  ),


                  Container(
                    clipBehavior: Clip.none,
                    margin: EdgeInsets.only(
                        left: 10, right: 10, top: 5, bottom: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: tokenController,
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
                              child: Text(
                                    "Sale Token".toUpperCase(),
                                    style: TextStyle(color: Colors.white),
                                  ),
                              onPressed: () {
                                setState(() {

                                  masterPurchaseToken(retailerId,tokenController.text);



                                });
                              },
                            )),
                      ],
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


                                    });

                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.check_circle,size: 18,color: Colors.white,),
                                      SizedBox(width: 2,),
                                      Text(
                                        "Token Report".toUpperCase(),
                                        style: tabTextStyle2,
                                      ),
                                    ],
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
