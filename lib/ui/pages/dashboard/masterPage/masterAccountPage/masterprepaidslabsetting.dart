//@dart = 2.9
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:http/http.dart' as http;

import '../../../login/login.dart';

class MasterPrepaidSlabSetting extends StatefulWidget {
  const MasterPrepaidSlabSetting({Key key}) : super(key: key);

  @override
  _MasterPrepaidSlabSettingState createState() => _MasterPrepaidSlabSettingState();
}

class _MasterPrepaidSlabSettingState extends State<MasterPrepaidSlabSetting> {

  ScrollController listScroll = ScrollController();
  bool prepaidtrue = true;
  List operatorInfoList = [];
  bool commonslab = true;
  bool distributorslab = false;
  bool distributorslablist = false;
  double range1 = 0;
  double range2 = 0;
  double dealerrange1 = 0;
  double dealerrange2 = 0;
  String fff;
  List operatorList = ["Prepaid","Utility","Money","Pancard","Aeps &Aadhar Services","MPOS","FLIGHT","HOTEL","BUS","MICROATMCASH","VM30PURCHASE"];
  List optlistitem = [];

  List dealeroptlistitem = [];

  String username = "ALL";

  Future<void> masterOperatorCommisionlist() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");
    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_common_commision");
    final http.Response response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var amntrange = data["AmountRange"];
      range1 = amntrange[0]["maximum1"];
      range2 = amntrange[0]["maximum2"];
      optlistitem = data["common"];

      setState(() {
        range1;
        range2;
        optlistitem;
      });

    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }
  }

  bool abc = true;
  bool edittextvisibility = true;
  bool savbtnvisibility = false;


  Map map;

  List dataitem = [];

  String dealerid = "null";
  String receive = "Select Dealer";

  void dealerlistdialog(){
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
                  color:PrimaryColor.withOpacity(0.8),
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text("Select Dealer",
                          style: TextStyle(color: TextColor,fontSize: 20),
                          textAlign: TextAlign.center,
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
                        itemCount: dealerlist.length,
                        itemBuilder: (context,  index) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(left: 10,right: 10),
                                  decoration: BoxDecoration(border: Border(bottom: (BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))))),
                                  child: TextButton(
                                    style: ButtonStyle(
                                      overlayColor: MaterialStateProperty.all(Colors.transparent),
                                      shadowColor: MaterialStateProperty.all(Colors.transparent),
                                      backgroundColor: MaterialStateProperty.all(Colors.transparent),
                                      padding: MaterialStateProperty.all(EdgeInsets.all(0)),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        receive = dealerlist[index]["Name"];
                                        username = dealerlist[index]["Name"];
                                        updatenewuser = false;
                                        dealerid = dealerlist[index]["UserID"];
                                      });
                                      Navigator.of(context).pop();
                                      calldealerselectservice(dealerid);
                                    },
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      child: Text(dealerlist[index]["Name"],
                                        style: TextStyle(color: PrimaryColor),),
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

  Future<void> senddatatouser() async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var url = new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_common_commision_update");

    Map map = {
      "common": dataitem,
    };

    String body = json.encode(map);

    try{

      http.Response response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          },
          body: body).timeout(Duration(seconds: 30), onTimeout: () {
      });;

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        optlistitem = dataa["common"];


        setState(() {
          optlistitem;
        });


      } else if (response.statusCode==401){
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      }else{
        throw Exception('Failed to load themes');
      }


    }catch(e){


    }
  }

  Future<void> senddatadestslab(String button) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_user_commision_update",{
      "role":"Dealer",
      "userid":"null",
      "ddlUserId":"null",
      "Button":button
    });

    Map map = {
      "UpdateDealer": dataitem,
    };

    String body = json.encode(map);

    try{

      http.Response response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          },
          body: body).timeout(Duration(seconds: 30), onTimeout: () {
      });;

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        dealeroptlistitem = dataa["UpdateDealer"];


        setState(() {
          dealeroptlistitem;
        });


      } else if (response.statusCode==401){
        final storage = new FlutterSecureStorage();
        storage.deleteAll();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      }else{
        throw Exception('Failed to load themes');
      }


    }catch(e){


    }
  }

  Future<void> senddatadestslab1(String button) async {

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_user_commision_update",{
      "role":"Dealer",
      "userid":dealerid,
      "ddlUserId":"null",
      "Button":button
    });

    Map map = {
      "UpdateDealer": dataitem,
    };

    String body = json.encode(map);

    try{

      http.Response response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          },
          body: body).timeout(Duration(seconds: 30), onTimeout: () {
      });;

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        dealeroptlistitem = dataa["UpdateDealer"];

        setState(() {
          dealeroptlistitem;
        });


      } else {

        throw Exception('Failed');
      }


    }catch(e){


    }
  }

  Future<void> calldealerservice() async {


    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var role = await storage.read(key: "role");
    //var userid = await storage.read(key: "userId");

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_user_commision_update",{
      "role":"Dealer",
      "userid":"null",
      "ddlUserId":"null",
      "Button":"null"
    });

    Map map = {
      "common": optlistitem,
    };

    String body = json.encode(map);

    try{

      http.Response response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          },
          body: body).timeout(Duration(seconds: 30), onTimeout: () {
      });;

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        var amntrange = dataa["AmountRange"];
        dealerrange1 = amntrange[0]["maximum1"];
        dealerrange2 = amntrange[0]["maximum2"];
        dealeroptlistitem = dataa["UpdateDealer"];


        setState(() {
          dealeroptlistitem;
          dealerrange1;
          dealerrange2;
        });


      } else {

        throw Exception('Failed');
      }


    }catch(e){


    }
  }

  Future<void> calldealerselectservice(String userid) async {


    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var role = await storage.read(key: "role");
    //var userid = await storage.read(key: "userId");

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Prepaid_dth_user_commision_update",{
      "role":"Dealer",
      "userid":userid,
      "ddlUserId":"null",
      "Button":"null"
    });

    Map map = {
      "common": optlistitem,
    };

    String body = json.encode(map);

    try{

      http.Response response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          },
          body: body).timeout(Duration(seconds: 30), onTimeout: () {
      });;

      print(response);

      if (response.statusCode == 200) {
        var dataa = json.decode(response.body);
        var amntrange = dataa["AmountRange"];
        dealerrange1 = amntrange[0]["maximum1"];
        dealerrange2 = amntrange[0]["maximum2"];
        dealeroptlistitem = dataa["Dealeruser"];


        setState(() {
          dealeroptlistitem;
          dealerrange1;
          dealerrange2;
          edittextvisibility = true;
          savbtnvisibility = false;
          distributorslablist = true;
        });


      } else {

        throw Exception('Failed');
      }


    }catch(e){


    }
  }

  List dealerlist = [];

  Future<void> dealerList(String master) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/master/distibutorlist", {
      "masterid" :master,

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

      setState(() {
        dealerlist = data;
      });


    } else {
      throw Exception('Failed to load themes');
    }
  }

  List<TextEditingController> _controllers1 = new List();
  List<TextEditingController> _controllers2 = new List();
  List<TextEditingController> _controllers3 = new List();

  bool updatenewuser = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    masterOperatorCommisionlist();
  }

  ScrollController listSlide = ScrollController();

  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: Align(
          alignment:  Alignment(-.4, 0),
          child: Text(getTranslated(context, 'Operator Commission'),style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              child: Container(
                color: TextColor,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(child: Container(
                            margin: EdgeInsets.only(right: 5),
                            child: FlatButton(
                                color: abc == true ? PrimaryColor.withOpacity(0.8): Colors.transparent ,
                                shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor.withOpacity(0.8), width: 1, style: BorderStyle.solid),
                                  borderRadius: new BorderRadius.circular(50),),
                                onPressed: (){
                                  setState(() {
                                    abc = true;
                                    commonslab = true;
                                    distributorslab = false;

                                    edittextvisibility = true;
                                    savbtnvisibility = false;
                                    distributorslablist = false;
                                    dealerid = "ALL";
                                    receive = "Select Dealer";
                                  });
                                  masterOperatorCommisionlist();
                                },
                                child: /*Icon(Icons.home,color: TextColor,),*/
                                Text("Common Slab",style: TextStyle(color: abc == true ? Colors.white: PrimaryColor.withOpacity(0.8),fontSize: 14),)
                            ),
                          ),),
                          Expanded(child: Container(
                            child: FlatButton(
                                color: abc == true ? Colors.transparent: PrimaryColor.withOpacity(0.8),
                                shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor.withOpacity(0.8), width: 1, style: BorderStyle.solid),
                                  borderRadius: new BorderRadius.circular(50),),
                                onPressed: ()async{
                                  setState(() {
                                    abc = false;
                                    commonslab = false;
                                    distributorslab = true;
                                    updatenewuser = true;
                                  });

                                  calldealerservice();
                                  final storage = new FlutterSecureStorage();
                                  var masterid = await storage.read(key: "userId");
                                  dealerList(masterid);
                                },
                                child: /*Icon(Icons.home,color: TextColor,),*/
                                Text("Distributor Slab",style: TextStyle(color: abc == true ? PrimaryColor.withOpacity(0.8): Colors.white,fontSize: 14),)
                            ),
                          ),),

                        ],
                      ),
                    ),

                    Visibility(
                      visible: commonslab,
                      child: Container(
                        padding: EdgeInsets.only(left: 0,right: 0),
                        child:Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                              decoration: BoxDecoration(
                                color: PrimaryColor.withOpacity(0.8),
                                border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(right: 0,left: 7),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                            width: 130,
                                            padding: EdgeInsets.only(top: 10,bottom: 10,),
                                            alignment: Alignment.center,
                                            child: Text(getTranslated(context, 'Operator Name') ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.center,)),
                                            Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                      left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                                ),
                                                alignment: Alignment.center,
                                                child: Column(
                                                  children: [
                                                    Container(
                                                        padding: EdgeInsets.only(top:5,bottom:5,left: 5,right: 5),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                          children: [
                                                            Text("Distributor %",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.right,),
                                                            Visibility(
                                                              visible: savbtnvisibility == false ? true : false,
                                                              child: Container(
                                                                height: 20,
                                                                width: 45,
                                                                child: FlatButton(
                                                                  color: SecondaryColor,
                                                                  shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                                  padding: EdgeInsets.all(0),
                                                                  onPressed: () {
                                                                    setState(() {
                                                                      edittextvisibility = false;
                                                                      savbtnvisibility = true;
                                                                    });
                                                                  },
                                                                  child:Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    children: [
                                                                      Text("Edit",style: TextStyle(fontSize: 12,color: TextColor),),
                                                                      Icon(Icons.edit_outlined,size: 13,color: Colors.white,)
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                              replacement: Container(
                                                                height: 20,
                                                                width: 45,
                                                                child: FlatButton(
                                                                  color: SecondaryColor,
                                                                  shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                                  padding: EdgeInsets.all(0),
                                                                  onPressed: () async{


                                                                    setState(() {
                                                                      edittextvisibility = true;
                                                                      savbtnvisibility = false;
                                                                    });

                                                                    for(int i =0; i < optlistitem.length; i++) {
                                                                      
                                                                      map = {
                                                                        "idno":optlistitem[i]["idno"],
                                                                        "optcode":optlistitem[i]["optcode"].toString(),
                                                                        "OperatorName":optlistitem[i]["OperatorName"],
                                                                        "mastercomm": null,
                                                                        "mastercomm1": null,
                                                                        "mastercomm2": null,
                                                                        "dlmcomm":_controllers1[i].value.text,
                                                                        "dlmcomm1":_controllers2[i].value.text,
                                                                        "dlmcomm2":_controllers3[i].value.text,
                                                                        "dlm_rem_comm": null,
                                                                        "dlm_rem_comm1": null,
                                                                        "dlm_rem_comm2": null,
                                                                        "retailercomm": null,
                                                                        "retailercomm1": null,
                                                                        "retailercomm2": null,
                                                                        "apicomm": null,
                                                                        "whitelabelcomm": null
                                                                      };
                                                                      dataitem.add(map);

                                                                    }

                                                                    senddatatouser();


                                                                  },
                                                                  child:Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    children: [
                                                                      Text("Save",style: TextStyle(fontSize: 12,color: TextColor),),
                                                                      Icon(Icons.save,size: 13,color: Colors.white,)
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )),
                                                    Container(
                                                      height: 1,
                                                      color:PrimaryColor.withOpacity(0.5),
                                                    ),
                                                    Container(
                                                      padding: EdgeInsets.only(right: 7),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                                child: Text("1 To ${range1}",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                                decoration: BoxDecoration(
                                                                  border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                                                ),
                                                                child: Text("${range1 +1} To ${range2}",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                                child: Text("${range2 + 1} & Above",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ))),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: 1,
                                    color:PrimaryColor.withOpacity(0.5),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: PrimaryColor.withOpacity(0.1),width: 1),
                                boxShadow: [BoxShadow(color: PrimaryColor.withOpacity(0.08), blurRadius: .5, spreadRadius: 1, offset: Offset(.0, .0),)],
                              ),
                              padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                              margin: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 10),
                              child: ListView.builder(
                                  controller: listScroll,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount:optlistitem.length,
                                  itemBuilder: (BuildContext context, int index) {

                                    _controllers1.add(new TextEditingController());
                                    _controllers2.add(new TextEditingController());
                                    _controllers3.add(new TextEditingController());
                                    _controllers1[index].text = optlistitem[index]["dlmcomm"].toString();
                                    _controllers2[index].text = optlistitem[index]["dlmcomm1"].toString();
                                    _controllers3[index].text = optlistitem[index]["dlmcomm2"].toString();

                                    return Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.only(right: 7,left: 7),
                                          decoration: BoxDecoration(border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)))),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 130,
                                                height: 30,
                                                alignment: Alignment.center,
                                                padding: EdgeInsets.only(top: 3,bottom: 3),
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                ),
                                                child: Text(optlistitem[index]["OperatorName"],
                                                  overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Visibility(
                                                          visible: edittextvisibility,
                                                          child: Container(
                                                            height: 20,
                                                            padding: EdgeInsets.only(left: 10,right: 10),
                                                            alignment: Alignment.center,
                                                            child: Text(optlistitem[index]["dlmcomm"].toString(),
                                                              overflow: TextOverflow.ellipsis,
                                                              style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold),),
                                                          ),
                                                          replacement: Container(
                                                              height: 20,
                                                              padding: EdgeInsets.only(left: 10,right: 10),
                                                              alignment: Alignment.center,
                                                              child: TextField(
                                                                controller: _controllers1[index],
                                                              )
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          padding: EdgeInsets.only(top: 3,bottom: 3),
                                                          decoration: BoxDecoration(
                                                            border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                                right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                          ),
                                                          alignment: Alignment.center,
                                                          child: Visibility(
                                                            visible: edittextvisibility,
                                                            child: Text(optlistitem[index]["dlmcomm1"].toString(),
                                                              overflow: TextOverflow.ellipsis,
                                                              style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold),),
                                                            replacement: Container(
                                                                height: 20,
                                                                padding: EdgeInsets.only(left: 5,right: 5),
                                                                alignment: Alignment.center,
                                                                child: TextField(
                                                                  controller: _controllers2[index],
                                                                )
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          child: Visibility(
                                                            visible: edittextvisibility,
                                                            child: Text(optlistitem[index]["dlmcomm2"].toString(),
                                                              overflow: TextOverflow.ellipsis,
                                                              style: TextStyle(color:Colors.black,fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                                              replacement: Container(
                                                                height: 20,
                                                                child: TextField(
                                                                  controller: _controllers3[index],
                                                                )
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /*Visibility(
                                                              visible: savbtnvisibility == false ? true : false,
                                                              child: GestureDetector(
                                                                onTap: (){
                                                                  setState(() {
                                                                    edittextvisibility = false;
                                                                    savbtnvisibility = true;
                                                                  });
                                                                },
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  children: [
                                                                    Text("Edit",style: TextStyle(fontSize: 12,color: Colors.black),),
                                                                    Icon(Icons.edit_outlined,size: 13,color: Colors.black,)
                                                                  ],
                                                                ),
                                                              ),
                                                              replacement: GestureDetector(
                                                                onTap: (){
                                                                  setState(() {
                                                                    edittextvisibility = true;
                                                                    savbtnvisibility = false;
                                                                  });
                                                                },
                                                                child: Text("Save",style: TextStyle(fontSize: 12,color: Colors.black),),
                                                              ),
                                                            ),*/
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    );

                                  }
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /******** Dealer Slab ******/

                    Visibility(
                      visible: distributorslab,
                      child: Container(
                        padding: EdgeInsets.only(left: 0,right: 0),
                        child:Column(
                          children: [

                            Container(
                              margin: EdgeInsets.only(bottom: 0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 45,
                                    margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                                    child: ElevatedButton(
                                      clipBehavior: Clip.none,
                                      autofocus: false,
                                      style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10),
                                          minimumSize: Size(0, 0),
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4)
                                          ),
                                          side: BorderSide(
                                              width: 1,
                                              color: PrimaryColor.withOpacity(0.8),
                                          ),
                                          shadowColor: Colors.transparent,
                                          primary: Colors.transparent
                                      ),
                                      onPressed: dealerlistdialog,
                                      child: Container(
                                        child: Row(
                                          children: [
                                            Expanded(child:
                                            Text(receive,style: TextStyle(color: Colors.black,fontWeight: FontWeight.normal,fontSize: 16),)),
                                            SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor.withOpacity(0.8),),)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),

                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(bottom: 10,left: 10,right: 10,),
                              child: Visibility(
                                visible: savbtnvisibility == true ? false : true,
                                child: Container(
                                  width: 100,
                                  child: FlatButton(
                                    color: SecondaryColor,
                                    shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                    padding: EdgeInsets.all(5),
                                    onPressed: () {
                                      setState(() {
                                        edittextvisibility = false;
                                        savbtnvisibility = true;
                                        distributorslablist = true;
                                      });
                                    },
                                    child:Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text("Edit Slab",style: TextStyle(fontSize: 12,color: TextColor),),
                                        Icon(Icons.edit_outlined,size: 13,color: Colors.white,)
                                      ],
                                    ),
                                  ),
                                ),
                                replacement: Container(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Visibility(
                                        visible: updatenewuser,
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(5),
                                          onPressed: () async{

                                            setState(() {
                                              edittextvisibility = true;
                                              savbtnvisibility = false;
                                              distributorslablist = false;
                                            });

                                            for(int i =0; i < dealeroptlistitem.length; i++){

                                              map = {
                                                "idno":dealeroptlistitem[i]["idno"],
                                                "comm":_controllers1[i].value.text,
                                                "comm1":_controllers2[i].value.text,
                                                "comm2":_controllers3[i].value.text,
                                                "OperatorName":dealeroptlistitem[i]["OperatorName"],
                                                "optcode":dealeroptlistitem[i]["optcode"].toString(),
                                              };
                                              dataitem.add(map);
                                            }


                                            senddatadestslab("Update Existing and New Users");


                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text("Update Existing & New Users",style: TextStyle(fontSize: 12,color: TextColor),),
                                            ],
                                          ),
                                        ),
                                      ),
                                      FlatButton(
                                        color: SecondaryColor,
                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                        padding: EdgeInsets.all(5),
                                        onPressed: () async{
                                          setState(() {
                                            edittextvisibility = true;
                                            savbtnvisibility = false;
                                            distributorslablist = false;
                                          });


                                          if(dealerid !="null" || dealerid != "ALL"){

                                            for(int i =0; i < dealeroptlistitem.length; i++){

                                              map = {
                                                "idno":dealeroptlistitem[i]["idno"],
                                                "comm":_controllers1[i].value.text,
                                                "comm1":_controllers2[i].value.text,
                                                "comm2":_controllers3[i].value.text,
                                                "OperatorName":dealeroptlistitem[i]["OperatorName"],
                                                "optcode":dealeroptlistitem[i]["optcode"].toString(),
                                              };
                                              dataitem.add(map);
                                            }

                                            senddatadestslab1("Update For Existing Users");


                                          }else{

                                            for(int i =0; i < dealeroptlistitem.length; i++){

                                              map = {
                                                "idno":dealeroptlistitem[i]["idno"],
                                                "comm":_controllers1[i].value.text,
                                                "comm1":_controllers2[i].value.text,
                                                "comm2":_controllers3[i].value.text,
                                                "OperatorName":dealeroptlistitem[i]["OperatorName"],
                                                "optcode":dealeroptlistitem[i]["optcode"].toString(),
                                              };
                                              dataitem.add(map);

                                             }

                                            senddatadestslab("Update For Existing Users");


                                          }


                                        },
                                        child:Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text("Update For Existing Users",style: TextStyle(fontSize: 12,color: TextColor),),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ),

                            Container(
                              padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                              decoration: BoxDecoration(
                                color: PrimaryColor.withOpacity(0.8),
                                border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(right: 0,left: 7),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                            width: 49,
                                            padding: EdgeInsets.only(top: 10,bottom: 10,),
                                            alignment: Alignment.center,
                                            child: Text("User ID",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,)),
                                        Container(
                                            decoration: BoxDecoration(
                                              border: Border(
                                                  left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                            ),
                                            width: 100,
                                            padding: EdgeInsets.only(top: 17,bottom: 17,),
                                            alignment: Alignment.center,
                                            child: Text(getTranslated(context, 'Operator Name') ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,)),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                      left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                                ),
                                                alignment: Alignment.center,
                                                child: Column(
                                                  children: [
                                                    Container(
                                                        padding: EdgeInsets.only(top:5,bottom:5,left: 5,right: 5),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                          children: [
                                                            Text("Distributor %",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.right,),
                                                          ],
                                                        )),
                                                    Container(
                                                      height: 1,
                                                      color:PrimaryColor.withOpacity(0.5),
                                                    ),
                                                    Container(
                                                      padding: EdgeInsets.only(right: 7),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                                child: Text("1 To ${dealerrange1}",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                                decoration: BoxDecoration(
                                                                  border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                                                ),
                                                                child: Text("${dealerrange1 +1} To ${dealerrange2}",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                                child: Text("${dealerrange2 + 1} & Above",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ))),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: 1,
                                    color:PrimaryColor.withOpacity(0.5),
                                  ),
                                ],
                              ),
                            ),

                            Visibility(
                              visible: distributorslablist,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: PrimaryColor.withOpacity(0.1),width: 1),
                                  boxShadow: [BoxShadow(color: PrimaryColor.withOpacity(0.08), blurRadius: .5, spreadRadius: 1, offset: Offset(.0, .0),)],
                                ),
                                padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                                margin: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 10),
                                child: ListView.builder(
                                    controller: listScroll,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount:dealeroptlistitem.length,
                                    itemBuilder: (BuildContext context, int index) {

                                      _controllers1.add(new TextEditingController());
                                      _controllers2.add(new TextEditingController());
                                      _controllers3.add(new TextEditingController());

                                      _controllers1[index].text = dealeroptlistitem[index]["comm"].toString();
                                      _controllers2[index].text = dealeroptlistitem[index]["comm1"].toString();
                                      _controllers3[index].text = dealeroptlistitem[index]["comm2"].toString();

                                   
                                      
                                      return Column(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.only(right: 7,left: 7),
                                            decoration: BoxDecoration(border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)))),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  width: 50,
                                                  height: 30,
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.only(top: 3,bottom: 3),
                                                  decoration: BoxDecoration(
                                                    border: Border(
                                                        right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                  ),
                                                  child: Text(username,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                ),
                                                Container(
                                                  width: 100,
                                                  height: 30,
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.only(top: 3,bottom: 3),
                                                  decoration: BoxDecoration(
                                                    border: Border(right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                  ),
                                                  child: Text(dealeroptlistitem[index]["OperatorName"],
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                ),
                                                Expanded(
                                                  child: Container(
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Visibility(
                                                            visible: edittextvisibility,
                                                            child: Container(
                                                              height: 20,
                                                              padding: EdgeInsets.only(left: 5,right: 5),
                                                              alignment: Alignment.center,
                                                              child: Text(dealeroptlistitem[index]["comm"].toString(),
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold),),
                                                            ),
                                                            replacement: Container(
                                                                height: 20,
                                                                padding: EdgeInsets.only(left: 5,right: 5),
                                                                alignment: Alignment.center,
                                                                child: TextField(
                                                                  controller: _controllers1[index],
                                                                )
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                            padding: EdgeInsets.only(top: 3,bottom: 3),
                                                            decoration: BoxDecoration(
                                                              border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                                  right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                            ),
                                                            alignment: Alignment.center,
                                                            child: Visibility(
                                                              visible: edittextvisibility,
                                                              child: Text(dealeroptlistitem[index]["comm1"].toString(),
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold),),
                                                              replacement: Container(
                                                                  height: 20,
                                                                  padding: EdgeInsets.only(left: 5,right: 5),
                                                                  alignment: Alignment.center,
                                                                  child: TextField(
                                                                    controller: _controllers2[index],
                                                                  )
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                            child: Visibility(
                                                              visible: edittextvisibility,
                                                              child: Text(dealeroptlistitem[index]["comm2"].toString(),
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                                              replacement: Container(
                                                                  padding: EdgeInsets.only(left: 5,),
                                                                  height: 20,
                                                                  child: TextField(
                                                                    controller: _controllers3[index],
                                                                  )
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        /*Visibility(
                                                                visible: savbtnvisibility == false ? true : false,
                                                                child: GestureDetector(
                                                                  onTap: (){
                                                                    setState(() {
                                                                      edittextvisibility = false;
                                                                      savbtnvisibility = true;
                                                                    });
                                                                  },
                                                                  child: Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    children: [
                                                                      Text("Edit",style: TextStyle(fontSize: 12,color: Colors.black),),
                                                                      Icon(Icons.edit_outlined,size: 13,color: Colors.black,)
                                                                    ],
                                                                  ),
                                                                ),
                                                                replacement: GestureDetector(
                                                                  onTap: (){
                                                                    setState(() {
                                                                      edittextvisibility = true;
                                                                      savbtnvisibility = false;
                                                                    });
                                                                  },
                                                                  child: Text("Save",style: TextStyle(fontSize: 12,color: Colors.black),),
                                                                ),
                                                              ),*/
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      );

                                    }
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],),
      ),
    );
  }
}
