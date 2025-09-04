//@dart =2.9
import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart'as http;
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterMainPage.dart';
import 'package:myapp/ui/pages/locations/IpHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

import 'dart:io' as Io;


class ManageAccounts extends StatefulWidget {
  const ManageAccounts({Key key}) : super(key: key);

  @override
  _ManageAccountsState createState() => _ManageAccountsState();
}


ScrollController scrollController = ScrollController();
class _ManageAccountsState extends State<ManageAccounts> {

  //bool visibleInput = false;
  bool visibleText = true;
  bool buttonVisible = false;
  List Banklist = [];
  String bankhint = "Select Your Bank";
  String bankIfsc = "";
  bool btnclick = false;
  bool _isloading = false;
  bool _validate = false;


  List retailerAccountList = [];

  String accountId = "";
  String walletId = "";

  bool editVisible = false;
  bool savebtn = false;
  bool addbtn = true;
  bool circularVisibale  = false;


  TextEditingController bankNameController = TextEditingController();
  TextEditingController ifscCodeController = TextEditingController();
  TextEditingController accHoldernameController = TextEditingController();
  TextEditingController accNumberController = TextEditingController();
  TextEditingController branchController = TextEditingController();


  TextEditingController bankNameController1 = TextEditingController();
  TextEditingController ifscCodeController1 = TextEditingController();
  TextEditingController accHoldernameController1 = TextEditingController();
  TextEditingController accNumberController1 = TextEditingController();
  TextEditingController branchController1 = TextEditingController();




  String modelname = "";
  String androidid = "";
  String lat = "";
  String long = "";
  String city = "";
  String address= "";
  String postcode = "";
  String netname = "";
  String ipadd = "";
  String deviceToken = "device";

  String accHolderName = "";
  String accNumber = "";
  String accIfscCode = "";
  String bankNamee = "";
  String bankBranch = "";
  String lastUpdateStatus = "";

  String cancelCheck = "";
  String cancelCheckPath1 = "";
  String idNumber = "";

  bool checkVisible  = false;
  //bool checkdetails = true;

  String roll1 = "Retailer";

  void uploaddialog() {
    showDialog(

        context: context,
        builder: (BuildContext context) {
          return WillPopScope(
            onWillPop: () async => false,
            child: Container(
              color: Colors.black.withOpacity(0.8),
              alignment: Alignment.topLeft,
              child: AlertDialog(
                insetPadding: EdgeInsets.only(bottom: 0),
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.only(left: 0, right: 0,top: 0),
                contentPadding: EdgeInsets.only(left: 10, right: 10,top: 10,bottom: 15,),
                title: Container(
                  color: PrimaryColor.withOpacity(0.8),
                  padding: EdgeInsets.only(top: 7,bottom: 7,left: 10,right: 10,),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.upload_file,color: SecondaryColor,size: 20,),
                          Container(width: MediaQuery.of(context).size.width/1.6,child: Text(getTranslated(context, 'upload Cancel Check') , style: TextStyle(fontSize: 18,color: TextColor,),overflow: TextOverflow.ellipsis,)),
                        ],
                      ),
                      // Container(
                      //   alignment: Alignment.center,
                      //   height: 25,
                      //   width: 25,
                      //   child: FlatButton(
                      //     color: PrimaryColor.withOpacity(0.8),
                      //     shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor, width: 1, style: BorderStyle.solid),
                      //       borderRadius: new BorderRadius.circular(50),),
                      //     padding: EdgeInsets.all(0),
                      //     onPressed: () => Navigator.of(context).pop(),
                      //     child:Icon(Icons.clear,color: TextColor,size: 22,),
                      //   ),
                      // ),

                    ],
                  ),
                ),
                content: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          alignment: Alignment.centerRight,
                          height: 30,
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(TextColor),
                              shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(
                                  color: SecondaryColor.withOpacity(0.8),
                                  width: 2,
                                  style: BorderStyle.solid
                              ),borderRadius: new BorderRadius.circular(0),),)
                            ),
                   /*         color: TextColor,
                            shape:RoundedRectangleBorder(side: BorderSide(
                                color: SecondaryColor.withOpacity(0.8),
                                width: 2,
                                style: BorderStyle.solid
                            ),borderRadius: new BorderRadius.circular(0),),
                            padding: EdgeInsets.only(left: 5,right: 5,),*/
                            onPressed: () {
                              setState(() {

                                _pickImageFromGallery3();

                              });
                            },
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.insert_photo_outlined,color: SecondaryColor,size: 14,),
                                SizedBox(width: 2,),
                                Container(
                                  width: 100,
                                  child: Text(
                                    getTranslated(context, 'Upload From Gallery'),
                                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 7,),
                      Expanded(
                        child: Container(
                          alignment: Alignment.centerRight,
                          height: 30,
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(TextColor),
                              shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(
                                  color: SecondaryColor.withOpacity(0.8),
                                  width: 2,
                                  style: BorderStyle.solid
                              ),borderRadius: new BorderRadius.circular(0),),)
                            ),
                 /*           color: TextColor,
                            shape:RoundedRectangleBorder(side: BorderSide(
                                color: SecondaryColor.withOpacity(0.8),
                                width: 2,
                                style: BorderStyle.solid
                            ),borderRadius: new BorderRadius.circular(0),),
                            padding: EdgeInsets.only(left: 5,right: 5,),*/
                            onPressed: () {
                              setState(() {

                                _pickImageFromCamera3();

                              });
                            },
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt_rounded,color: SecondaryColor,size: 14,),
                                SizedBox(width: 2,),
                                Container(
                                  width: 100,
                                  child: Text(
                                    getTranslated(context, 'Upload From Camera'),
                                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              ),
            ),
          );
        });
  }

  void viewdialog() {
    showDialog(

        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              insetPadding: EdgeInsets.only(bottom: 0),
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.only(left: 0, right: 0,top: 0),
              contentPadding: EdgeInsets.only(left: 0, right: 0,top: 0,bottom: 0,),
              title: Container(
                color: PrimaryColor.withOpacity(0.8),
                padding: EdgeInsets.only(left: 10, right: 10,top: 10,bottom: 10,),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.image_rounded,color: SecondaryColor,size: 20,),
                        Text(getTranslated(context, 'View Cancel Cheque')  , style: TextStyle(fontSize: 18,color: TextColor),),
                      ],
                    ),
                    Container(
                      alignment: Alignment.center,
                      height: 25,
                      width: 25,
                      child: TextButton(
                        style: ButtonStyle(
                          shape:  MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: PrimaryColor, width: 1, style: BorderStyle.solid),
                            borderRadius: new BorderRadius.circular(50),),
                            ) 
                        ),
                    /*    color: PrimaryColor.withOpacity(0.8),
                        shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor, width: 1, style: BorderStyle.solid),
                          borderRadius: new BorderRadius.circular(50),),
                        padding: EdgeInsets.all(0),*/
                        onPressed: () => Navigator.of(context).pop(),
                        child:Icon(Icons.clear,color: TextColor,size: 22,),
                      ),
                    ),

                  ],
                ),
              ),
              content: Container(
                height: 250,
                padding: EdgeInsets.only(left: 10, right: 10,top: 10,bottom: 10,),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 10,right: 10,bottom: 10,top: 10),
                      decoration: BoxDecoration(
                          border: Border.all(width: 5,color: PrimaryColor)
                      ),
                      child:Image(
                        width: 290,
                        height: 200,
                        fit: BoxFit.fill,
                        image: NetworkImage("https://www.ganeshpay.in/" + cancelCheckPath1),
                      )
                    ),

                  ],
                ),
              ),

            ),
          );
        });
  }


  final panGalleryPicker = ImagePicker();
  _pickImageFromGallery3() async {
    PickedFile pickedFile = await panGalleryPicker.getImage(source: ImageSource.gallery, imageQuality: 50);

    /* File image = File(pickedFile.path);*/

    final bytes2 = Io.File(pickedFile.path).readAsBytesSync();

    cancelCheck = base64Encode(bytes2);


    setState(() {

      uploadCancelCheck(cancelCheck,idNumber,roll1);

      Navigator.of(context).pop();



    });
  }


  final panCamerapicker = ImagePicker();
  _pickImageFromCamera3() async {
    PickedFile pickedFile = await panCamerapicker.getImage(source: ImageSource.camera, imageQuality: 50);

    /*File image = File(pickedFile.path);*/

    final bytes1 = Io.File(pickedFile.path).readAsBytesSync();

    cancelCheck = base64Encode(bytes1);

    setState(() {

      uploadCancelCheck(cancelCheck,idNumber,roll1);

      Navigator.of(context).pop();



    });
  }


  Future<void> uploadCancelCheck(String check ,String id,String roll) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.https("www.ganeshpay.in", "/api/user/Uploadcancelledcheque");
    Map map = {
      "cancelledcheque" : check,
      "cancellchecque_idno" : id,
      "currentrole" : roll,


    };

    String body = json.encode(map);

    http.Response response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: body).timeout(Duration(seconds: 30), onTimeout: (){
      setState(() {

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });
    print(response);

    if (response.statusCode == 201) {
      var dataa = json.decode(response.body);
      var sts = dataa["Message"];


      if (sts == "Image Updated Successfully.") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: sts,
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => ManageAccounts()));},

        );
      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: sts,
          title: getTranslated(context, 'Failed'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();},
        );

      }
    } else {
      throw Exception('Failed');
    }
  }


  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();


  Future<void> bankList() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/AEPS/api/Aeps/banklist");
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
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
      var dataa1 = json.decode(response.body);
      var result = dataa1["RESULT"];
      var addinfo = dataa1["ADDINFO"];
      var status = addinfo["status"];
      var msz = addinfo["message"];
      var data = addinfo["data"];


      setState(() {

        Banklist = data;

      });


    } else {
      throw Exception('Failed to load themes');
    }


  }


  Future<void> bankDetailsSubmit(String idno,String accHolder2,String accNo2,String bankIfsc2,String bankName2,
      String bankAddress2, String ip2,String deviceToken2,String latitude2,String longitude2,
      String model2,String city2,String postal2,String internet2,String address2) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/UpdateRetailerBank");

    Map map = {
      "txtid3": idno,
      "txtaccholder": accHolder2,
      "txtbankaccountno": accNo2,
      "txtifsc": bankIfsc2,
      "txtbankname": bankName2,
      "txtbranchaddress": bankAddress2,
      "IP" : ip2,
      "Devicetoken" : deviceToken2,
      "Latitude" : latitude2,
      "Longitude" : longitude2,
      "ModelNo" : model2,
      "City" : city2,
      "PostalCode" : postal2,
      "InternetTYPE" : internet2,
      "Addresss" : address2,

    };

    String body = json.encode(map);

    http.Response response = await http.post(url,
      headers: {
        "Content-type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      },
      body: body,

    ).timeout(Duration(seconds: 30), onTimeout: (){
      setState(() {

        _isloading = false;

        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });


    print(response);


    if (response.statusCode == 200) {

      setState(() {
        circularVisibale = false;
      });

      var data = json.decode(response.body);
      var status = data["Response"];
      var msz = data["Message"];
      idNumber = data["idno"].toString();


      if (status == "Success") {

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: msz,
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            setState(() {
              //_isloading = false;
              //checkdetails = true;
              //visibleInput = false;

              Navigator.of(context).pop();
              uploaddialog();

            });


           /* Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => ManageAccounts()));*/
            },

        );
      } else {

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: msz,
          title: status,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();},
        );
      }
    }else {

      _isloading = false;

      throw Exception('Failed');
    }
  }


  Future<void> showBankDetails() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/Data/ShowBankinfo");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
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
      var dataa1 = json.decode(response.body);
      var result = dataa1["Response"];
      var message = dataa1["Message"];

      setState(() {

        retailerAccountList = message;


      });




    } else {
      throw Exception('Failed to load themes');
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showBankDetails();
    bankList();
  }


  void banklistdialog(){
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
                                child: Text(getTranslated(context, 'Select Your Bank'),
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
                          itemCount: Banklist.length,
                          itemBuilder: (context,  index) {
                            if (_textController.text.isEmpty) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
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
                                              bankhint = Banklist[index]["bankName"];
                                             /* bankid = Banklist[index]["id"].toString();
                                              bankiin = Banklist[index]["iINNo"] == null ? "":Banklist[index]["iINNo"];*/
                                              btnclick = true;
                                            });
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["bankName"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(height: 1,color: PrimaryColor,margin: EdgeInsets.only(top: 0,bottom: 0),)
                                ],
                              );
                            } else if (Banklist[index]["bankName"]
                                .toLowerCase()
                                .contains(_textController.text) || Banklist[index]["bankName"]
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
                                              bankhint = Banklist[index]["bankName"];

                                              btnclick = true;
                                            });
                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(Banklist[index]["bankName"],textAlign: TextAlign.left,style: TextStyle(color: PrimaryColor),),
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



  @override
  Widget build(BuildContext context) {

    return Material(
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Visibility(
                    visible: addbtn,
                    child:Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: 0,
                            spreadRadius: 1,
                            offset: Offset(.0, .0), // shadow direction: bottom right
                          )
                        ],
                      ),
                      child: Container(
                        margin: EdgeInsets.only(
                            left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                        child: Container(
                          color: TextColor.withOpacity(0.5),
                          padding: EdgeInsets.only(top: 5, bottom: 0, left: 5, right: 5),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.only(top: 0, bottom: 5),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                          color: PrimaryColor.withOpacity(0.5),
                                          width: 3,
                                        ))),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          getTranslated(context, 'Bank Account Information'),
                                          style: TextStyle(
                                              fontSize: 20, color: SecondaryColor),
                                          textAlign: TextAlign.left,
                                        ),

                                        Container(
                                          alignment: Alignment.center,
                                          height: 26,
                                          width: 45,
                                          margin: EdgeInsets.only(top: 2),
                                          child: TextButton(
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all(SecondaryColor),
                                              shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),)
                                            ),
                                           /* color: SecondaryColor,
                                            shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                            padding: EdgeInsets.all(0),*/
                                            onPressed: () {
                                              setState(() {
                                                addbtn = false;
                                                editVisible = false;
                                                savebtn = true;

                                              });
                                            },
                                            child:Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.add_outlined,
                                                  size: 14,
                                                  color: TextColor,
                                                ),
                                                Text(getTranslated(context, 'Add'),style: TextStyle(fontSize: 12,color: TextColor),),
                                              ],
                                            ),
                                          ),
                                        ),

                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              FutureBuilder(
                                builder: (context, projectSnap) {
                                  if (projectSnap.connectionState ==
                                      ConnectionState.none &&
                                      projectSnap.hasData == null) {
                                    //print('project snapshot data is: ${projectSnap.data}');
                                    return Container();
                                  }
                                  return ListView.builder(
                                    controller: listSlide,
                                    shrinkWrap: true,
                                    itemCount: retailerAccountList.length,
                                    padding: EdgeInsets.zero,
                                    scrollDirection: Axis.vertical,
                                    itemBuilder: (BuildContext context, int index) {
                                      return Stack(
                                        children: [

                                          Container(
                                            margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                            padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                            decoration: BoxDecoration(
                                                color: TextColor,
                                                border: Border.all(
                                                  color: PrimaryColor.withOpacity(0.1),
                                                  width: 1,
                                                )),
                                            child: Column(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.only(top: 5, bottom: 5),
                                                  decoration: BoxDecoration(
                                                      border: Border(
                                                          bottom: BorderSide(
                                                            color: PrimaryColor.withOpacity(0.1),
                                                            width: 1,
                                                          ))),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(
                                                            getTranslated(context, 'Bank Name'),
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          Text(
                                                            getTranslated(context, 'IFSC Code'),
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.right,
                                                          ),


                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                            child:retailerAccountList[index]["Bank_Name"] == null ? DoteLoader():  Text(retailerAccountList[index]["Bank_Name"],
                                                              style: TextStyle(
                                                                  fontSize: 14,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.left,
                                                              overflow: TextOverflow.clip,
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child:retailerAccountList[index]["IFSC_CODE"].toString() == null ? DoteLoader():  Text(retailerAccountList[index]["IFSC_CODE"].toString(),style: TextStyle(
                                                                fontSize: 14,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.right,
                                                              overflow: TextOverflow.clip,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.only(top: 5, bottom: 5),
                                                  decoration: BoxDecoration(
                                                      border: Border(
                                                          bottom: BorderSide(
                                                            color: PrimaryColor.withOpacity(0.1),
                                                            width: 1,
                                                          ))),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(
                                                            getTranslated(context, 'Account Holder Name'),
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          Text(
                                                            getTranslated(context, 'Account No'),
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.right,
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                            child: retailerAccountList[index]["AcconutHolderName"] == null ? DoteLoader(): Text(retailerAccountList[index]["AcconutHolderName"],
                                                              style: TextStyle(
                                                                  fontSize: 14,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.left,
                                                              overflow: TextOverflow.clip,
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child:retailerAccountList[index]["BankAccountNo"].toString() == null ? DoteLoader():  Text(retailerAccountList[index]["BankAccountNo"].toString(),
                                                              style: TextStyle(
                                                                  fontSize: 14,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.right,
                                                              overflow: TextOverflow.clip,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.only(top: 5, bottom: 5),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(
                                                            getTranslated(context, 'Branch') ,
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.left,
                                                          ),
                                                          Text("Account Status",
                                                            style: TextStyle(
                                                              fontSize: 10,),
                                                            textAlign: TextAlign.right,
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                            child:retailerAccountList[index]["Bank_Address"] == null ? DoteLoader():  Text(retailerAccountList[index]["Bank_Address"],
                                                              style: TextStyle(
                                                                  fontSize: 14,fontWeight: FontWeight.bold),
                                                              textAlign: TextAlign.left,
                                                              overflow: TextOverflow.clip,
                                                            ),
                                                          ),
                                                          Container(
                                                            alignment: Alignment.centerRight,
                                                            decoration: BoxDecoration(
                                                              color: TextColor,
                                                              border: Border.all(
                                                                color: PrimaryColor.withOpacity(0.3),
                                                              ),),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                                                Text("Cancel Cheque",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                                                Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    retailerAccountList[index]["Status"] == "Approved" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                                    retailerAccountList[index]["Status"] == "Pending" ? Icon(Icons.watch_later,color: Colors.yellow,size: 20,):
                                                                    Icon(Icons.cancel,color: Colors.red,size: 20,),
                                                                    SizedBox(width: 3,),
                                                                    Container(
                                                                      height: 20,
                                                                      width: 45,
                                                                      margin: EdgeInsets.only(top: 2),
                                                                      child: TextButton(
                                                                        
                                                                        style: ButtonStyle(
                                                                          shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),),
                                                                          
                                                                          backgroundColor: MaterialStateProperty.all(SecondaryColor.withOpacity(0.4))
                                                                        ),
                                                                  /*      color: SecondaryColor.withOpacity(0.4),
                                                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                                        padding: EdgeInsets.all(0),*/
                                                                        
                                                                        onPressed: () {
                                                                          setState(() {



                                                                           /* uploadType = getTranslated(context, 'Selfie Upload');
                                                                            viewType = getTranslated(context, 'Selfie View');*/

                                                                          });

                                                                          if(retailerAccountList[index]["Status"] == "Pending" && retailerAccountList[index]["CancelCheckFile"] == null){

                                                                            setState(() {

                                                                              idNumber = retailerAccountList[index]["Idno"].toString();
                                                                              print(idNumber);

                                                                            });

                                                                            uploaddialog();
                                                                          }else{

                                                                            setState(() {

                                                                              cancelCheckPath1 = retailerAccountList[index]["CancelCheckFile"].toString();
                                                                              print(cancelCheckPath1);
                                                                            });

                                                                            viewdialog();
                                                                          }

                                                                        },
                                                                        child:Text(retailerAccountList[index]["Status"] == "Pending" && retailerAccountList[index]["CancelCheckFile"] == null  ? getTranslated(context, 'Upload')
                                                                            :getTranslated(context, 'View'),style: TextStyle(fontSize: 10,),),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                )
                                                              ],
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
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Visibility(
                                                visible: retailerAccountList[index]["Status"] == "Approved" ? false:true,
                                                child: Positioned(
                                                  top: -0,
                                                  right: -1,
                                                  child: GestureDetector(
                                                    child: Icon(
                                                      Icons.edit,
                                                      size: 16,
                                                      color: Colors.red,

                                                    ),
                                                    onTap: (){

                                                      setState(() {
                                                        editVisible = true;
                                                        addbtn = false;
                                                         idNumber = retailerAccountList[index]["Idno"].toString();

                                                         bankNameController1.text = retailerAccountList[index]["Bank_Name"].toString();
                                                         ifscCodeController1.text = retailerAccountList[index]["IFSC_CODE"].toString();
                                                         accHoldernameController1.text = retailerAccountList[index]["AcconutHolderName"].toString();
                                                         accNumberController1.text = retailerAccountList[index]["BankAccountNo"].toString();
                                                         branchController1.text = retailerAccountList[index]["Bank_Address"].toString();

                                                      });

                                                    },
                                                  ),
                                                ),
                                              ),


                                            ],
                                          )
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: editVisible,
                      child: Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColor.withOpacity(0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                          offset: Offset(.0, .0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                      child: Container(
                        color: TextColor.withOpacity(0.5),
                        padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 0, bottom: 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: PrimaryColor.withOpacity(0.5),
                                        width: 3,
                                      ))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Edit Bank Info",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: Visibility(
                                          visible: circularVisibale == false?false:true,
                                          child: SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  PrimaryColor),
                                              strokeWidth: 2,
                                            ),
                                          ),
                                          replacement: TextButton(
                                            
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all(SecondaryColor),
                                              shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),)
                                                  
                                            ),
                                          /*  color: SecondaryColor,
                                            shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                            padding: EdgeInsets.all(0),*/
                                            onPressed: () {
                                              setState(() async {

                                                if(bankNameController1.text == ""){

                                                  final snackBar2 = SnackBar(
                                                    backgroundColor: Colors.red[900],
                                                    content: Text("Please Select Bank",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                  );
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                }else if(ifscCodeController1.text == ""){

                                                  final snackBar2 = SnackBar(
                                                    backgroundColor: Colors.red[900],
                                                    content: Text("Please Select IFSC Code",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                  );
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                }else if(accHoldernameController1.text == ""){

                                                  final snackBar2 = SnackBar(
                                                    backgroundColor: Colors.red[900],
                                                    content: Text("Please Select Holder Name",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                  );
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                }else if(accNumberController1.text == ""){

                                                  final snackBar2 = SnackBar(
                                                    backgroundColor: Colors.red[900],
                                                    content: Text("Please Write Acc No.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                  );
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                }else if(branchController1.text == ""){

                                                  final snackBar2 = SnackBar(
                                                    backgroundColor: Colors.red[900],
                                                    content: Text("Please Select Branch",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                  );
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                }else{

                                                 setState(() {
                                                   circularVisibale = true;
                                                   editVisible = true;
                                                   savebtn = false;
                                                 });

                                                  final prefs =
                                                  await SharedPreferences.getInstance();
                                                  var dd = IpHelper().getCurrentLocation();
                                                  var hu = IpHelper().getconnectivity();
                                                  var hdddu = IpHelper().getLocalIpAddress();

                                                  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                                                  AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                                                  modelname = androidDeviceInfo.model;
                                                  androidid = androidDeviceInfo.androidId;

                                                  lat = prefs.getString(
                                                      'lat2');
                                                  long = prefs.getString(
                                                      'long2');
                                                  city = prefs.getString(
                                                      'city2');
                                                  address = prefs.getString(
                                                      'add2');
                                                  postcode = prefs.getString(
                                                      'post2');
                                                  netname = prefs.getString(
                                                      'conntype');
                                                  ipadd = prefs.getString(
                                                      'ipaddress');

                                                  bankDetailsSubmit(idNumber,accHoldernameController1.text,accNumberController1.text,
                                                      ifscCodeController1.text,bankNameController1.text,
                                                      branchController1.text,ipadd,deviceToken,lat,long,androidid,city,postcode,netname,address);

                                                }


                                              });
                                            },
                                            child:Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                /*Icon(
                                                  Icons.save_rounded,
                                                  size: 14,
                                                  color: TextColor,
                                                ),*/
                                                Text(getTranslated(context, 'Save'),style: TextStyle(fontSize: 12,color: TextColor),),
                                              ],
                                            ),
                                          ),

                                        )
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: bankNameController1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Bank Name",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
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
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: ifscCodeController1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "IFSC Code",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: accHoldernameController1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Account Holder Name",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: accNumberController1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText: "Account Number",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              child:TextFormField(
                                                onChanged: (String val) {},
                                                controller: branchController1,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  labelText:"Branch",
                                                  isCollapsed: true,
                                                  labelStyle:
                                                  TextStyle(color: PrimaryColor),
                                                  contentPadding: EdgeInsets.only(
                                                    top: 12,
                                                    bottom: 12,
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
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
                  )),
                  Visibility(
                    visible: savebtn,
                    child:
                    Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: 0,
                            spreadRadius: 1,
                            offset: Offset(.0, .0), // shadow direction: bottom right
                          )
                        ],
                      ),
                      child: Container(
                        margin: EdgeInsets.only(
                            left: 0.5, right: 0.5, top: 0.5, bottom: 0.5),
                        child: Container(
                          color: TextColor.withOpacity(0.5),
                          padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.only(top: 0, bottom: 5),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                          color: PrimaryColor.withOpacity(0.5),
                                          width: 3,
                                        ))),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          getTranslated(context, 'Add Bank Account'),
                                          style: TextStyle(
                                              fontSize: 20, color: SecondaryColor),
                                          textAlign: TextAlign.left,
                                        ),
                                        Container(
                                          alignment: Alignment.center,
                                          height: 26,
                                          width: 45,
                                          margin: EdgeInsets.only(top: 2),
                                          child: Visibility(
                                            visible: circularVisibale == false?false:true,
                                            child: SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    PrimaryColor),
                                                strokeWidth: 2,
                                              ),
                                            ),
                                            replacement: TextButton(
                                              
                                              
                                              style: ButtonStyle(
                                                backgroundColor: MaterialStateProperty.all(SecondaryColor),
                                                shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),)
                                              ),
                                          /*    color: SecondaryColor,
                                              shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                              padding: EdgeInsets.all(0),*/
                                              onPressed: () {

                                                setState(() async {


                                                  if(bankhint == ""){

                                                    final snackBar2 = SnackBar(
                                                      backgroundColor: Colors.red[900],
                                                      content: Text("Please Select Bank",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                    );
                                                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                  }else if(ifscCodeController.text == ""){

                                                    final snackBar2 = SnackBar(
                                                      backgroundColor: Colors.red[900],
                                                      content: Text("Please Select IFSC Code",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                    );
                                                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                  }else if(accHoldernameController.text == ""){

                                                    final snackBar2 = SnackBar(
                                                      backgroundColor: Colors.red[900],
                                                      content: Text("Please Select Holder Name",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                    );
                                                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                  }else if(accNumberController.text == ""){

                                                    final snackBar2 = SnackBar(
                                                      backgroundColor: Colors.red[900],
                                                      content: Text("Please Write Acc No.",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                    );
                                                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                  }else if(branchController.text == ""){

                                                    final snackBar2 = SnackBar(
                                                      backgroundColor: Colors.red[900],
                                                      content: Text("Please Select Branch",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
                                                    );
                                                    ScaffoldMessenger.of(context).showSnackBar(snackBar2);

                                                  } else{

                                                    setState(() {
                                                      editVisible = false;
                                                      savebtn = true;
                                                      circularVisibale = true;
                                                    });

                                                    final prefs =
                                                    await SharedPreferences.getInstance();
                                                    var dd = IpHelper().getCurrentLocation();
                                                    var hu = IpHelper().getconnectivity();
                                                    var hdddu = IpHelper().getLocalIpAddress();

                                                    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                                                    AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

                                                    modelname = androidDeviceInfo.model;
                                                    androidid = androidDeviceInfo.androidId;

                                                    lat = prefs.getString(
                                                        'lat2');
                                                    long = prefs.getString(
                                                        'long2');
                                                    city = prefs.getString(
                                                        'city2');
                                                    address = prefs.getString(
                                                        'add2');
                                                    postcode = prefs.getString(
                                                        'post2');
                                                    netname = prefs.getString(
                                                        'conntype');
                                                    ipadd = prefs.getString(
                                                        'ipaddress');

                                                    bankDetailsSubmit( "",accHoldernameController.text,accNumberController.text,
                                                        ifscCodeController.text,bankhint,
                                                        branchController.text,ipadd,deviceToken,lat,long,androidid,city,postcode,netname,address);


                                                  }


                                                });
                                              },
                                              child:Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*Icon(
                                                    Icons.save_rounded,
                                                    size: 14,
                                                    color: TextColor,
                                                  ),*/
                                                  Text(getTranslated(context, 'Save'),style: TextStyle(fontSize: 12,color: TextColor),),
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
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed:banklistdialog,
                                  clipBehavior: Clip.none,
                                  autofocus: false,
                                  style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.only(top: 10,bottom: 10,left: 10,right: 10),
                                      minimumSize: Size(0, 0),
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4)
                                      ),
                                      side: BorderSide(
                                          color: PrimaryColor
                                      ),
                                      shadowColor: Colors.transparent,
                                      primary: Colors.transparent
                                  ),
                                  child: Container(
                                    child: Row(
                                      children: [
                                        Expanded(child: Text(bankhint,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal,fontSize: 18),overflow: TextOverflow.ellipsis,)),
                                        SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                child:TextFormField(
                                                  onChanged: (String val) {},
                                                  controller: ifscCodeController,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black),
                                                  decoration: InputDecoration(
                                                    labelText: "IFSC Code",
                                                    isCollapsed: true,
                                                    labelStyle:
                                                    TextStyle(color: PrimaryColor),
                                                    contentPadding: EdgeInsets.only(
                                                      top: 12,
                                                      bottom: 12,
                                                      left: 10,
                                                      right: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),


                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                child:TextFormField(
                                                  onChanged: (String val) {},
                                                  controller: accHoldernameController,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black),
                                                  decoration: InputDecoration(
                                                    labelText: "Account Holder Name",
                                                    isCollapsed: true,
                                                    labelStyle:
                                                    TextStyle(color: PrimaryColor),
                                                    contentPadding: EdgeInsets.only(
                                                      top: 12,
                                                      bottom: 12,
                                                      left: 10,
                                                      right: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),


                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                child:TextFormField(
                                                  onChanged: (String val) {},
                                                  controller: accNumberController,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black),
                                                  decoration: InputDecoration(
                                                    labelText: "Account Number",
                                                    isCollapsed: true,
                                                    labelStyle:
                                                    TextStyle(color: PrimaryColor),
                                                    contentPadding: EdgeInsets.only(
                                                      top: 12,
                                                      bottom: 12,
                                                      left: 10,
                                                      right: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                child:TextFormField(
                                                  onChanged: (String val) {},
                                                  controller: branchController,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black),
                                                  decoration: InputDecoration(
                                                    labelText:"Branch",
                                                    isCollapsed: true,
                                                    labelStyle:
                                                    TextStyle(color: PrimaryColor),
                                                    contentPadding: EdgeInsets.only(
                                                      top: 12,
                                                      bottom: 12,
                                                      left: 10,
                                                      right: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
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
                  ),

                  SizedBox(
                    height: 10,
                  ),


                ],
              ),
            ),
          ),

        )
    );
  }













}
