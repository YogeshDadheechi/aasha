//@dart=2.9
import 'dart:convert';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';

import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/DealerMainPage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';

import 'package:myapp/ui/pages/dashboard/delerpages/delerHomeTopPages/retailerList.dart';

import 'package:http/http.dart' as http;
import 'package:sticky_headers/sticky_headers/widget.dart';

import 'package:url_launcher/url_launcher.dart';

import '../../../login/login.dart';



class FundRequestToDealer extends StatefulWidget {
  const FundRequestToDealer({Key key}) : super(key: key);

  @override
  _FundRequestToDealerState createState() => _FundRequestToDealerState();
}

class _FundRequestToDealerState extends State<FundRequestToDealer> {

  List requestList = [];
  String frmDate = "";
  String toDate = "";

  bool loader = false;
  bool loader1 = false;

  String idno1 = "";
  String type1 = "";
  String comment1 = "";

  TextEditingController inputController  = TextEditingController();

  void rejectRequestDialog(){
    showDialog(
        barrierDismissible: false,
        context: context,
        useSafeArea: true,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee){
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                  buttonPadding: EdgeInsets.all(0),
                  titlePadding: EdgeInsets.all(0),
                  contentPadding: EdgeInsets.only(left: 5,right: 5),
                  title: Container(
                    child: Column(
                      children:  [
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
                                  child: Text("Reject Request",
                                    style: TextStyle(color: TextColor,fontSize: 20),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                                CloseButton(
                                  color: TextColor,
                                ),
                              ],
                            ),

                          ),
                        ),
                      ],
                    ),
                  ),
                  content: Container(
                    margin: EdgeInsets.only(bottom: 10),
                    child: Container(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 10,),
                          InputTextField(
                            controller: inputController,
                            hint: "Enter Comment",
                            label: "Enter Comment",
                            obscureText: false,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              alignment: Alignment.centerRight,
                              width: 120,
                              child: MainButtonSecodn(
                                  onPressed:() async{
                                    setState(() {
                                      loader1 = true;
                                      requestAcceptReject(idno1, type1, inputController.text);
                                      Navigator.of(context).pop();
                                    });
                                  },
                                  color: SecondaryColor,
                                  btnText:Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                          child: loader1
                                              ? SizedBox(
                                            width: 15,
                                            height: 15,
                                            child:
                                            CircularProgressIndicator(
                                              valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  SecondaryColor),
                                              strokeWidth:
                                              2,
                                            ),
                                          ) : Text(getTranslated(context, 'Submit'),textAlign: TextAlign.center,style: TextStyle(color: TextColor),overflow: TextOverflow.ellipsis,maxLines: 1,)
                                      ),
                                    ],
                                  )
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
              ),
            );
          });
        });

  }


  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2 = DateTime.now();


  Future<void> _selectDate(BuildContext context) async {

    final DateTime picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        builder: (context, child) {
          return Theme(
              data: ThemeData.light().copyWith(
                primaryColor:SecondaryColor,
                accentColor: SecondaryColor,
                colorScheme: ColorScheme.light(
                  primary:SecondaryColor,
                  onSurface: Colors.white,
                  surface: Colors.white,

                ),
                inputDecorationTheme: InputDecorationTheme(
                  border: OutlineInputBorder(
                      borderSide:BorderSide(width: 1,color: TextColor)
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide:BorderSide(width: 1,color: TextColor)
                  ),
                  hintStyle: TextStyle(
                    color: TextColor,
                  ),
                ),
                textTheme: TextTheme(

                ),
                hintColor:SecondaryColor ,
                buttonTheme: ButtonThemeData(
                  textTheme: ButtonTextTheme.primary,
                ),
                dialogBackgroundColor:PrimaryColor,
              ),
              // This will change to dark theme.
              child:Container(
                child: Padding(
                  padding: const EdgeInsets.only(top: 50.0),
                  child: Container(
                    child: child,
                  ),
                ),
              )
          );
        },
        firstDate: DateTime(1980),
        lastDate: DateTime(2050));
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
      });
  }

  Future<void> _selectDate2(BuildContext context) async {

    final DateTime picked = await showDatePicker(
        context: context,
        initialDate: selectedDate2,
        builder: (context, child) {
          return Theme(
              data: ThemeData.light().copyWith(
                primaryColor:SecondaryColor,
                accentColor: SecondaryColor,
                colorScheme: ColorScheme.light(
                  primary:SecondaryColor,
                  onSurface: Colors.white,
                  surface: Colors.white,

                ),
                inputDecorationTheme: InputDecorationTheme(
                  border: OutlineInputBorder(
                      borderSide:BorderSide(width: 1,color: TextColor)
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide:BorderSide(width: 1,color: TextColor)
                  ),
                  hintStyle: TextStyle(
                    color: TextColor,
                  ),
                ),
                textTheme: TextTheme(

                ),
                hintColor:SecondaryColor ,
                buttonTheme: ButtonThemeData(
                  textTheme: ButtonTextTheme.primary,
                ),
                dialogBackgroundColor:PrimaryColor,
              ),
              // This will change to dark theme.
              child:Container(
                child: Padding(
                  padding: const EdgeInsets.only(top: 50.0),
                  child: Container(
                    child: child,
                  ),
                ),
              )
          );
        },
        firstDate: DateTime(1980),
        lastDate: DateTime(2050));
    if (picked != null && picked != selectedDate2)
      setState(() {
        selectedDate2 = picked;

      });
  }



  Future<void> retailerFundRequest(String from, String to) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/DealerRetailerRequestRecivedReports", {
      "txt_frm_date":from,
      "txt_to_date" :to,
    });
    final http.Response response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {

      setState(() {
        loader = false;
      });
      var data = json.decode(response.body);
      var respo = data["Response"];
      var message = data["Message"];

      setState(() {
        requestList = message;
      });
    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }


  Future<void> requestAcceptReject(String idno , String type, String comment) async{
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/update_purchase_dlm_to_rem", {
      "hdidno":idno,
      "hdtype" :type,
      "txtcommentwrite":comment,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {

      setState(() {
        loader1  = false;
      });

      var data = json.decode(response.body);
      var respo = data["Response"];
      var message = data["Message"];

      if(respo == "Success"){

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: message.toString(),
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){

            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => DealermaninDashboard()));
          },
        );

      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: message.toString(),
          title: getTranslated(context, 'Warning'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
          },
        );

      }

    } else {
      throw Exception('Failed to load themes');
    }

  }



  TextEditingController _textController = TextEditingController();
  TextEditingController _textController1 = TextEditingController();

  String retailerName = "";


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
    toDate = "${selectedDate.toLocal()}".split(' ')[0];

    retailerFundRequest(frmDate,toDate);
  }

  ScrollController _controllerList = new ScrollController();


  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        child: Container(
          child: Container(
            color: TextColor,
            child: StickyHeader(
              header: Container(
                color: TextColor,
                margin: EdgeInsets.only(bottom: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: PrimaryColor.withOpacity(0.8),
                            padding: EdgeInsets.only(top: 5,bottom: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: PrimaryColor,
                                      )
                                  ),
                                  margin: EdgeInsets.only(left: 10,right: 2),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2,left: 10,right: 17,bottom: 2),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Icon(Icons.calendar_today_outlined,size: 25,color: TextColor,),
                                        ),
                                        GestureDetector(
                                          onTap: (){
                                            _selectDate2(context);
                                          },
                                          child:Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                getTranslated(context, 'From Date'),
                                                style: TextStyle(
                                                    fontSize: 10, color: TextColor),
                                              ),
                                              Text(
                                                "${selectedDate2.toLocal()}".split(' ')[0],
                                                style: TextStyle(
                                                    fontSize: 14, color: TextColor),

                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(left: 2,right: 3),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: PrimaryColor,
                                      )
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2,left: 10,right: 17,bottom: 2),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Icon(Icons.calendar_today_outlined,size: 25,color: TextColor,),
                                        ),
                                        GestureDetector(
                                          onTap: (){
                                            _selectDate(context);
                                          },
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                getTranslated(context, 'To Date'),
                                                style: TextStyle(
                                                    fontSize: 10, color: TextColor),
                                              ),
                                              Text(
                                                "${selectedDate.toLocal()}".split(' ')[0],
                                                style: TextStyle(
                                                    fontSize: 14, color: TextColor),

                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(right: 10),
                                  height: 40,
                                  width: 55,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: PrimaryColor,
                                      ),
                                      color: SecondaryColor
                                  ),
                                  alignment: Alignment.center,
                                  child:loader
                                      ? SizedBox(
                                    width: 15,
                                    height: 15,
                                    child:
                                    CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                      strokeWidth: 2,
                                    ),
                                  ):
                                  IconButton(
                                    icon: Icon(
                                      Icons.search,
                                    ),
                                    iconSize: 25,
                                    color: TextColor,
                                    splashColor: Colors.purple,
                                    onPressed: () {
                                      setState(() {
                                        loader = true;
                                      });

                                      frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
                                      toDate = "${selectedDate.toLocal()}".split(' ')[0];
                                      retailerFundRequest(frmDate, toDate);


                                    },
                                  ),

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
              content: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ListView.builder(
                      controller: _controllerList,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount:requestList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return  requestList.length == 0 ? Container(
                            margin: EdgeInsets.only(top: 20,left: 10,right: 10),
                            child: Center(
                              child: AnimatedTextKit(
                                isRepeatingAnimation: false,
                                animatedTexts: [

                                  TypewriterAnimatedText(
                                    '------',
                                    textStyle: const TextStyle(
                                      fontSize: 52.0,
                                      color: SecondaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    cursor: "",
                                    speed: const Duration(milliseconds: 1000),
                                  ),
                                  TypewriterAnimatedText(
                                    'No Data Found!',
                                    textStyle: const TextStyle(
                                      fontSize: 32.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    speed: const Duration(milliseconds: 1),
                                  ),

                                ],
                              ),
                            )
                        ):
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: PrimaryColor.withOpacity(0.08),
                                    blurRadius: .5,
                                    spreadRadius: 1,
                                    offset:
                                    Offset(.0, .0), // shadow direction: bottom right
                                  )
                                ],
                              ),
                              margin: EdgeInsets.only(left: 10,right: 10,top: 0,bottom: 10),
                              child: Container(
                                margin: EdgeInsets.only(left: 0.5,right: 0.5,
                                    top: 0.5,bottom: 0.5),
                                child: Container(
                                  color:Colors.white.withOpacity(0.5),
                                  padding: EdgeInsets.only(top: 5, bottom: 0, left: 5, right: 5),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        child:Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [

                                            Row(
                                              children: [
                                                requestList[index]["sts"] == "REJECTED"?
                                                Icon(Icons.cancel,color: Colors.red,):
                                                requestList[index]["sts"] == "APPROVED"?
                                                Icon(Icons.check_circle,color: Colors.green,):Icon(Icons.watch_later,color: Colors.yellow[800],),
                                                SizedBox(width: 5,),
                                                Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(getTranslated(context, 'Name'),style: TextStyle(fontSize: 10,),),
                                                      Text (requestList[index]["RemEmail"] == "" ? "....." :requestList[index]["RemEmail"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    ]),
                                              ],
                                            ),
                                            requestList[index]["sts"] == "REJECTED" || requestList[index]["sts"] == "APPROVED"?
                                            Container():
                                            Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Text("Click To",style: TextStyle(fontSize: 8),),
                                                  GestureDetector(
                                                    onTap: (){

                                                      setState(() {
                                                        idno1 = requestList[index]["idno"].toString();
                                                        type1 = "APP";
                                                        comment1 = requestList[index]["details"].toString();

                                                        requestAcceptReject(idno1, type1, comment1);

                                                      });


                                                    },
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.check_circle),
                                                        Text("Accept",style: TextStyle(fontSize: 10,color: Colors.lightGreen),),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  GestureDetector(
                                                    onTap: (){

                                                      setState(() {
                                                        idno1 = requestList[index]["idno"].toString();
                                                        type1 = "NoAPP";

                                                        rejectRequestDialog();

                                                      });
                                                    },
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.cancel,color: Colors.red,),
                                                        Text("Reject",style: TextStyle(fontSize: 10,color: Colors.red),),
                                                      ],
                                                    ),
                                                  )


                                                ]),

                                          ],
                                        ),
                                      ),
                                      Container(padding: EdgeInsets.only(top: 0.5,bottom: 0.5,),margin: EdgeInsets.only(top: 2,bottom: 2,),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),

                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    getTranslated(context, 'Payment Mode'),
                                                    softWrap: true,
                                                    style: TextStyle(fontSize: 10),
                                                    textAlign: TextAlign.left,
                                                  ),
                                                  Text(requestList[index]["paymode"].toString(),
                                                    overflow: TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),

                                              ),
                                              child: Column(
                                                children: [
                                                  Text(getTranslated(context, 'Amount'),style: TextStyle(fontSize: 10),),
                                                  Text("\u{20B9} " + requestList[index]["amount"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),

                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Text(getTranslated(context, 'Charge'),style: TextStyle(fontSize: 10),),
                                                  Text("\u{20B9} " + requestList[index]["cashDepositCharge"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text(getTranslated(context, 'Net Amount'),style: TextStyle(fontSize: 10),),
                                                  Text("\u{20B9} " + requestList[index]["finalAmount"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text (getTranslated(context, 'Date'),style: TextStyle(fontSize: 10,),),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Text (requestList[index]["reqdate"] == null ? "0 0 0" :requestList[index]["reqdate"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,),),
                                          ]),
                                    ],

                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            )
                          ],
                        );

                      }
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
