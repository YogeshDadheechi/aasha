//@dart = 2.9
import 'dart:convert';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import 'package:myapp/IntroSliderPages/SliderImageText.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterMainPage.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:http/http.dart'as http;

import '../../../../login/login.dart';

class FinoReportPage extends StatefulWidget {
  const FinoReportPage({Key key}) : super(key: key);

  @override
  State<FinoReportPage> createState() => _FinoReportPageState();
}

class _FinoReportPageState extends State<FinoReportPage> {

  String mobileNumber,amount,optName,Date,sts,retailerPre,retailerPost;
  List FinoList = [];

  String frmDate = "";
  String toDate = "";
  bool _isloading = false;
  int get count => rechhislist.length;
  bool isExpand=false;
  bool loadersho = false;

  List rechhislist = [];

  List<int> list = [];

  int present = 0;
  int perPage;
  int pageIndex = 1;
  List originalItems = [];
  List items = [];

  List items2 = [];

  int id = 1;
  bool idpr = false;
  String statuss = "";

  bool upiconvis = false;
  bool downiconvis = true;

  bool filtervisi = false;
  var userid;
  String idno;

  String disputemsz = "";

  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2 = DateTime.now();

  TextEditingController _rechanumber = TextEditingController();
  TextEditingController disposecomm = TextEditingController();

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


  Future<void> finoInfoReport(String from ,String to, String stts, String number) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri =
      new Uri.http("api.ganeshpay.in", "/Retailer/api/data/fino_cms_report", {
        "from": from,
        "to": to,
        "status": stts,
        "number": number,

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

        setState(() {
          loadersho = false;
          _isloading = false;
        });

        var data = json.decode(response.body);
        print(data);
        setState(() {
          FinoList = data;
        });


      } else  if (response.statusCode==401){
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      }else{
        _isloading = false;
        throw Exception('Failed to load themes');
      }


    }catch(e){

      print(e);
    }

  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
    toDate = "${selectedDate.toLocal()}".split(' ')[0];

    finoInfoReport(frmDate,toDate,"","");
  }

  ScrollController _controllerList = new ScrollController();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
            backgroundColor: TextColor,
            appBar: AppBar(
              leading: IconButton(onPressed: () => Navigator.of(context).pop(),icon: Icon(Icons.arrow_back,color: TextColor,),),
              title: Align(
                  alignment:  Alignment(-.3, 0),
                  child: Text("FiNO Report",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
              elevation: 0,
              toolbarHeight: 39,
              leadingWidth: 60,
              backgroundColor: PrimaryColor,
            ),
            body: Column(
              children: [
                Container(
                  color: TextColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Visibility(
                                visible:filtervisi,
                                child: Container(
                                  color: PrimaryColor.withOpacity(0.8),
                                  padding: EdgeInsets.only(top: 5,bottom: 2), child: Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10)
                                          )
                                      ),
                                      child: TextFormField(
                                        buildCounter: (BuildContext context, {int currentLength, int maxLength, bool isFocused}) => null,
                                        keyboardType: TextInputType.number,
                                        controller: _rechanumber,
                                        decoration: InputDecoration(
                                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          isDense: true,
                                          isCollapsed: true,
                                          contentPadding: EdgeInsets.fromLTRB(8, 14, 8, 14),
                                          labelText: getTranslated(context, 'Search By Consumer Number'),
                                          labelStyle: TextStyle(color: TextColor),
                                        ),
                                        maxLength: 10,
                                        cursorColor: TextColor,
                                        style: TextStyle(color: TextColor),
                                      ),
                                    ),
                                    SizedBox(height: 5,),
                                    Container(
                                      margin: EdgeInsets.only(left: 10,right: 10,top: 5),
                                      padding: EdgeInsets.only(top: 0, left: 0, right: 0),
                                      child: DropdownButtonFormField<String>(
                                        dropdownColor: PrimaryColor,
                                        iconEnabledColor: TextColor,
                                        decoration: InputDecoration(
                                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          border: OutlineInputBorder(borderSide: BorderSide(width: 1,color: TextColor)),
                                          isDense: true,
                                          isCollapsed: true,
                                          contentPadding: EdgeInsets.fromLTRB(8, 10, 8, 10),
                                          labelText: getTranslated(context, 'Select Status'),
                                          hintStyle: TextStyle(color: TextColor),
                                          labelStyle: TextStyle(color: TextColor),
                                        ),

                                        items:["ALL","Success","Pending","Failed",].map((item) {
                                          return new DropdownMenuItem(
                                            child: Text(item,style: TextStyle(color: TextColor),),
                                            value: item,

                                          );
                                        })?.toList() ??
                                            [],
                                        onChanged: (String val) {

                                          if(val == "ALL"){

                                            setState(() {
                                              statuss = "";
                                            });

                                          }else if(val == "Success"){

                                            setState(() {
                                              statuss = "Success";
                                            });

                                          }else if(val == "Pending"){

                                            setState(() {
                                              statuss = "Pending";
                                            });
                                          }else if(val == "Failed"){

                                            setState(() {
                                              statuss = "Failed";
                                            });
                                          }

                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                )),
                            Container(
                              color: PrimaryColor.withOpacity(0.8),
                              padding: EdgeInsets.only(top: 5,bottom: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  Visibility(
                                    visible: downiconvis,
                                    child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(border: Border.all(width: 1,color: Colors.white), borderRadius: BorderRadius.circular(3)),
                                        margin: EdgeInsets.only(left: 10),
                                        child: TextButton(
                                          onPressed: (){
                                            setState(() {
                                              filtervisi = true;
                                              upiconvis = true;
                                              downiconvis = false;
                                            });
                                          },
                                          child: Image.asset('assets/pngImages/downicon2.png',color: Colors.white,width: 30,),
                                        )
                                    ),
                                    replacement:Visibility(
                                        visible: upiconvis,
                                        child: Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                                border: Border.all(width: 1,color: Colors.white),
                                                borderRadius: BorderRadius.circular(3)
                                            ),
                                            margin: EdgeInsets.only(left: 10),
                                            child: TextButton(
                                                onPressed: (){

                                                  setState(() {
                                                    filtervisi = false;
                                                    upiconvis = false;
                                                    _rechanumber.clear();
                                                    statuss = "";
                                                    downiconvis = true;
                                                  });

                                                },
                                                child:Transform.rotate(
                                                  angle:3.15,
                                                  child: Image.asset('assets/pngImages/downicon2.png',color: Colors.white,width: 30,),
                                                )
                                              /*Image.asset(
                                                'assets/pngImages/upicon2.png',
                                                color: TextColor,),*/
                                            )
                                        )),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(

                                        borderRadius: BorderRadius.circular(3),
                                        border: Border.all(
                                          color: TextColor,
                                        )
                                    ),
                                    margin: EdgeInsets.only(left: 5,right: 5),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 2,left: 3,right: 8,bottom: 2),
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
                                                  style: TextStyle(fontSize: 14, color: TextColor),

                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(left: 2,right: 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        border: Border.all(
                                          color: TextColor,
                                        )
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 2,left: 3,right: 8,bottom: 2),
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
                                    margin: EdgeInsets.only(right: 0,left: 0),
                                    height: 40,
                                    width: 50,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        border: Border.all(
                                          color: SecondaryColor,
                                        ),
                                        color: SecondaryColor
                                    ),
                                    alignment: Alignment.center,
                                    child:Visibility(
                                      visible: loadersho,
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
                                      replacement: IconButton(
                                        icon: Icon(
                                          Icons.search,
                                        ),
                                        iconSize: 25,
                                        color: TextColor,
                                        splashColor: Colors.purple,
                                        onPressed: () async{

                                          setState(() {
                                            loadersho =true;
                                          });

                                          frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
                                          toDate  = "${selectedDate.toLocal()}".split(' ')[0];

                                          items.clear();
                                          finoInfoReport(frmDate, toDate, statuss, _rechanumber.text, );

                                        },
                                      ),
                                    ),

                                  ),
                                  SizedBox(height: 5,)
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      child: Container(
                        color: TextColor,
                        child:FinoList.length == 0 ? Container(
                          margin: EdgeInsets.only(top: 200,left: 10,right: 10),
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
                          ),
                        ):
                        Container(
                          margin: EdgeInsets.only(left: 8,right: 8),
                          child: ListView.builder(
                            controller: _controllerList,
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                           itemCount: FinoList.length,
                            itemBuilder: (context, index) {
                                return Container(
                                  margin: EdgeInsets.only(top: 10),
                                  padding: EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        width: .5,
                                        color:FinoList[index]["sts"] == "Success" ? Colors.green : FinoList[index]["sts"] == "Failed" ? Colors.red : FinoList[index]["sts"] == "Pending" ? Colors.orange : Colors.deepPurple),
                                    boxShadow: [
                                      BoxShadow(
                                        color: PrimaryColor.withOpacity(0.08),
                                        blurRadius: .5,
                                        spreadRadius: 1,
                                        offset: Offset(0.0, .0), // shadow direction: bottom right
                                      )
                                    ],
                                  ),
                                  child: Container(
                                    color:Colors.white.withOpacity(0.4),
                                    child: Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(top: 0,bottom: 8),
                                          height: .5,
                                          color: PrimaryColor.withOpacity(0.1),
                                        ),
                                        Container(
                                          child: Container(
                                            child: Container(
                                              child: Column(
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
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Text("Operator Name",
                                                                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),
                                                                      overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.left,),
                                                                    SizedBox(height: 2,),
                                                                    SelectableText(
                                                                      FinoList[index]["optcode"].toString(),textAlign: TextAlign.right,
                                                                    )
                                                                    //Text(items[index]["Request_ID"].toString(),textAlign: TextAlign.right,)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                alignment: Alignment.centerRight,
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                                  children: [
                                                                    Text("Date",
                                                                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),
                                                                      overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.right,),
                                                                    SizedBox(height: 2,),
                                                                     SelectableText(FinoList[index]["req_time"].toString(),textAlign: TextAlign.right,),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets.only(top: 5,bottom: 8),
                                                          height: .5,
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
                                                                    Text("Mobile Number",
                                                                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),
                                                                      overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.left,),
                                                                    SizedBox(height: 2,),
                                                                    SelectableText(
                                                                      FinoList[index]["number"].toString(),textAlign: TextAlign.right,
                                                                    )
                                                                    //Text(items[index]["Request_ID"].toString(),textAlign: TextAlign.right,)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                alignment: Alignment.centerRight,
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                                  children: [
                                                                    Text("Status",
                                                                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),
                                                                      overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.right,),
                                                                    SizedBox(height: 2,),
                                                                    Text(FinoList[index]["sts"].toString(),textAlign: TextAlign.right,
                                                                      style: TextStyle(color: FinoList[index]["sts"] == "Success"? Colors.greenAccent: FinoList[index]["sts"] == "Failed" ?Colors.red :Colors.yellow[800] ),),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets.only(top: 5,bottom: 8),
                                                          height: .5,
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
                                                                    Text(getTranslated(context, 'Pre Balance'),textAlign: TextAlign.left,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                    SizedBox(height: 1,),
                                                                    Text("\u{20B9} " + FinoList[index]["rem_pre"].toString(),textAlign: TextAlign.right,)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: .5,
                                                              height: 28,
                                                              child: Container(
                                                                width: 2,
                                                                color: Colors.black12,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                alignment: Alignment.center,
                                                                child: Column(
                                                                  children: [
                                                                    Text("Amount" + "\u{20B9}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                    SizedBox(height: 2,),
                                                                    Text("\u{20B9} "+FinoList[index]["amount"].toString(),textAlign: TextAlign.right,)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: .5,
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
                                                                    Text(getTranslated(context, 'Post Balance') ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                    SizedBox(height: 1,),
                                                                    Text("\u{20B9} " + FinoList[index]["rem_post"].toString(),textAlign: TextAlign.center,)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 5,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            )
        ),
      ),
    );
  }
}
