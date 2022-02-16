import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/Shareimpshistory.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';


class Impshistorypage extends StatefulWidget {
  const Impshistorypage({Key key}) : super(key: key);

  @override
  _ImpshistorypageState createState() => _ImpshistorypageState();
}

class _ImpshistorypageState extends State<Impshistorypage> {
  String frmDate = "";
  String toDate = "";
  bool _isloading = false;
  int get count => rechhislist.length;

  List rechhislist = [];

  List<int> list = [];

  List statusdorp= ["ALL","Success","Failed"];

  int present = 0;
  int perPage;
  int pageIndex = 1;
  List originalItems = [];
  List items = [];

  int id = 1;
  bool idpr = false;
  String statuss = "ALL";
  String paymode = "ALL";

  bool upiconvis = false;
  bool downiconvis = true;

  bool filtervisi = false;
  var userid;
  bool loadersho = false;
  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2 = DateTime.now();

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

  Future<void> Impshistory(String pgrind ,String retailerid, String fromdate, String todate, String role,String status, String trantypr, String sendnum) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    try{

      var uri =
      new Uri.http("api.vastwebindia.com", "/Money/api/Money/GetBeneIMPSReport", {
        "pageindex": pgrind,
        "pagesize": "500",
        "role": role,
        "Id": retailerid,
        "txt_frm_date": fromdate,
        "txt_to_date": todate,
        "status": status,
        "transtype":trantypr,
        "senderno":sendnum,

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

          final snackBar2 = SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.black),textAlign: TextAlign.center),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar2);

        });
      });

      print(response);

      if (response.statusCode == 200) {
        setState(() {
          loadersho = false;
          _isloading = false;
        });
        var data = json.decode(response.body);

        if(data.length < 20){

          setState(() {
            present = 0;
            perPage = data.length;
          });
        }else{

          if(status == "FAILED" || status == "SUCCESS" || status == "Pending" || status == "ALL"){

            setState(() {
              present = 0;
              perPage = 20;
            });

          }else{

            setState(() {
              perPage = 20;
            });
          }

        }

        print(perPage);

        setState(() {
          originalItems = data;
          items.addAll(originalItems.getRange(present, present + perPage));
          present = present + perPage;
        });


      } else {
        _isloading = false;
        throw Exception('Failed');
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

    retid();
  }

  void retid() async{

    final storage = new FlutterSecureStorage();
    userid = await storage.read(key: "userId");
    Impshistory(pageIndex.toString(),userid, frmDate, toDate, "Retailer","ALL","ALL","");
  }


  bool notLaunchUrl = false;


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
                child: Text(getTranslated(context, 'IMPS History'),style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
            elevation: 0,
            toolbarHeight: 39,
            leadingWidth: 60,
            backgroundColor: PrimaryColor,
          ),
          body: Column(
            children: [
              Container(
                transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                color: TextColor,
                margin: EdgeInsets.only(bottom: 10),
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
                                padding: EdgeInsets.only(top: 5,bottom: 2,right: 10,left: 10), child: Column(
                                children: [

                                  Container(
                                    padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10)
                                      ),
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
                                        labelText: getTranslated(context, 'Search By Sender Acc Number'),
                                        labelStyle: TextStyle(color: TextColor),
                                      ),
                                      maxLength: 10,
                                      cursorColor: TextColor,
                                      style: TextStyle(color: TextColor),
                                    ),
                                  ),
                                  SizedBox(height: 5,),
                                  Container(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            margin: EdgeInsets.only(right: 10,top: 5),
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
                                                    statuss = "ALL";
                                                  });

                                                }else if(val == "Success"){

                                                  setState(() {
                                                    statuss = "SUCCESS";
                                                  });

                                                }else if(val == "Pending"){

                                                  setState(() {
                                                    statuss = "Pending";
                                                  });
                                                }else if(val == "Failed"){

                                                  setState(() {
                                                    statuss = "FAILED";
                                                  });
                                                }


                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5,),
                                        Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(top: 5),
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
                                                  labelText:getTranslated(context, 'Select Mode'),
                                                  labelStyle: TextStyle(color: TextColor),
                                                ),
                                                items:["All Transaction","Ac/c Verification","IMPS" ,"NEFT","UPI","Wallet"].map((item) {
                                                  return new DropdownMenuItem(
                                                    child:   Text(item,style: TextStyle(color: TextColor),),
                                                    value: item,
                                                  );
                                                })?.toList() ??
                                                    [],
                                                onChanged: (String val) {

                                                  if(val == "All Transaction"){

                                                    setState(() {
                                                      paymode = "ALL";
                                                    });

                                                  }else if(val == "Ac/c Verification"){

                                                    setState(() {
                                                      paymode = "IMPS_VERIFY";
                                                    });

                                                  }else if(val == "IMPS" ){

                                                    setState(() {
                                                      paymode = getTranslated(context, 'IMPS') ;
                                                    });
                                                  }else if(val == "NEFT"){

                                                    setState(() {
                                                      paymode = "Online";
                                                    });
                                                  }else if(val == "Wallet"){

                                                    setState(() {
                                                      paymode = "Wallet";
                                                    });
                                                  }

                                                },
                                              ),
                                            ))

                                      ],
                                    ),
                                  )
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
                                      decoration: BoxDecoration(
                                          border: Border.all(width: 2,color: SecondaryColor),
                                          borderRadius: BorderRadius.circular(3)
                                      ),
                                      margin: EdgeInsets.only(left: 6),
                                      child: TextButton(

                                        onPressed: (){
                                          setState(() {
                                            filtervisi = true;
                                            upiconvis = true;
                                            downiconvis = false;
                                          });

                                        },
                                        child: Image.asset('assets/pngImages/downicon2.png',color: SecondaryColor,width: 30,),
                                      )
                                  ),
                                  replacement:Visibility(
                                      visible: upiconvis,
                                      child: Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                              border: Border.all(width: 2,color: SecondaryColor),
                                              borderRadius: BorderRadius.circular(3)
                                          ),
                                          margin: EdgeInsets.only(left: 5),
                                          child: TextButton(
                                              onPressed: (){

                                                setState(() {
                                                  filtervisi = false;
                                                  upiconvis = false;
                                                  _rechanumber.clear();
                                                  statuss = "ALL";
                                                  downiconvis = true;
                                                });



                                              },
                                              child:Transform.rotate(
                                                angle:3.15,
                                                child: Image.asset('assets/pngImages/downicon2.png',color: SecondaryColor,width: 30,),
                                              )
                                            /*Image.asset(
                                                    'assets/pngImages/upicon2.png',
                                                    color: TextColor,),*/
                                          )
                                      )),
                                ),
                                Container(
                                  decoration: BoxDecoration (
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: TextColor,
                                      )
                                  ),
                                  margin: EdgeInsets.only(left: 5,right: 4),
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
                                  margin: EdgeInsets.only(left: 2,right: 2),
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
                                  margin: EdgeInsets.only(right: 3,left: 0),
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
                                          toDate = "${selectedDate.toLocal()}".split(' ')[0];

                                          originalItems.clear();
                                          items.clear();
                                          Impshistory(pageIndex.toString(),userid, frmDate, toDate, "Retailer", statuss,paymode,_rechanumber.text);


                                        },
                                      )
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
                      child: originalItems.length == 0 ? Container(
                        margin: EdgeInsets.only(top: 20,left: 10,right: 10),
                        child: Center(
                          child: Text(getTranslated(context, 'No Data') ,style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                          ),),
                        ),
                      ):
                      Container(
                        margin: EdgeInsets.only(left: 8,right: 8),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ListView.builder(
                              controller: _controllerList,
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemCount: (present <= originalItems.length) ? items.length + 1 : items.length,
                              itemBuilder: (BuildContext context, int index) {
                                return (index == items.length ) ?
                                originalItems.length > 20 ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  color:SecondaryColor,
                                  child: FlatButton(
                                    child: Text(getTranslated(context, 'Load More'),style: TextStyle(color: TextColor),),
                                    onPressed: () {
                                      setState(() {
                                        if((present + perPage )> originalItems.length) {
                                          items.addAll(originalItems.getRange(present, originalItems.length));
                                        } else {
                                          items.addAll(
                                              originalItems.getRange(present, present + perPage));
                                        }
                                        present = present + perPage;
                                      });
                                    },
                                  ),
                                ) :
                                Container(
                                  child: Text(""),
                                ) :

                                Container(
                                  margin: EdgeInsets.only(top: 10),
                                  padding: EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    border: Border.all(width: .8,color: PrimaryColor.withOpacity(0.1),),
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
                                    child: ExpansionTile(
                                      tilePadding: EdgeInsets.zero,
                                      childrenPadding: EdgeInsets.zero,
                                      textColor: Colors.black,
                                      title: Container(
                                        child: Container(

                                          child: Column(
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
                                                            height: 30,
                                                            width: 30,
                                                            alignment: Alignment.center,

                                                            child: CircleAvatar(
                                                                backgroundColor: Colors.transparent,
                                                                child:items[index]["TransactionType"] == "IMPS_VERIFY" ?
                                                                Image.asset("assets/pngImages/UPI.png",width: 25,height: 25,)
                                                                    :items[index]["TransactionType"] == "IMPS" ?
                                                                Image.asset("assets/pngImages/money-transfer.png",width: 25,height: 25,)
                                                                    :items[index]["TransactionType"] == "Wallet" ?
                                                                Image.asset("assets/pngImages/wallet2.png",width: 25,height: 25,)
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
                                                                  Visibility(
                                                                    visible: items[index]["BankName"].toString()== "null" ? true:false,
                                                                    child: Text(
                                                                      getTranslated(context, 'No Name'),
                                                                      style: TextStyle(fontSize: 12),
                                                                      textAlign: TextAlign.left,
                                                                    ),
                                                                    replacement:items[index]["TransactionType"] == "IMPS_VERIFY" ?
                                                                    Container(
                                                                      child: Stack(
                                                                        children: [
                                                                          Container(
                                                                            width: 170,
                                                                            child: Text(
                                                                              items[index]["BankName"],
                                                                              style: TextStyle(fontSize: 9,fontWeight: FontWeight.bold),
                                                                              textAlign: TextAlign.left,
                                                                            ),
                                                                          ),
                                                                          Positioned(
                                                                            right: 0,
                                                                            child: Container(
                                                                              padding: EdgeInsets.only(left: 2,right: 2,top: 2,bottom: 1),
                                                                              decoration: BoxDecoration(
                                                                                  color: Colors.green,
                                                                                  borderRadius: BorderRadius.circular(5)
                                                                              ),
                                                                              child: Text(getTranslated(context, 'Verified'),style: TextStyle(fontSize: 7,color: TextColor),),
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    ) :
                                                                    Container(
                                                                      child: Stack(
                                                                        children: [
                                                                          Container(
                                                                            width: 185,
                                                                            child: Text(
                                                                              items[index]["BankName"],
                                                                              style: TextStyle(fontSize: 9,fontWeight: FontWeight.bold),
                                                                              textAlign: TextAlign.left,
                                                                            ),
                                                                          ),
                                                                          Positioned(
                                                                            right: 0,
                                                                            child: Container(
                                                                              padding: EdgeInsets.only(left: 2,right: 2,top: 2,bottom: 1),
                                                                              decoration: BoxDecoration(
                                                                                  color: Colors.red,
                                                                                  borderRadius: BorderRadius.circular(5)
                                                                              ),
                                                                              child: Text(getTranslated(context, 'Not Verified'),style: TextStyle(fontSize: 7,color: TextColor),),
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(height: 1,),
                                                                  Text(
                                                                    items[index]["AccountNo"],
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
                                                  Container(
                                                    alignment: Alignment.centerRight,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [

                                                        Container(
                                                          alignment: Alignment.centerRight,
                                                          margin: EdgeInsets.only(right: 3),
                                                          child: Column(
                                                            mainAxisAlignment: MainAxisAlignment.end,
                                                            children: [
                                                              Text(items[index]["Status"],style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,textAlign: TextAlign.right,),
                                                              Text("\u{20B9} "+items[index]["Amount"].toString(),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                            ],
                                                          ),
                                                        ),

                                                        items[index]["Status"] == "SUCCESS" ? Icon(Icons.check_circle,color: Colors.green,size: 32,) : items[index]["Status"] == "Pending" ? Icon(Icons.watch_later,color: Colors.yellow[800],size: 32,) :Icon(Icons.cancel,color: Colors.red,size: 32,),

                                                      ],
                                                    ),
                                                  )
                                                ],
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
                                                          margin: EdgeInsets.only(bottom: 3),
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
                                                                        getTranslated(context, 'Ifsc') ,
                                                                        softWrap: true,
                                                                        style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                                        textAlign: TextAlign.left,
                                                                      ),
                                                                      SizedBox(height: 1,),
                                                                      Text(
                                                                        items[index]["IFSC"],
                                                                        overflow: TextOverflow.ellipsis,
                                                                        maxLines: 1,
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
                                                              Text(getTranslated(context, 'Sender No'),style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,),
                                                              SizedBox(height: 1,),
                                                              Text(items[index]["Sender"],style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                            ],
                                                          ),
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
                                                margin: EdgeInsets.only(top: 3,bottom: 3),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [

                                                    Text(
                                                      getTranslated(context, 'Date'),
                                                      style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                    ),


                                                    Text(
                                                      items[index]["M_Date"],
                                                      style: TextStyle(fontSize: 16),
                                                      textAlign: TextAlign.end,
                                                    ),

                                                  ],
                                                ),
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(top: 0,bottom: 3),
                                                height: 1,
                                                color: PrimaryColor.withOpacity(0.1),
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(top: 3),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(
                                                      getTranslated(context, 'Transaction Type'),
                                                      style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [
                                                        items[index]["TransactionType"] == "IMPS_VERIFY" ? Text(
                                                          "A/C VERIFY",
                                                          style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                          textAlign: TextAlign.end,
                                                        ) :Text(
                                                          items[index]["TransactionType"],
                                                          style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                          textAlign: TextAlign.end,
                                                        ),
                                                        Container(
                                                            height: 18,
                                                            width: 18,
                                                            decoration: BoxDecoration(
                                                                color: PrimaryColor.withOpacity(0.3),
                                                                shape: BoxShape.circle
                                                            ),
                                                            padding: EdgeInsets.only(right: 0),
                                                            margin: EdgeInsets.only(left: 3,right: 0,top: 2,bottom: 2),
                                                            child:Icon(Icons.arrow_drop_down_sharp,
                                                              color: TextColor,size: 18,)
                                                        )
                                                      ],
                                                    ),
                                                    Container(
                                                      child: IconButton(
                                                        onPressed: (){


                                                          String date =  items[index]["M_Date"].toString();
                                                          String status = items[index]["Status"];
                                                          String amount = items[index]["Amount"].toString();
                                                          String number = items[index]["Sender"].toString();
                                                          String trnsid = items[index]["TransactionId"].toString();
                                                          String txntype = items[index]["TransactionType"];
                                                          String ifscc = items[index]["IFSC"].toString();
                                                          String bnkname = items[index]["BankName"];
                                                          String accnum = items[index]["AccountNo"].toString();

                                                          Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder: (context) => PrintImpsdata(Number: number,status: status,date: date,trnsid: trnsid,amount: amount,txntype: txntype,accno: accnum,ifsc: ifscc,bnkname: bnkname,)));

                                                        },
                                                        icon: Icon(Icons.share),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),

                                            ],
                                          ),
                                        ),


                                      ),
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              margin: EdgeInsets.only(top: 0,bottom: 3),
                                              height: 1,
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
                                                        margin: EdgeInsets.only(top: 3,bottom: 5),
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
                                                                        Text(
                                                                          getTranslated(context, 'Transaction ID'),
                                                                          style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                                          overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.left,),
                                                                        SizedBox(height: 2,),
                                                                        Text(items[index]["TransactionId"].toString(),textAlign: TextAlign.right,)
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
                                                                          getTranslated(context, 'Mode'),
                                                                          style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                                                                          overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.right,),
                                                                        SizedBox(height: 2,),
                                                                        Text(items[index]["TransactionDeviceType"].toString(),textAlign: TextAlign.right,)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),

                                                              ],
                                                            ),
                                                            Container(
                                                              margin: EdgeInsets.only(top: 5,bottom: 3),
                                                              height: 1,
                                                              color: PrimaryColor.withOpacity(0.1),
                                                            ),
                                                            Container(
                                                              margin: EdgeInsets.only(top: 3,bottom: 3),
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Expanded(
                                                                    child: Container(
                                                                      alignment: Alignment.centerLeft,
                                                                      child: Column(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(getTranslated(context, 'Pre Balance'),
                                                                            textAlign: TextAlign.left,
                                                                            style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                          SizedBox(height: 2,),
                                                                          Text("\u{20B9} " + items[index]["REM_Remain_Pre"].toString(),textAlign: TextAlign.right,)
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 1,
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
                                                                          Text(getTranslated(context, 'Debit') + "\u{20B9}",style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                          SizedBox(height: 2,),
                                                                          Text("\u{20B9} "+items[index]["Debit"].toString(),textAlign: TextAlign.right,)
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 1,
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
                                                                          Text(getTranslated(context, 'Post Balance') ,style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                          SizedBox(height: 2,),
                                                                          Text("\u{20B9} " + items[index]["REM_Remain_Post"].toString(),textAlign: TextAlign.right,)
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),

                                                                ],
                                                              ),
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
                                                                        Text(getTranslated(context, 'GST') + " \u{20B9}",textAlign: TextAlign.left,style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                        SizedBox(height: 2,),
                                                                        Text("\u{20B9} " + items[index]["GST"].toString(),textAlign: TextAlign.right,)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 1,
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
                                                                        Text(getTranslated(context, 'TDS') + " \u{20B9}",style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                        SizedBox(height: 1,),
                                                                        Text("\u{20B9} "+items[index]["TDS"].toString(),textAlign: TextAlign.right,)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 1,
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
                                                                        Text(getTranslated(context, 'My Earn') + " \u{20B9}",style:TextStyle(fontSize: 11,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,softWrap: true,),
                                                                        SizedBox(height: 2,),
                                                                        Text("\u{20B9} " + items[index]["REM_Remain_Post"].toString(),textAlign: TextAlign.right,)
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
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],


                                    ),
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
            ],
          ),
        ),
      ),
    );

  }


}
