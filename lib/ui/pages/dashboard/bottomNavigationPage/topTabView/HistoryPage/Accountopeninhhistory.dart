import 'dart:convert';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../Sharepghistory.dart';

class Accopenhistory extends StatefulWidget {
  const Accopenhistory({Key key}) : super(key: key);

  @override
  State<Accopenhistory> createState() => _AccopenhistoryState();
}

class _AccopenhistoryState extends State<Accopenhistory> {

  _launchURL(String weburl) async {
    //const url = '$weburl';
    if (await canLaunch(weburl)) {
      await launch(weburl);
    } else {
      throw 'Could not launch $weburl';
    }
  }


  String frmDate = "";
  String toDate = "";
  List originalItems = [];
  List items = [];
  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2 = DateTime.now();
  bool _isloading = false;

  TextEditingController _rechanumber = TextEditingController();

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

  Future<void> Accopnghistory(String fromdate, String todate) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri =
      new Uri.http("api.vastwebindia.com", "/Retailer/api/data/AccountOpeningReport", {
        "search": "",
        "from": fromdate,
        "to": todate
      });
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 15), onTimeout: (){
        setState(() {
          _isloading = false;
        });
      });

      print(response);

      if (response.statusCode == 200) {
        _isloading = false;
        var dataa = json.decode(response.body);
        //var data = dataa["RESULT"];

        setState(() {
          items = dataa;
        });



      } else {
        _isloading = false;
        throw Exception('Failed');
      }


    }catch(e){

      print(e);
    }

  }

  var uuid = Uuid();

  Future<void> checkstatus(String uniqid) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri =
      new Uri.http("api.vastwebindia.com", "/Retailer/api/data/AccountOpeningStatusCheck", {
        "uniqueid": uniqid,
      });
      final http.Response response = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // ignore: missing_return
      ).timeout(Duration(seconds: 15), onTimeout: (){
        setState(() {
          _isloading = false;
        });
      });

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        print(dataa);
        var status = dataa["status"].toString();
        var msz = dataa["message"];

        if(status == "true"){

          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.7),
            context: context,
            type: CoolAlertType.success,
            text: msz,
            title: status,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.green,
            onConfirmBtnTap: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Accopenhistory()));
            },

          );

        }else{

          CoolAlert.show(
            backgroundColor: PrimaryColor.withOpacity(0.6),
            context: context,
            type: CoolAlertType.info,
            text: msz,
            title: status,
            confirmBtnText: 'OK',
            confirmBtnColor: Colors.orange,
            onConfirmBtnTap: (){
              Navigator.of(context).pop();
            },
          );
        }



      } else {
        _isloading = false;
        throw Exception('Failed');
      }


    }catch(e){

      print(e);
    }

  }

  ScrollController _controllerList = new ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
    toDate = "${selectedDate.toLocal()}".split(' ')[0];
    Accopnghistory(frmDate, toDate);
  }

  @override
  Widget build(BuildContext context) {
    return Material(

      child: SafeArea(
        child: Scaffold(
          backgroundColor: TextColor,
          appBar: AppBar(
            leading: IconButton(onPressed: () => Navigator.of(context).pop(),icon: Icon(Icons.arrow_back,color: TextColor,),),
            title: Align(
                alignment:  Alignment(-.4, 0),
                child: Text("A/c Opening History",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
            elevation: 0,
            toolbarHeight: 39,
            leadingWidth: 60,
            backgroundColor: PrimaryColor,
          ),
          body: SingleChildScrollView(
            child: Container(
              child: Container(
                color: TextColor,
                child: StickyHeader(
                  overlapHeaders: false,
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
                                      child:IconButton(
                                        icon: Icon(
                                          Icons.search,
                                        ),
                                        iconSize: 25,
                                        color: TextColor,
                                        splashColor: Colors.purple,
                                        onPressed: () {

                                          frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
                                          toDate = "${selectedDate.toLocal()}".split(' ')[0];
                                          Accopnghistory(frmDate, toDate);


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
                  content: items.length == 0 ? Container(
                    margin: EdgeInsets.only(top: 20,left: 10,right: 10),
                    child: Container(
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
                    ),
                  ): Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        padding: EdgeInsets.only(left: 8,right: 8),
                        scrollDirection: Axis.vertical,
                        itemCount: items.length,
                        itemBuilder: (BuildContext context, int index) {
                          DateTime tempDate1 = DateTime.parse(items[index]["req_time"].toString());
                          String dattee = DateFormat.yMMMd().add_jm().format(tempDate1);

                          DateTime tempDate2 = DateTime.parse(items[index]["res_time"].toString());
                          String dattee2 = DateFormat.yMMMd().add_jm().format(tempDate2);

                          DateTime tempDate3 = DateTime.parse(items[index]["dob"].toString());
                          String dob = DateFormat.yMMMd().add_jm().format(tempDate3);

                          return Container(
                            margin: EdgeInsets.only(top: 5,left: 5,right: 5,bottom: 5),
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              border: Border.all(width: .5, color:items[index]["status"] == "success" || items[index]["status"] == "Success" ? Colors.green : items[index]["status"] == "failed" || items[index]["status"] == "Failed" ? Colors.red : items[index]["status"] == "Pending" ? Colors.orange : Colors.deepPurple),
                              boxShadow: [
                                BoxShadow(
                                  color: PrimaryColor.withOpacity(0.08),
                                  blurRadius: .5,
                                  spreadRadius: 1,
                                  offset: Offset(0.0, .0), // shadow direction: bottom right
                                )
                              ],
                            ),
                            child: ExpansionTile(
                              tilePadding: EdgeInsets.zero,
                              childrenPadding: EdgeInsets.zero,
                              textColor: Colors.black,
                              title: Column(
                                children: [
                                  Container(
                                    transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                                    padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 0.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(bottom: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.only(top: 4),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        getTranslated(context, 'Firm Name') + " : " + items[index]["firmname"],
                                                        style: TextStyle(fontSize: 12),
                                                        textAlign: TextAlign.left,
                                                      ),
                                                      SizedBox(height: 1,),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.end,
                                                        children: [
                                                          Container(
                                                            child: Text(
                                                              "First Name: ",
                                                              maxLines: 1,
                                                              textAlign: TextAlign.left,
                                                              style: TextStyle(fontSize: 12),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                          Container(
                                                            child: Text(
                                                              items[index]["fname"],
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12),
                                                              overflow: TextOverflow.ellipsis,
                                                              textAlign: TextAlign.left,
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment.centerRight,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.end,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    items[index]["status"] == "success" || items[index]["status"] == "Success"? Icon(Icons.check_circle,color: Colors.green,size: 14,) : items[index]["status"] == "pending" || items[index]["status"] == "Pending" ? Icon(Icons.watch_later,color: Colors.yellow[800],size: 16,) :items[index]["status"] == "Failed" || items[index]["status"] == "failed" ?Icon(Icons.cancel,color: Colors.red,size: 16,) : Icon(Icons.money,color: Colors.deepOrangeAccent,size: 16,),
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: Text(items[index]["status"],style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 1,),
                                                Text("Last Name: "+items[index]["lname"].toString(),style: TextStyle(fontSize: 12),textAlign: TextAlign.right,)
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(top: 0,bottom: 3),
                                    height: 1,
                                    color: PrimaryColor.withOpacity(0.1),
                                  ),
                                  Container(
                                    transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                                    padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 0.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(bottom: 5),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [

                                                  Flexible(
                                                    flex: 1,
                                                    child: Container(
                                                      margin: EdgeInsets.only(top: 4),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "Email",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            items[index]["email"],
                                                            overflow: TextOverflow.ellipsis,
                                                            maxLines: 1,
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Flexible(
                                                    flex: 1,
                                                    child: Container(
                                                      margin: EdgeInsets.only(top: 4),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.end,
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "Mobile No",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.right,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            items[index]["mobile"],
                                                            overflow: TextOverflow.ellipsis,
                                                            maxLines: 1,
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          /* Visibility(
                                            visible: items[index]["mode"] == "Credit Card" ? true : items[index]["mode"] == "Debit Card" ? true:false,
                                            child: Expanded(
                                              child: Container(
                                                alignment: Alignment.centerRight,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(getTranslated(context, 'Card Number'),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                    SizedBox(height: 1,),
                                                    items[index]["cardnumber"] == null || items[index]["cardnumber"] == "" ? Text("") :Text(items[index]["cardnumber"],style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )*/
                                        ],
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: items[index]["status"] == "pending" ||  items[index]["status"] == "Pending" ? true : false,
                                    child: GestureDetector(
                                      onTap: (){

                                         String url = items[index]["url"];
                                        _launchURL(url);

                                      },
                                      child: Container(
                                          padding: EdgeInsets.only(left: 2,right: 2,top: 2,bottom: 1),
                                          decoration: BoxDecoration(
                                            color: items[index]["status"] == "Pending" || items[index]["status"] == "pending"? Colors.orange :Colors.deepPurple,
                                          ),
                                          child: Center(
                                              child:Text("C l i c k    H e r e    T o   O p e n    T h e    L i n k",style: TextStyle(fontSize: 8,color: Colors.white)))),
                                    ),
                                    replacement: Container(
                                      margin: EdgeInsets.only(top: 0,bottom: 3),
                                      height: 1,
                                      color: PrimaryColor.withOpacity(0.1),
                                    ),
                                  ),
                                  Container(
                                    transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                                    padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 0.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(bottom: 5),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [

                                                  Flexible(
                                                    flex: 1,
                                                    child: Container(
                                                      margin: EdgeInsets.only(top: 4),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            "DOB",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            dob,
                                                            overflow: TextOverflow.ellipsis,
                                                            maxLines: 1,
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Flexible(
                                                    flex: 1,
                                                    child: Container(
                                                      margin: EdgeInsets.only(top: 4),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "PIN Code",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            items[index]["pincode"],
                                                            overflow: TextOverflow.ellipsis,
                                                            maxLines: 1,
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          /* Visibility(
                                            visible: items[index]["mode"] == "Credit Card" ? true : items[index]["mode"] == "Debit Card" ? true:false,
                                            child: Expanded(
                                              child: Container(
                                                alignment: Alignment.centerRight,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(getTranslated(context, 'Card Number'),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                    SizedBox(height: 1,),
                                                    items[index]["cardnumber"] == null || items[index]["cardnumber"] == "" ? Text("") :Text(items[index]["cardnumber"],style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )*/
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(top: 0,bottom: 3),
                                    height: 1,
                                    color: PrimaryColor.withOpacity(0.1),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(bottom: 1,top: 5),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Request Time",
                                              style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                            ),
                                            SizedBox(
                                              height: 2,
                                            ),
                                            Text(
                                              dattee,
                                              style: TextStyle(fontSize: 14),
                                              textAlign: TextAlign.end,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Response Time",
                                              style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                            ),
                                            SizedBox(
                                              height: 2,
                                            ),
                                            Text(
                                              dattee2,
                                              style: TextStyle(fontSize: 14),
                                              textAlign: TextAlign.end,
                                            ),
                                          ],
                                        ),
                                        GestureDetector(
                                          onTap: (){

                                            String date =  dattee;
                                            String status =  items[index]["status"];
                                            String amount = items[index]["amount"].toString();
                                            String trnsid = items[index]["txnid"].toString();
                                            String txntype = items[index]["mode"];
                                            String crdnum = items[index]["cardnumber"].toString();
                                            String paymth = items[index]["PG_TYPE"];
                                            String accnum = items[index]["bankrrnno"].toString();

                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) => printpghist(status: status,date: date,trnsid: trnsid,amount: amount,txntype: txntype,accno: accnum,cardnum: crdnum,paymode: paymth,)));
                                          },
                                          child: Column(
                                            children: [
                                              Container(
                                                  child: Icon(Icons.share,size: 19,)
                                              ),
                                              SizedBox(
                                                height: 1,
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(left: 5,right: 5),
                                                decoration: BoxDecoration(
                                                    color: SecondaryColor,
                                                    borderRadius: BorderRadius.circular(40)
                                                ),
                                                child: Text("Share",style: TextStyle(color: Colors.white,fontSize: 8),),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(top: 0,bottom: 3),
                                    height: 1,
                                    color: PrimaryColor.withOpacity(0.1),
                                  ),
                                  Visibility(
                                    visible: items[index]["status"] == "pending" ||  items[index]["status"] == "Pending" ? true : false,
                                    child: GestureDetector(
                                      onTap: () {

                                        String uniqid = uuid.v1().substring(0,16);
                                        checkstatus(uniqid);
                                      },
                                      child: Container(
                                        color: PrimaryColor,
                                        width: MediaQuery.of(context).size.width,
                                        child: Text("Check Status",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,),
                                      ),
                                    ),
                                  )

                                ],
                              ),
                              children: [
                                /*Column(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(top: 0,bottom: 3),
                                      height: 1,
                                      color: PrimaryColor.withOpacity(0.1),
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          child:Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            getTranslated(context, 'Transaction ID'),
                                                            style: TextStyle(fontSize: 12),
                                                            overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.right,),
                                                          SizedBox(height: 1,),
                                                          Text(items[index]["txnid"].toString(),textAlign: TextAlign.right,)
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      alignment: Alignment.centerRight,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.end,
                                                        children: [
                                                          Text(
                                                            getTranslated(context, 'Payment Mode'),
                                                            style: TextStyle(fontSize: 12),
                                                            overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.right,),
                                                          SizedBox(height: 1,),
                                                          Text(items[index]["PG_TYPE"].toString(),textAlign: TextAlign.right,)
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                ],
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(top: 0,bottom: 8),
                                                height: 1,
                                                color: PrimaryColor.withOpacity(0.1),
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(getTranslated(context, 'Pre Balance'),textAlign: TextAlign.left,style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                          SizedBox(height: 1,),
                                                          Text("\u{20B9} " + items[index]["remainpre"].toString(),textAlign: TextAlign.right,)
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 2,
                                                    height: 28,
                                                    child: Container(
                                                      width: 2,
                                                      color: Colors.black12,
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      alignment: Alignment.centerRight,
                                                      child: Column(
                                                        children: [
                                                          Text(getTranslated(context, 'Post Balance') ,style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                          SizedBox(height: 1,),
                                                          Text("\u{20B9} " + items[index]["remainpost"].toString(),textAlign: TextAlign.right,)
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ), */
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
        ),
      ),
    );
  }
}
