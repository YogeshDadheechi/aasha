import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:http/http.dart'as http;

import '../dashboard.dart';

class DealerOperatorCommision extends StatefulWidget {
  const DealerOperatorCommision({Key key}) : super(key: key);

  @override
  _DealerOperatorCommisionState createState() => _DealerOperatorCommisionState();
}

class _DealerOperatorCommisionState extends State<DealerOperatorCommision> {



  List operatorInfoList = [];
  String receive = "Select Operator";

  List operatorList = ["Prepaid","Utility","Money","Pancard","AEPS","MPOS","FLIGHT","HOTEL","BUS","MICROATMCASH","VM30PURCHASE"];

  String frmDate = "";
  String toDate = "";
  String retailerId = "ALL";
  bool masterVisible = true;
  bool adminVisible = false;
  String digitalToken = "";
  String digitalCommision = "";
  String physicalToekn = "";
  String physivalCommision = "";

  Future<void> dealerOperatorCommision( String operator) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.vastwebindia.com", "/api/data/DealerOpertorByCommission",{
      "ddltype":operator,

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

      if(receive == "Pancard"){

         digitalToken = data[0]["TokenValueDigital"]== null? "":data[0]["TokenValueDigital"];
         digitalCommision = data[0]["Commission"].toString();
         physicalToekn = data[1]["TokenValuePhysical"].toString();
         physivalCommision = data[1]["Commission"].toString();

         setState(() {

           digitalCommision;
           digitalToken;
           physivalCommision;
           physicalToekn;
         });


      }else {

        setState(() {

          operatorInfoList = data;


        });


      }





    } else {
      throw Exception('Failed to load themes');
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    receive = "Prepaid";
    dealerOperatorCommision(receive);


  }


  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();




  void operatorCommisiondialog(){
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
                                child: Text('Select Operator'.toUpperCase(),
                                  style: TextStyle(color: Colors.white,fontSize: 20),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),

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
                        itemCount: operatorList.length,
                        itemBuilder: (context,  index) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: TextButton(
                                  style: ButtonStyle(
                                    overlayColor: MaterialStateProperty.all(
                                        Colors.transparent),
                                    shadowColor: MaterialStateProperty.all(
                                        Colors.transparent),
                                    backgroundColor: MaterialStateProperty
                                        .all(Colors.transparent),
                                    padding: MaterialStateProperty.all(
                                        EdgeInsets.all(0)),
                                  ),
                                  onPressed: () {
                                    setState(() {

                                      receive = operatorList[index] == null ?"":operatorList[index];

                                      dealerOperatorCommision(receive);

                                    });
                                    Navigator.of(context).pop();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(top: 5),
                                    alignment: Alignment.centerLeft,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [
                                        Text(operatorList[index]== null ? "":operatorList[index]
                                          ,textAlign: TextAlign.left,
                                          style: TextStyle(
                                              color: PrimaryColor),),

                                        Container(
                                          margin: EdgeInsets.only(top: 5),
                                          height: 1,
                                          color: PrimaryColor,)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),),
                  ),
                ),
              ),
            );
          });
        });

  }

  ScrollController _controllerList = new ScrollController();




  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: Align(
          alignment:  Alignment(-.4, 0),
          child: Text("Operator Commision",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,)),
      body: SingleChildScrollView(
        child: Container(
          child: Container(
            color: Colors.white,
            child: StickyHeader(
                header: Container(
                  color: PrimaryColor.withOpacity(0.8),
                  margin: EdgeInsets.only(bottom: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        color: Colors.white,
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
                          onPressed: operatorCommisiondialog,
                          child: Container(
                            child: Row(
                              children: [
                                Expanded(child: Text(receive,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal,fontSize: 16),)),
                                SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                              ],
                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(left: 20,right: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(child: Text("Operator",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),textAlign: TextAlign.start,)),
                            Expanded(child: Text("Operaor Code",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),textAlign: TextAlign.center,)),
                            Expanded(child: Text(" Commision \u{20B9}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),textAlign: TextAlign.end,)),

                          ],
                        ),
                      )

                    ],
                  ),
                ),
                content: receive == "Money" ?Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    operatorInfoList.length == 0 ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("No Data",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                      ],
                    ): ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:operatorInfoList.length,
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
                                        Container(padding: EdgeInsets.only(top: 0.5,bottom: 0.5,),margin: EdgeInsets.only(top: 2,bottom: 2,),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text("VerifyComm",overflow: TextOverflow.ellipsis,
                                                       maxLines: 1,
                                                       style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                       textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_1000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_2000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_3000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_4000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_5000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_6000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_7000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_8000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),

                                                    Text("comm_9000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_10000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_11000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_12000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_13000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_14000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_15000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_16000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_17000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_18000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_19000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_20000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_21000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_22000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_23000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_24000",overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    Text("comm_25000",overflow: TextOverflow.ellipsis,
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
                                                decoration: BoxDecoration(
                                                  border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(operatorInfoList[index]["VerifyComm"].toString() == null ? "": operatorInfoList[index]["VerifyComm"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_1000"].toString() == null ? "":  operatorInfoList[index]["comm_1000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_2000"].toString() == null ? "":  operatorInfoList[index]["comm_2000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_3000"].toString() == null ? "":  operatorInfoList[index]["comm_3000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_4000"].toString() == null ? "":  operatorInfoList[index]["comm_4000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_5000"].toString() == null ? "":  operatorInfoList[index]["comm_5000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_6000"].toString() == null ? "":  operatorInfoList[index]["comm_6000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_7000"].toString() == null ? "":  operatorInfoList[index]["comm_7000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_8000"].toString() == null ? "":  operatorInfoList[index]["comm_8000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_9000"].toString() == null ? "":  operatorInfoList[index]["comm_9000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_10000"].toString() == null ? "":  operatorInfoList[index]["comm_10000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_11000"].toString() == null ? "":  operatorInfoList[index]["comm_11000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_12000"].toString() == null ? "":  operatorInfoList[index]["comm_12000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_13000"].toString() == null ? "":  operatorInfoList[index]["comm_13000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_14000"].toString() == null ? "":  operatorInfoList[index]["comm_14000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_15000"].toString() == null ? "":  operatorInfoList[index]["comm_15000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_16000"].toString() == null ? "":  operatorInfoList[index]["comm_16000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_17000"].toString() == null ? "":  operatorInfoList[index]["comm_17000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_18000"].toString() == null ? "":  operatorInfoList[index]["comm_18000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_19000"].toString() == null ? "":  operatorInfoList[index]["comm_19000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_20000"].toString() == null ? "":  operatorInfoList[index]["comm_20000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_21000"].toString() == null ? "":  operatorInfoList[index]["comm_21000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_22000"].toString() == null ? "":  operatorInfoList[index]["comm_22000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_23000"].toString() == null ? "":  operatorInfoList[index]["comm_23000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_24000"].toString() == null ? "":  operatorInfoList[index]["comm_24000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                    Text(operatorInfoList[index]["comm_25000"].toString() == null ? "":  operatorInfoList[index]["comm_25000"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),

                                                  ],
                                                ),
                                              ),
                                            ),



                                          ],
                                        ),
                                        SizedBox(
                                          height: 5,
                                        )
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
                ):
                receive == "AEPS" ?Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    operatorInfoList.length == 0 ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("No Data",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                      ],
                    ): ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:operatorInfoList.length,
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
                                        Container(padding: EdgeInsets.only(top: 0.5,bottom: 0.5,),margin: EdgeInsets.only(top: 2,bottom: 2,),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Container(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                              children: [
                                                                Text("aadharpay",overflow: TextOverflow.ellipsis,
                                                                  maxLines: 1,
                                                                  style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                                  textAlign: TextAlign.center,
                                                                ),
                                                                Text("ministatement",overflow: TextOverflow.ellipsis,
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
                                                            decoration: BoxDecoration(
                                                              border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                                  right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.end,
                                                              children: [
                                                                Text(operatorInfoList[index]["aadharpay"].toString() == null ? "": operatorInfoList[index]["aadharpay"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                                Text(operatorInfoList[index]["ministatement"].toString() == null ? "":  operatorInfoList[index]["ministatement"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),

                                                              ],
                                                            ),
                                                          ),
                                                        ),



                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_500_999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_500_999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_500_999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_500_999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_500_999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_500_999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_500_999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_500_999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_1000_1499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_1000_1499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_1000_1499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_1000_1499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_1000_1499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_1000_1499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_1000_1499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_1000_1499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_1500_1999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_1500_1999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_1500_1999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_1500_1999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_1500_1999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_1500_1999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_1500_1999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_1500_1999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_2000_2499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_2000_2499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_2000_2499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_2000_2499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_2000_2499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_2000_2499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_2000_2499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_2000_2499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_2500_2999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_2500_2999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_2500_2999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_2500_2999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_2500_2999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_2500_2999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_2500_2999",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_2500_2999"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_3000_3499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_3000_3499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_3000_3499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_3000_3499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_3000_3499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_3000_3499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_3000_3499",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_3000_3499"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_3500_5000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_3500_5000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_3500_5000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_3500_5000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_3500_5000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_3500_5000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_3500_5000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_3500_5000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Text("per_5001_10000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["per_5001_10000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("rs_5001_10000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["rs_5001_10000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("maxrs_5001_10000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["maxrs_5001_10000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text("Type_5001_10000",overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                            Text(operatorInfoList[index]["Type_5001_10000"].toString(),overflow: TextOverflow.ellipsis,
                                                              maxLines: 1,
                                                              style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ],
                                                        ),


                                                      ],
                                                    ),

                                                  ],
                                                ),
                                              ),
                                            ),




                                          ],
                                        ),
                                        SizedBox(
                                          height: 5,
                                        )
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
                ):
                receive == "Pancard" ? Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text("Token Value Digital"+digitalToken,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)),
                        Expanded(child: Text(digitalCommision,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),textAlign: TextAlign.end,)),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: Text("Token Value physical"+physicalToekn,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)),
                        Expanded(child: Text(physivalCommision,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),textAlign: TextAlign.end,)),
                      ],
                    )
                  ],
                ):

                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    operatorInfoList.length == 0 ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("No Data",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                      ],
                    ): ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:operatorInfoList.length,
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
                                        Container(padding: EdgeInsets.only(top: 0.5,bottom: 0.5,),margin: EdgeInsets.only(top: 2,bottom: 2,),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      operatorInfoList[index]["OperatorName"].toString() == null ? "": operatorInfoList[index]["OperatorName"].toString(),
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
                                                  border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                ),
                                                child: Column(
                                                  children: [
                                                    Text(operatorInfoList[index]["OperatorCode"].toString() == null ? "":  operatorInfoList[index]["OperatorCode"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(operatorInfoList[index]["Commission"].toString() == null ? "": operatorInfoList[index]["Commission"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                                  ],
                                                ),
                                              ),
                                            ),


                                          ],
                                        ),
                                        SizedBox(
                                          height: 5,
                                        )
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
                )


            ),
          ),
        ),
      ),
    );
  }
}
