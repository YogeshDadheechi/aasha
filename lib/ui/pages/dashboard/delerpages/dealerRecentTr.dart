import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart'as http;
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/holdAndCreditPage.dart';

class DealerRecentTra extends StatefulWidget {
  const DealerRecentTra({Key key}) : super(key: key);

  @override
  _DealerRecentTraState createState() => _DealerRecentTraState();
}

class _DealerRecentTraState extends State<DealerRecentTra> {

  String topEntry = "";

  List dealerDetails = [];
  List dealerFullDetails = [];

  Future<void> dealerRecentHistory( String top ) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.vastwebindia.com", "/api/data/_Recent_Transaction",
        {
          "topentry" : top,

        });
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);

      setState(() {

        dealerDetails = dataa1;

      });


    } else {
      throw Exception('Failed to load themes');
    }


  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();


    topEntry = "0";

    dealerRecentHistory(topEntry,);
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: ListView.builder(
          itemCount: dealerDetails.length,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 25,
                                        width: 25,
                                        child: CircleAvatar(
                                            backgroundColor: Colors.transparent,
                                            child:dealerDetails[index]["tbl1"]["Operator_type"] == "MicroATM" ?
                                            Image.asset("assets/pngImages/Pos.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Housing Society" ?
                                            Image.asset("assets/pngImages/Society.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Aadharpay" ?
                                            Image.asset("assets/pngImages/Aadhaar-Pay.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "AEPS" ?
                                            Image.asset("assets/pngImages/Aeps.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "LPG Gas" ?
                                            Image.asset("assets/pngImages/gas-tank.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "PrePaid" ?
                                            Image.asset("assets/pngImages/mobile-phone.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Subscription" ?
                                            Image.asset("assets/pngImages/subscribe.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "DTH" ?
                                            Image.asset("assets/pngImages/DTH.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Flight" ?
                                            Image.asset("assets/pngImages/airplane.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "PAN" ?
                                            Image.asset("assets/pngImages/penCard.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Electricity" ?
                                            Image.asset("assets/pngImages/Electricity.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Fastag" ?
                                            Image.asset("assets/pngImages/toll-road.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Hotel" ?
                                            Image.asset("assets/pngImages/hotel.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Money" ?
                                            Image.asset("assets/pngImages/money-transfer.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "DTH" ?
                                            Image.asset("assets/pngImages/DTH.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "PostPaid" ?
                                            Image.asset("assets/pngImages/mobile-phone.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "Security" ?
                                            Image.asset("assets/pngImages/antivirus.png",width: 25,height: 25,)
                                                :dealerDetails[index]["tbl1"]["Operator_type"] == "DigitalVoucher" ?
                                            Image.asset("assets/pngImages/voucher.png",width: 25,height: 25,)
                                                :Image.asset("assets/pngImages/UPI.png",width: 25,height: 25,)
                                        ),
                                      ),
                                      SizedBox(
                                        width: 8,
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
                                                "Type",
                                                softWrap: true,
                                                style: TextStyle(fontSize: 12),
                                                textAlign: TextAlign.left,
                                              ),
                                              SizedBox(height: 1,),
                                              Text(
                                                dealerDetails[index]["tbl1"]["Operator_type"],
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
                                  alignment: Alignment.center,
                                  child: Column(
                                    children: [
                                      Text("amount".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,softWrap: true,),
                                      SizedBox(height: 1,),
                                      Text(dealerDetails[index]["tbl1"]["Amount"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 2,
                                height: 25,
                                child: Container(
                                  width: 2,
                                  color: Colors.black12,
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("Commission".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                      SizedBox(height: 1,),
                                      Text(dealerDetails[index]["tbl1"]["Comm"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          Container(
                            child:Column(
                              children: [
                                CustomerInfo1(
                                  firstText: "Description",
                                  secondText: dealerDetails[index]["tbl1"]["Description"],
                                ),
                                Container(
                                  height: 1,
                                  color: PrimaryColor.withOpacity(0.1),
                                ),
                                CustomerInfo1(
                                  firstText: "Date",
                                  secondText: dealerDetails[index]["tbl1"]["Date"],
                                ),
                                Container(
                                  height: 1,
                                  color: PrimaryColor.withOpacity(0.1),
                                ),

                              ],
                            ),
                          ),

                          Container(
                            height: 1,
                            color: PrimaryColor.withOpacity(0.1),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(top: 4),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Pre \u{20B9}",
                                              softWrap: true,
                                              style: TextStyle(fontSize: 12),
                                              textAlign: TextAlign.left,
                                            ),
                                            SizedBox(height: 1,),
                                            Text(
                                              "\u{20B9} " + dealerDetails[index]["tbl1"]["UserPre"].toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(fontWeight: FontWeight.bold),
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      )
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
                                  alignment: Alignment.center,
                                  child: Column(
                                    children: [
                                      Text("Post \u{20B9}",style: TextStyle(fontSize: 12),),
                                      SizedBox(height: 1,),
                                      Text("\u{20B9} " +dealerDetails[index]["tbl1"]["UserPost"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 2,
                                height: 25,
                                child: Container(
                                  width: 2,
                                  color: Colors.black12,
                                ),
                              ),
                              dealerDetails[index]["tbl1"]["Cr"] == 0.00 && dealerDetails[index]["tbl1"]["Dr"] == 0.00 ?
                              Text("") : Expanded(
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      dealerDetails[index]["tbl1"]["Dr"] == 0.00 ? Text("Credit \u{20B9}".toUpperCase(), style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,softWrap: true,) : Text("Debit \u{20B9}".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,softWrap: true,),
                                      /* Text("DR \u{20B9}",style: TextStyle(fontSize: 12),),*/
                                      SizedBox(height: 1,),
                                      dealerDetails[index]["tbl1"]["Dr"] ==  0.00 ?Text("\u{20B9} " + dealerDetails[index]["tbl1"]["Cr"].toString() , style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,) : Text("\u{20B9} " + dealerDetails[index]["tbl1"]["Dr"].toString() , style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                    ],
                                  ),
                                ),
                              )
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
                  height: 10,
                )
              ],
            );

          }),
    );
  }
}
