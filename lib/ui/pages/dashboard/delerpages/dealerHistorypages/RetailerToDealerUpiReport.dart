//@dart=2.9
import 'dart:convert';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart'as http;
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:sticky_headers/sticky_headers.dart';

import '../../../login/login.dart';

class RetailerToDealerUpiHistory extends StatefulWidget {
  const RetailerToDealerUpiHistory({Key key}) : super(key: key);

  @override
  _RetailerToDealerUpiHistoryState createState() => _RetailerToDealerUpiHistoryState();
}

class _RetailerToDealerUpiHistoryState extends State<RetailerToDealerUpiHistory> {


  String dropdownValue = 'ALL';
  ScrollController _controllerList = ScrollController();

  String frmDate = "";
  String toDate = "";
  String userId2 = "";
  List delHistory = [];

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

  List retailer = [];
  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();


  String retailerName = "Select Retailer Name";
  String retailerId = "";
  String retailerFirm = "";
  String retailerAmount = "";
  String trasactionId = "";
  String retailerCredit = "";

  bool upiconvis = false;
  bool downiconvis = true;
  String statuss = "";

  bool filtervisi = false;
  bool loadersho = false;

  int pageIndex = 1;

  TextEditingController pinController = TextEditingController();
  bool _isloading = false;

  Future<void> dealerChangeStatusManual(String idno11,String Statustype,
      String bankrrn1,String pinco) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/UPI_Manual_Pending_To_Success",{
      "hideupiidres":idno11,
      "hideupiidrestypes":Statustype,
      "txtBankRRN" : bankrrn1,
      "txtcode" :pinco,
    });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa1 = json.decode(response.body);
      var status = dataa1["Message"].toString();

      setState(() {
        _isloading = false;
      });


      if(status == "Success"){

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: status,
          title: "SUCCESS",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RetailerToDealerUpiHistory()));
          },
        );

      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: status,
          title: "FAILED",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
          },
        );
      }


    } else if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }

  }

  Future<void> retailerList() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/retailer_list");
    final http.Response response = await http.post(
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
        retailer = dataa1;

      });


    } else {
      throw Exception('Failed to load themes');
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
                                child: Text(getTranslated(context, 'Select Retailer'),
                                  style: TextStyle(color: TextColor,fontSize: 20),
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
                            labelText:getTranslated(context, 'Search'),
                            hintText:getTranslated(context, 'Search'),
                            labelStyle: TextStyle(color: TextColor),
                            hintStyle: TextStyle(color: TextColor),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon:Icon(Icons.search,color: TextColor,) ,
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                            focusedBorder:  OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide(width: 1,color: TextColor)
                            ),
                          ),
                          style: TextStyle(color: TextColor,fontSize: 20),
                          cursorColor: TextColor,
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
                          itemCount: retailer.length,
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

                                          retailerName = retailer[index]["Name"];
                                          retailerId  =  retailer[index]["UserID"];
                                          retailerFirm = retailer[index]["firmName"];


                                        });
                                        Navigator.of(context).pop();
                                      },
                                      child: Container(
                                        padding: EdgeInsets.only(top: 5),
                                        alignment: Alignment.centerLeft,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(getTranslated(context, 'Name') + ":" +retailer[index]["Name"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                            Text( getTranslated(context, 'FirmName') +" : " +retailer[index]["firmName"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                            Container(margin: EdgeInsets.only(top: 5),height: 1,color: PrimaryColor,)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (retailer[index]["Name"]
                                .toLowerCase()
                                .contains(_textController.text) || retailer[index]["Name"]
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

                                              retailerName = retailer[index]["Name"];
                                              retailerId  =  retailer[index]["UserID"];
                                              retailerFirm = retailer[index]["firmName"];


                                            });
                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(getTranslated(context, 'Name') +retailer[index]["Name"].toString().toUpperCase(),textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                                Text(getTranslated(context, 'FirmName') +retailer[index]["firmName"].toString().toUpperCase() ,textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),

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


  Future<void> retailerDealerUpiReport(String from1 ,String to1,String retailer1,String all1 ) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/api/data/Get_UPI_DealerTransfer_History",
        {

          "txt_frm_date" : from1,
          "txt_to_date" :to1,
          "Retailerid" : retailer1,
          "ddlstatus":all1,
        });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      setState(() {
        loadersho = false;
      });

      var dataa1 = json.decode(response.body);
      var listUpi = dataa1["Upitxn_Details"];

      setState(() {
        delHistory = listUpi;
      });



    } else {
      throw Exception('Failed to load themes');
    }


  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    retailerList();

    frmDate = "${selectedDate2.toLocal()}".split(' ')[0];
    toDate = "${selectedDate.toLocal()}".split(' ')[0];


    retailerDealerUpiReport(frmDate,toDate,"","");

  }


  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: SimpleAppBarWidget(
          title: Align(
              alignment:  Alignment(-.4, 0),
              child: Text("Add Money By Retailers",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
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
                            color: PrimaryColor.withOpacity(0.8),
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
                                                              statuss = "ALL";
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

                                                    retailerDealerUpiReport(frmDate, toDate, retailerId,statuss, );

                                                  },
                                                ),
                                              ),

                                            ),
                                            SizedBox(height: 5,),

                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 45,
                                        color: PrimaryColor.withOpacity(0.8),
                                        margin: EdgeInsets.all(10),
                                        child: ElevatedButton(
                                          clipBehavior: Clip.none,
                                          autofocus: false,
                                          style: ElevatedButton.styleFrom(
                                              minimumSize: Size(0, 0),
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(4)
                                              ),
                                              side: BorderSide(
                                                  width: 1,
                                                  color: TextColor
                                              ),
                                              shadowColor: Colors.transparent,
                                              primary: Colors.transparent
                                          ),
                                          onPressed: retailerListdialog,
                                          child: Container(
                                            width: 320,
                                            child: Row(
                                              children: [
                                                Expanded(child: Text(retailerName,style: TextStyle(color: TextColor,fontWeight: FontWeight.normal,fontSize: 16),)),
                                                SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: TextColor,),)
                                              ],
                                            ),
                                          ),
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
                  ],
                ),
              ),
              content: Container(
                margin: EdgeInsets.only(top: 15),
                alignment: Alignment.center,
                color: TextColor,
                child: delHistory.length == 0 ? Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(getTranslated(context, 'No Data') ,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),)
                    ],
                  ),

                ):
                Column(
                  children: [
                    ListView.builder(
                        controller: _controllerList,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount:delHistory.length,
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
                                        Container(
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  delHistory[index]["status"] == "Pending"?
                                                  Icon(Icons.watch_later,color: Colors.yellow[800],):
                                                  delHistory[index]["status"] == "Balance"?
                                                  Icon(Icons.format_bold_rounded,color: Colors.brown[800],):
                                                  delHistory[index]["status"] == "Refund"?
                                                  Icon(Icons.refresh_rounded,color: Colors.blue[800],):
                                                  delHistory[index]["status"] == "M_Success"?
                                                  Icon(Icons.check_circle,color: Colors.green,):
                                                  delHistory[index]["status"] == "SUCCESS"?
                                                  Icon(Icons.check_circle,color: Colors.green,):Icon(Icons.cancel,color: Colors.red,),
                                                  SizedBox(width: 5,),
                                                  Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(getTranslated(context, 'Name'),style: TextStyle(fontSize: 10,),),
                                                        Text (delHistory[index]["RetailerName"] == "" ? "....." :delHistory[index]["RetailerName"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                                      ]),
                                                ],
                                              ),
                                              delHistory[index]["status"] == "Pending"?Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: (){
                                                      AwesomeDialog(
                                                        context: context,
                                                        dialogType: DialogType.INFO_REVERSED,
                                                        animType: AnimType.TOPSLIDE,
                                                        title: "Change Status",
                                                        desc: "FAILED To SUCCESS & SUCCESS TO FAILED",
                                                        btnCancelText:"SUCCESS",
                                                        body: InputTextField(
                                                          controller: pinController,
                                                          hint: "Transaction PIN",
                                                          label: "Transaction PIN",
                                                          maxLength: 4,
                                                          obscureText: false,
                                                        ),
                                                        btnCancel: GestureDetector(
                                                          onTap: (){

                                                            setState(() {
                                                              _isloading = true;
                                                            });

                                                            String idno = delHistory[index]["idno"].toString();
                                                            String bankrrn = delHistory[index]["BankRRN"].toString();
                                                            String approveStatus = "APPROVED";
                                                            String pinNumber = pinController.text;

                                                            dealerChangeStatusManual(idno,approveStatus,bankrrn,pinNumber);

                                                          },
                                                          child: Container(
                                                            padding: EdgeInsets.all(10),
                                                            decoration: BoxDecoration(
                                                                color: Colors.green,
                                                                borderRadius: BorderRadius.circular(2),
                                                                border: Border.all(
                                                                    width: 1,
                                                                    color: Colors.black
                                                                )
                                                            ),
                                                            child: Center(child:
                                                            _isloading ? Center(child: SizedBox(
                                                              height: 20,
                                                              child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                                            ),) :
                                                            Text("SUCCESS",style: TextStyle(color: Colors.white),)),
                                                          ),
                                                        ),
                                                        btnOk: GestureDetector(
                                                          onTap: (){

                                                            setState(() {
                                                              _isloading = true;
                                                            });
                                                            String idno = delHistory[index]["idno"].toString();
                                                            //String bankrrn = delHistory[index]["BankRRN"].toString();
                                                            String approveStatus = "REJECTED";
                                                            String pinNumber = pinController.text;

                                                            dealerChangeStatusManual(idno,approveStatus,"",pinNumber);
                                                          },
                                                          child: Container(
                                                            padding: EdgeInsets.all(10),
                                                            decoration: BoxDecoration(
                                                                color: Colors.red,
                                                                borderRadius: BorderRadius.circular(2),
                                                                border: Border.all(
                                                                    width: 1,
                                                                    color: Colors.black
                                                                )
                                                            ),
                                                            child: Center(child: _isloading ? Center(child: SizedBox(
                                                              height: 20,
                                                              child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                                            ),) :
                                                            Text("FAILED",style: TextStyle(color: Colors.white),)),
                                                          ),
                                                        ),
                                                      )..show();
                                                    },
                                                    child: Container(
                                                      padding: EdgeInsets.only(top: 2,bottom: 2,right: 2,left: 2),
                                                      decoration: BoxDecoration(
                                                          color: Colors.yellow[800],
                                                          borderRadius: BorderRadius.circular(2),
                                                          border: Border.all(
                                                              color: Colors.black,
                                                              width: 1
                                                          )
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Icon(Icons.repeat,color: Colors.white,size: 17,),
                                                          SizedBox(width: 3,),
                                                          Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text("Change \n Status",style:
                                                                TextStyle(fontSize: 6,color: Colors.white),),
                                                              ]),
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ):
                                              Row(
                                                children: [

                                                  Icon(Icons.repeat,color: Colors.transparent,),
                                                ],
                                              ),
                                              Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text (getTranslated(context, 'Date'),style: TextStyle(fontSize: 10,),),
                                                    Text (delHistory[index]["txndate"] == null ? "0 0 0" :delHistory[index]["txndate"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,),),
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
                                                      "Remain Pre",
                                                      softWrap: true,
                                                      style: TextStyle(fontSize: 10),
                                                      textAlign: TextAlign.left,
                                                    ),
                                                    Text("\u{20B9} " + delHistory[index]["remainpre"].toString(),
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
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                      right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),

                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Text("Charge" ,style: TextStyle(fontSize: 10),),
                                                    Text("\u{20B9} " +delHistory[index]["charge"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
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
                                                    Text("Pay" ,style: TextStyle(fontSize: 10),),
                                                    Text("\u{20B9} " +delHistory[index]["finalpay"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                alignment: Alignment.center,
                                                child: Column(
                                                  children: [
                                                    Text("Remian Post",style: TextStyle(fontSize: 10),),
                                                    Text("\u{20B9} " + delHistory[index]["remainpost"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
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
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text("Bank RRN",style: TextStyle(fontSize: 10,),),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text (delHistory[index]["BankRRN"] == null ? " " :delHistory[index]["BankRRN"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Text("Amount",style: TextStyle(fontSize: 10,),),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text ("\u{20B9} " +delHistory[index]["amt"].toString() == null ? " " :"\u{20B9} " +delHistory[index]["amt"].toString(),style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                              ],
                                            ),
                                          ],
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
      ),
    );
  }
}
