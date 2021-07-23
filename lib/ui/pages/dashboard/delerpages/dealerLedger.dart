import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:http/http.dart'as http;



class DealerLedger extends StatefulWidget {
  const DealerLedger({Key key}) : super(key: key);

  @override
  _DealerLedgerState createState() => _DealerLedgerState();
}

class _DealerLedgerState extends State<DealerLedger> {


  List dealerLedger = [];

  String frmDate = "";
  String RequestId = "";
  String Amount = "";
  String Particulars = "";
  String Date = "";
  String credit = "";
  String debit = "";
  String Balance = "";


  DateTime selectedDate2 = DateTime.now();

  Future<void> _selectDate2(BuildContext context) async {

    final DateTime picked = await showDatePicker(
        context: context,
        initialDate: selectedDate2,
        firstDate: DateTime(1980),
        lastDate: DateTime(2050));
    if (picked != null && picked != selectedDate2)
      setState(() {
        selectedDate2 = picked;

      });
  }

  Future<void> dealledgr(String frmDate) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.vastwebindia.com", "/api/Dealer/DealerLedger",{
      "txt_frm_date":frmDate,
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
      var data = json.decode(response.body);
      var rep = data["Report"];



      setState(() {

        dealerLedger = rep;


      });

    } else {
      throw Exception('Failed to load themes');
    }
  }

  ScrollController listScroll = ScrollController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];

    dealledgr(frmDate);
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: SingleChildScrollView(
          child: StickyHeader(
            header: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    color: PrimaryColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          color: Colors.white.withOpacity(0.1),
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
                                            child: Icon(Icons.calendar_today_outlined,size: 25,color: Colors.white,),
                                          ),GestureDetector(
              onTap: (){
                _selectDate2(context);
              },
              child:Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Date",
                                                style: TextStyle(
                                                    fontSize: 10, color: Colors.white),
                                              ),
                                              Text(
                                                "${selectedDate2.toLocal()}".split(' ')[0],
                                                style: TextStyle(
                                                    fontSize: 14, color: Colors.white),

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
                                    child:IconButton(
                                      icon: Icon(
                                        Icons.search,
                                      ),
                                      iconSize: 25,
                                      color: Colors.white,
                                      splashColor: Colors.purple,
                                      onPressed: () {

                                        frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
                                        dealledgr(frmDate);


                                      },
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
            content: Container(
              alignment: Alignment.center,
              color: Colors.white,
              child: dealerLedger.length == 0 ? Container(
                  height: 50,
                  child: DoteLoader()) :ListView.builder(
                  controller: listScroll,
                  shrinkWrap: true,
                  itemCount: dealerLedger.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      children: [
                        ListTile(
                          title:Container(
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
                            margin:
                            EdgeInsets.only(left: 0, right: 0, top: 6, bottom: 0),
                            padding: EdgeInsets.all(1.0),

                            child: Container(
                              color:Colors.white.withOpacity(0.5),
                              padding: EdgeInsets.all(4),

                              child: Column(
                                children: [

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
                                                mainAxisAlignment: MainAxisAlignment.start,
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
                                                            "Request Id",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            dealerLedger[index]["RequestId"].toString(),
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


                                          Expanded(
                                            child: Container(
                                              alignment: Alignment.centerRight,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text("Amount".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                  SizedBox(height: 1,),
                                                  Text(dealerLedger[index]["Amount"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(top: 0.0),
                                    child: Container(
                                      color: Colors.white,
                                      padding: EdgeInsets.only(bottom: 4,top: 4,left: 2,right: 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [

                                          Text(
                                            'Particular',
                                            style: TextStyle(fontSize: 16),
                                          ),


                                          Text(
                                            dealerLedger[index]["Particulars"].toString(),
                                            style: TextStyle(fontSize: 16),
                                            textAlign: TextAlign.end,
                                          ),


                                        ],
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(top: 0.0),
                                    child: Container(
                                      margin: EdgeInsets.only(top: 5),
                                      color: Colors.white,
                                      padding: EdgeInsets.only(bottom: 4,top: 4,left: 2,right: 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [

                                          Text(
                                            'Date',
                                            style: TextStyle(fontSize: 16),
                                          ),


                                          Text(
                                            dealerLedger[index]["Date"].toString(),
                                            style: TextStyle(fontSize: 16),
                                            textAlign: TextAlign.end,
                                          ),


                                        ],
                                      ),
                                    ),
                                  ),

                                  Container(
                                    transform: Matrix4.translationValues(0.0, 0.0, 0.0),
                                    margin: EdgeInsets.only(top: 4),
                                    padding: EdgeInsets.fromLTRB(4, 2, 2,4),
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 0.0),

                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(bottom: 0),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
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
                                                            "Credit",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            dealerLedger[index]["credit"].toString(),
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


                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(bottom: 0),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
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
                                                            "Debit",
                                                            softWrap: true,
                                                            style: TextStyle(fontSize: 12),
                                                            textAlign: TextAlign.center,
                                                          ),
                                                          SizedBox(height: 1,),
                                                          Text(
                                                            dealerLedger[index]["debit"].toString(),
                                                            overflow: TextOverflow.ellipsis,
                                                            maxLines: 1,
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                            textAlign: TextAlign.center,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  )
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
                                                  Text("Balance".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                  SizedBox(height: 1,),
                                                  Text(dealerLedger[index]["Balance"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),


                          ),
                          onTap: (){
                            /*Navigator.push(context, MaterialPageRoute(builder: (context) =>RetailerDetail()));*/
                          },
                        ),

                      ],

                    );

                  }),
            ),
          ),

        ),
      ),
    );
  }
}
