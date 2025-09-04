//@dart=2.9
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:http/http.dart' as http;

import '../../../login/login.dart';

class MasterLedgerReport extends StatefulWidget {
  const MasterLedgerReport({Key key}) : super(key: key);

  @override
  State<MasterLedgerReport> createState() => _MasterLedgerReportState();
}

class _MasterLedgerReportState extends State<MasterLedgerReport> {

  List masterLedger = [];

  String frmDate = "";
  String RequestId = "";
  String Amount = "";
  String Particulars = "";
  String Date = "";
  String credit = "";
  String debit = "";
  String Balance = "";

  bool loadersho = false;


  DateTime selectedDate2 = DateTime.now();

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

  Future<void> masterledger(String frmDate) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/Master/MasterLedger",{
      "txt_frm_date":frmDate,
    });
    final http.Response response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if (response.statusCode == 200) {

      var data = json.decode(response.body);
      var rep = data["Report"];

      setState(() {
        loadersho = false;
      });

      setState(() {
        masterLedger = rep;

      });

    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  ScrollController listScroll = ScrollController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];

    masterledger(frmDate);
  }
  ScrollController _controllerList = new ScrollController();


  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: SimpleAppBarWidget(
          title: Align(
              alignment:  Alignment(-.4, 0),
              child: Text("Ledger Report ",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
          body: SingleChildScrollView(
            child: StickyHeader(
              header: Container(
                color: TextColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      color: PrimaryColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: TextColor.withOpacity(0.1),
                            padding: EdgeInsets.only(top: 5,bottom: 10),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(3),
                                          border: Border.all(
                                            color: PrimaryColor,
                                          )
                                      ),
                                      margin: EdgeInsets.only(left: 10),
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 2,left: 10,right: 17,bottom: 2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4.0),
                                              child: Icon(Icons.calendar_today_outlined,size: 25,color: TextColor,),
                                            ),GestureDetector(
                                              onTap: (){
                                                _selectDate2(context);
                                              },
                                              child:Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    getTranslated(context, 'Date'),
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
                                      margin: EdgeInsets.only(right: 10),
                                      height: 40,
                                      width: 70,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(3),
                                          border: Border.all(
                                            color: PrimaryColor,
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
                                      onPressed: () {

                                        setState(() {
                                          loadersho =true;
                                        });

                                        frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
                                        masterledger(frmDate);


                                      },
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
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  masterLedger.length == 0 ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DoteLoader(),
                    ],
                  ): ListView.builder(
                      controller: _controllerList,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount:masterLedger.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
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
                                      Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                      color: PrimaryColor.withOpacity(0.5),
                                                      width: 1,
                                                    ))
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(getTranslated(context, 'Transaction Time'),style: TextStyle(fontSize: 10,),),
                                                    Text(masterLedger[index]["Date"] == null ? "0 0 0" :masterLedger[index]["Date"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),)
                                                  ],
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(getTranslated(context, 'Amount'),style: TextStyle(fontSize: 10,),),
                                                    Text(
                                                      "\u{20B9} " + masterLedger[index]["Amount"].toString(),
                                                      overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.only(top: 3,bottom: 3,),
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                      color: PrimaryColor.withOpacity(0.5),
                                                      width: 1,
                                                    ))
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(getTranslated(context, 'Description') + ": ",style: TextStyle(fontSize: 12),),
                                                Expanded(child: Container(alignment: Alignment.centerRight,child: Text(masterLedger[index]["Particulars"] == null ? "0 0 0" :masterLedger[index]["Particulars"],style: TextStyle(color: SecondaryColor,fontSize: 12),overflow: TextOverflow.clip,))),
                                              ],
                                            ),
                                          ),
                                          // CustomerInfo1(
                                          //   firstText: "ID",
                                          //   secondText: inforeport[index]["RequestId"].toString() == null ? "..." :inforeport[index]["RequestId"].toString(),
                                          // ),
                                        ],
                                      ),

                                      Container(
                                        height: 1,
                                        color: PrimaryColor.withOpacity(0.1),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [

                                          masterLedger[index]["debit"] == 0.0 && masterLedger[index]["credit"] == 0.0 ?
                                          Text("") : Expanded(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  masterLedger[index]["debit"] == 0.00 ? Text(getTranslated(context, 'Credit Balance') , style: TextStyle(fontSize: 10),overflow: TextOverflow.ellipsis,softWrap: true,) : Text(getTranslated(context, 'Debit Balance') ,style: TextStyle(fontSize: 10),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                  /* Text("DR \u{20B9}",style: TextStyle(fontSize: 12),),*/
                                                  masterLedger[index]["debit"] ==  0.00 ?Text("\u{20B9} " + masterLedger[index]["credit"].toString() , style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.right,) : Text("\u{20B9} " + masterLedger[index]["debit"].toString() , style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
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
                                                  Text(getTranslated(context, 'Post Balance') ,style: TextStyle(fontSize: 10),),
                                                  SizedBox(height: 1,),
                                                  Text("\u{20B9} " + masterLedger[index]["Balance"].toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),textAlign: TextAlign.center,)
                                                ],
                                              ),
                                            ),
                                          ),

                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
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
