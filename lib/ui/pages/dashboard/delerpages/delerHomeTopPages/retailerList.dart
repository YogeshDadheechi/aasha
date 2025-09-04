//@dart=2.9
import 'dart:convert';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/DealerMainPage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/login/DealertoRetailerVideoKyc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:io' as Io;

import '../../../login/videoKyc.dart';

class RetailerList extends StatefulWidget {
  const RetailerList({Key key}) : super(key: key);

  @override
  _RetailerListState createState() => _RetailerListState();
}

ScrollController tabScroll = ScrollController();

class _RetailerListState extends State<RetailerList> {
  List retailerlist = [];

  String firmName = "";
  String Name = "";
  String Mobile = "";
  String Email = "";
  String JoinDate = "";
  String State = "";
  String District = "";
  String Address = "";
  String RemainAmt = "";
  String totalholdamount = "";
  String currentPosamount = "";
  String currentcr = "";
  String Photo = "";
  String Status = "ALL";
  String Retailerid = "";
  String Retailerstatus = "";

  String checkAadharFrontPath1 = "";
  String checkAadharbackpath1 = "";
  String checkPanPath1 = "";
  String checkSelfieShop1 = "" ;
  String checkRegisterPath1 = "";
  String checkServiceAgrementPath1 = "";
  String pan = "";
  String userid1 = "";
  String roll1 = "Retailer";
  String aadharFront = "";
  String aadharBack = "";
  String dialogName = "Upload Aadhar Front Pic";
 /* String checkSelfieShop1 = "";
  String checkSelfieShop1 = "";
  String checkSelfieShop1 = "";*/

  String uploadType = "";
  String viewType = "";


  void uploaddialog() {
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
                        Text(uploadType.toUpperCase() == getTranslated(context, 'upload PanCard Pic') ? getTranslated(context, 'Upload pan Card') :uploadType.toUpperCase(), style: TextStyle(fontSize: 18,color: TextColor,),),
                      ],
                    ),
                    Container(
                      alignment: Alignment.center,
                      height: 25,
                      width: 25,
                      child: FlatButton(
                        color: PrimaryColor.withOpacity(0.8),
                        shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor, width: 1, style: BorderStyle.solid),
                          borderRadius: new BorderRadius.circular(50),),
                        padding: EdgeInsets.all(0),
                        onPressed: () => Navigator.of(context).pop(),
                        child:Icon(Icons.clear,color: TextColor,size: 22,),
                      ),
                    ),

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
                        child: FlatButton(
                          color: TextColor,
                          shape:RoundedRectangleBorder(side: BorderSide(
                              color: SecondaryColor.withOpacity(0.8),
                              width: 2,
                              style: BorderStyle.solid
                          ),borderRadius: new BorderRadius.circular(0),),
                          padding: EdgeInsets.only(left: 5,right: 5,),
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
                              Text(
                                getTranslated(context, 'Upload From Gallery'),
                                style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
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
                        child: FlatButton(
                          color: TextColor,
                          shape:RoundedRectangleBorder(side: BorderSide(
                              color: SecondaryColor.withOpacity(0.8),
                              width: 2,
                              style: BorderStyle.solid
                          ),borderRadius: new BorderRadius.circular(0),),
                          padding: EdgeInsets.only(left: 5,right: 5,),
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
                              Text(
                                getTranslated(context, 'Upload From Camera'),
                                style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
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
          );
        });
  }

  void uploadAadhardialog() {
    showDialog(

        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              insetPadding: EdgeInsets.only(bottom: 0),
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.only(left: 10, right: 10,top: 10),
              contentPadding: EdgeInsets.only(left: 10, right: 10,top: 10,bottom: 15,),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.upload_file,color: SecondaryColor,size: 20,),
                      Text(dialogName.toUpperCase(), style: TextStyle(fontSize: 18),),
                    ],
                  ),
                  Container(
                    alignment: Alignment.center,
                    height: 25,
                    width: 25,
                    child: FlatButton(
                      color: PrimaryColor.withOpacity(0.8),
                      shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor, width: 1, style: BorderStyle.solid),
                        borderRadius: new BorderRadius.circular(50),),
                      padding: EdgeInsets.all(0),
                      onPressed: () => Navigator.of(context).pop(),
                      child:Icon(Icons.clear,color: TextColor,size: 22,),
                    ),
                  ),

                ],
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
                        child: FlatButton(
                          color: TextColor,
                          shape:RoundedRectangleBorder(side: BorderSide(
                              color: SecondaryColor.withOpacity(0.8),
                              width: 1,
                              style: BorderStyle.solid
                          ),borderRadius: new BorderRadius.circular(0),),
                          padding: EdgeInsets.only(left: 5,right: 5,),
                          onPressed: () {
                            setState(() {

                              if(dialogName == "Upload aadhar Back Pic"){

                                _pickImageFromGallery2();
                              }else{

                                _pickImageFromGallery();
                              }

                            });
                          },
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.insert_photo_outlined,color: SecondaryColor,size: 14,),
                              SizedBox(width: 2,),
                              Text(
                                getTranslated(context, 'Upload From Gallery'),
                                style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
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
                        child: FlatButton(
                          color: TextColor,
                          shape:RoundedRectangleBorder(side: BorderSide(
                              color: SecondaryColor.withOpacity(0.8),
                              width: 1,
                              style: BorderStyle.solid
                          ),borderRadius: new BorderRadius.circular(0),),
                          padding: EdgeInsets.only(left: 5,right: 5,),
                          onPressed: () {
                            setState(() {


                              if(dialogName == "Upload aadhar Back Pic"){

                                _pickImageFromCamera2();
                              }else{

                                _pickImageFromCamera();
                              }


                            });
                          },
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt_rounded,color: SecondaryColor,size: 14,),
                              SizedBox(width: 2,),
                              Text(
                                getTranslated(context, 'Upload From Camera'),
                                style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,letterSpacing: -0.5,),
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
          );
        });
  }


  final panGalleryPicker = ImagePicker();
  _pickImageFromGallery3() async {
    PickedFile pickedFile = await panGalleryPicker.getImage(source: ImageSource.gallery, imageQuality: 50,);

    /* File image = File(pickedFile.path);*/

    final bytes2 = Io.File(pickedFile.path).readAsBytesSync();

    pan = base64Encode(bytes2);


    setState(() {

      if(uploadType == "upload PanCard Pic") {

        uploadPan(pan, userid1);
        Navigator.of(context).pop();

      }else if(uploadType == "Selfie Upload") {

        uploadShopSelfie(pan, userid1);
        Navigator.of(context).pop();

      }else {

      }

    });
  }

  final panCamerapicker = ImagePicker();
  _pickImageFromCamera3() async {
    PickedFile pickedFile = await panCamerapicker.getImage(source: ImageSource.camera, imageQuality: 50);

    /*File image = File(pickedFile.path);*/

    final bytes1 = Io.File(pickedFile.path).readAsBytesSync();

    pan = base64Encode(bytes1);

    setState(() {


      if(uploadType == "upload PanCard Pic") {

        uploadPan(pan, userid1,);
        Navigator.of(context).pop();

      }else if(uploadType == "Selfie Upload") {

        uploadShopSelfie(pan, userid1,);
        Navigator.of(context).pop();

      }else {

      }




    });
  }

  final aadharFrontGalleryPicker = ImagePicker();
  _pickImageFromGallery() async {
    PickedFile pickedFile = await aadharFrontGalleryPicker.getImage(source: ImageSource.gallery, imageQuality: 50);

    /* File image = File(pickedFile.path);*/

    final bytes2 = Io.File(pickedFile.path).readAsBytesSync();

    aadharFront = base64Encode(bytes2);


    setState(() {

      Navigator.pop(context);
      dialogName = "Upload aadhar Back Pic";
      uploadAadhardialog();


    });
  }

  final aadharFrontCameraPicker = ImagePicker();
  _pickImageFromCamera() async {
    PickedFile pickedFile = await aadharFrontCameraPicker.getImage(source: ImageSource.camera, imageQuality: 50);

    final bytes1 = Io.File(pickedFile.path).readAsBytesSync();

    aadharFront = base64Encode(bytes1);

    setState(() {

      Navigator.pop(context);
      dialogName = "Upload aadhar Back Pic";
      uploadAadhardialog();

    });
  }

  final aadharBackGalleryPicker = ImagePicker();
  _pickImageFromGallery2() async {
    PickedFile pickedFile = await aadharBackGalleryPicker.getImage(source: ImageSource.gallery);

    /* File image = File(pickedFile.path);*/

    final bytes2 = Io.File(pickedFile.path).readAsBytesSync();

    aadharBack = base64Encode(bytes2);


    setState(() {

      uploadAadhar(aadharFront,aadharBack,userid1);
      Navigator.of(context).pop();
    });
  }

  final aadharBackCameraPicker = ImagePicker();
  _pickImageFromCamera2() async {
    PickedFile pickedFile = await aadharBackCameraPicker.getImage(source: ImageSource.camera, imageQuality: 50);

    /*File image = File(pickedFile.path);*/

    final bytes1 = Io.File(pickedFile.path).readAsBytesSync();

    aadharBack = base64Encode(bytes1);

    setState(() {


      uploadAadhar(aadharFront,aadharBack,userid1);
      Navigator.of(context).pop();


    });
  }

  
  Future<void> uploadAadhar(String front, String back ,String id) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.https("www.ganeshpay.in", "/api/user/UploadRetailerDocumentsByDealer");
    Map map = {
      "AadharcardFront" : front,
      "AadharcardBack" : back,
      "txtretailerid" : id,
    };

    String body = json.encode(map);

    http.Response response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: body).timeout(Duration(seconds: 15), onTimeout: (){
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



      if (dataa == "Image Updated Successfully.") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: dataa,
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
            setState(() {
              retailerList();
            });
          },
        );
      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: dataa,
          title: getTranslated(context, 'Failed'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();

          },
        );

      }
    } else {
      throw Exception('Failed');
    }
  }

  Future<void> uploadPan(String pan1 ,String id,) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.https("www.ganeshpay.in", "/api/user/UploadRetailerDocumentsByDealer");
    Map map = {
      "PancardFront" : pan1,
      "txtretailerid" : id,
    };

    String body = json.encode(map);

    http.Response response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: body).timeout(Duration(seconds: 15), onTimeout: (){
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


      if (dataa == "Image Updated Successfully.") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: dataa,
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
            setState(() {
              retailerList();
            });
          },
        );
      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: dataa,
          title: getTranslated(context, 'Failed'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();

          },
        );

      }
    } else {
      throw Exception('Failed');
    }
  }

  Future<void> uploadShopSelfie(String selfie ,String id) async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.https("www.ganeshpay.in", "/api/user/UploadRetailerDocumentsByDealer");
    Map map = {
      "ShopeWithSelfie" : selfie,
      "txtretailerid" : id,
    };

    String body = json.encode(map);

    http.Response response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: body).timeout(Duration(seconds: 15), onTimeout: (){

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



      if (dataa == "Image Updated Successfully.") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: dataa,
          title: getTranslated(context, 'Success'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
            setState(() {
              retailerList();
            });
          },
        );
      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          text: dataa,
          title: getTranslated(context, 'Failed'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();

          },
        );

      }
    } else {
      throw Exception('Failed');
    }
  }


  Future<void> retailerList() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/retailer_list", {});
    final http.Response response = await http.post(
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
      print(data);

      setState(() {
        retailerlist = data;
      });
    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> retailerActiveDeactive(String userid , String userStatus) async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url =
    new Uri.http("api.ganeshpay.in", "/api/data/SetRetailerStatus", {
      "RetailerID" : userid,
      "Status" : userStatus,
    });
    final http.Response response = await http.post(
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
      var message = data["Message"].toString();
      if(message == "Success"){

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: message,
          title: "Change Status",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pop(context);
            retailerList();
            /*Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => RetailerList()));*/
          },
        );


      }else{

        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          text: message,
          title: "Change Status",
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => DealermaninDashboard()));
          },
        );





      }


    } else {
      throw Exception('Failed to load themes');
    }
  }

  Future<void> _launched;
  bool notLaunchUrl = false;

  Future<void> _openUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      notLaunchUrl = true;
      throw 'Could not launch $url';
    }
  }

  TextEditingController _textController = TextEditingController();
  TextEditingController _textController1 = TextEditingController();

  String retailerName = "";
  bool status = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    retailerList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: TextColor,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 45,
            color: TextColor.withOpacity(0.1),
            padding: EdgeInsets.only(top: 6, left: 10, right: 10),
            child: TextField(
              onChanged: (value) {
                setState(() {});
              },
              controller: _textController,
              decoration: InputDecoration(
                labelText:getTranslated(context, 'Search'),
                hintText:getTranslated(context, 'Search'),
                labelStyle: TextStyle(color: PrimaryColor),
                contentPadding: EdgeInsets.only(left: 25),
                suffixIcon: Icon(
                  Icons.search,
                  color: PrimaryColor,
                ),
                border: OutlineInputBorder(
                    gapPadding: 1,
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(width: 1)),
                enabledBorder: OutlineInputBorder(
                    gapPadding: 1,
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(width: 1)),
                focusedBorder: OutlineInputBorder(
                    gapPadding: 1,
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(width: 1)),
              ),
            ),
          ),
          if (retailerlist.length == 0) Container(height: 50,
              child: DoteLoader()) else SingleChildScrollView(
            child: ListView.builder(
                shrinkWrap: true,
                controller: tabScroll,
                padding: EdgeInsets.zero,
                scrollDirection: Axis.vertical,
                itemCount: retailerlist.length,
                itemBuilder: (BuildContext context, int index) {
                  if (_textController.text.isEmpty) {
                    return ExpansionTile(
                      childrenPadding: EdgeInsets.all(15),
                      textColor: Colors.black,
                      title: Container(
                        decoration: BoxDecoration(
                          boxShadow: [BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: .5,
                            spreadRadius: 1,
                            offset: Offset(.0,.0),)
                          ],
                        ),
                        margin: EdgeInsets.only(left: 8, right: 10, top: 5, bottom: 0),
                        child: Column(
                          children: [
                            Container(
                              height: 40,
                              margin: EdgeInsets.only(bottom: 10,top: 5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(width: 1,
                                      color: retailerlist[index]["Status"] == "Y" ? Colors.green:Colors.red)
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Stack(
                                          fit: StackFit.loose,
                                          alignment: Alignment.center,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.only(left: 5,top: 4, right: 0, bottom: 0),
                                                  child: Container(
                                                    child: Stack(
                                                      alignment: Alignment.center,
                                                      children: [
                                                        Container(
                                                          height: 30,
                                                          width: 30,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                            BorderRadius.circular(50),
                                                            child: Image(
                                                              fit: BoxFit.cover,
                                                              image: retailerlist[index]["Photo"] == "" ? NetworkImage("https://upload.wikimedia.org/wikipedia/commons/e/e0/Userimage.png",scale: 0.5)
                                                                  : NetworkImage("https://www.ganeshpay.in/" + retailerlist[index]["Photo"]),
                                                              width: 20,
                                                            ),
                                                          ),
                                                        ),
                                                        Positioned(
                                                          top: 1,
                                                          right: 0,
                                                          child: GestureDetector(
                                                            onTap: (){
                                                              CoolAlert.show(
                                                                backgroundColor: PrimaryColor.withOpacity(0.7),
                                                                context: context,
                                                                type: CoolAlertType.success,
                                                                text: "Retailer Current Status : " + retailerlist[index]["Status"],
                                                                title: "Change Retailer Status",
                                                                confirmBtnText: 'OK',
                                                                confirmBtnColor: Colors.green,
                                                                onConfirmBtnTap: (){
                                                                  Navigator.pushReplacement(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                          builder: (context) => Dashboard()));
                                                                },
                                                              );
                                                            },
                                                            child: Container(
                                                                decoration:BoxDecoration(
                                                                  borderRadius: BorderRadius.all(Radius.circular(100),),
                                                                  color: TextColor,
                                                                ),
                                                                child: retailerlist[index]["Status"] == "Y" ? Icon(
                                                                  Icons.check_circle,
                                                                  color: Colors.green,
                                                                  size: 10,
                                                                )
                                                                    : Icon(Icons.cancel, color: Colors.red, size: 10,)
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    retailerlist[index]["Status"] == "Y" ?
                                                    Container(
                                                      padding: EdgeInsets.only(top: 5),
                                                      width: 250,
                                                      alignment: Alignment.center,
                                                      child: Text(retailerlist[index]["firmName"].toString(),
                                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                    )
                                                        : Container(
                                                      width: 250,
                                                      alignment: Alignment.center,
                                                      child: Text(retailerlist[index]["firmName"].toString(),
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            retailerlist[index]["Status"] == "Y" ?
                                            Container(
                                              transform: Matrix4.translationValues(0.0, -18, 0.0),
                                              alignment: Alignment.center,
                                              width: 80,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(50),
                                                  border: Border.all(width: 1, color: TextColor),
                                                  color: Colors.green),
                                              child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                              ),
                                            ) : Container(
                                              transform: Matrix4.translationValues(0.0, -18, 0.0),
                                              alignment: Alignment.center,
                                              width: 80,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(50),
                                                  border: Border.all(width: 1, color: TextColor),
                                                  color: Colors.red),
                                              child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                              ),
                                            ),
                                          ],
                                        ),),
                                    ],
                                  )

                                ],
                              ),
                            ),
                            Container(
                              transform: Matrix4.translationValues(
                                  0.0, -2.0, 0.0),
                              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color:
                                    PrimaryColor.withOpacity(0.06),
                                  )),
                              child: Padding(
                                padding:
                                const EdgeInsets.only(top: 0.0),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Main Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              "\u{20B9} " +
                                                  retailerlist[
                                                  index]
                                                  [
                                                  "RemainAmt"]
                                                      .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Pos Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "currentPosamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Hold Amount'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "totalholdamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.right,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Outstanding'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index]
                                              ["currentcr"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 4.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Retailer Name'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Name"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              height: 1,
                              color: PrimaryColor.withOpacity(0.1),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 5.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Registered Mobile'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Mobile"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              height: 1,
                              color: PrimaryColor.withOpacity(0.1),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: Text("Retailer Status"),
                                ),
                                Container(
                                  height: 25,
                                  child:  CupertinoSwitch(
                                    activeColor: Colors.green,
                                    value: retailerlist[index]["Status"] == "Y" ? true : false,
                                    onChanged: (value) {
                                      print("VALUE : $value");
                                      setState(() {

                                        Retailerstatus = retailerlist[index]["Status"];
                                        Retailerid = retailerlist[index]["UserID"].toString();
                                        retailerActiveDeactive(Retailerid, Retailerstatus);
                                       /* CoolAlert.show(
                                          backgroundColor: PrimaryColor.withOpacity(0.7),
                                          context: context,
                                          type: CoolAlertType.success,
                                          text: "Retailer Current Status : " + retailerlist[index]["Status"],
                                          title: "Change Retailer Status",
                                          confirmBtnText: 'OK',
                                          confirmBtnColor: Colors.green,
                                          onConfirmBtnTap: (){
                                            Retailerstatus = retailerlist[index]["Status"];
                                            Retailerid = retailerlist[index]["UserID"].toString();
                                            retailerActiveDeactive(Retailerid, Retailerstatus);
                                            Navigator.of(context).pop();
                                          },
                                        );*/
                                      });
                                    },
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      children: [
                        Container(
                          transform: Matrix4.translationValues(0.0, -10, 0.0),
                          margin: EdgeInsets.only(left: 7,right: 7),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(
                              color: PrimaryColor.withOpacity(0.08),
                              blurRadius: .5,
                              spreadRadius: 1,
                              offset: Offset(.0,.0),)
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Email'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["Email"]
                                            .toString()
                                            .toLowerCase(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Join Date'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["JoinDate"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'State'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["State"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'District'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["District"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Full Address'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Container(
                                      width: 225,
                                      child:Text(
                                        retailerlist[index]["Address"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 24,
                                transform: Matrix4.translationValues(0.0, -0, 0.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        transform: Matrix4.translationValues(
                                            0.0, -4.0, 0.0),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_comment,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String sms = retailerlist[index]
                                                  ["Mobile"];

                                                  _launched =
                                                      _openUrl('sms:$sms}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_call,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String call =
                                                  retailerlist[index]
                                                  ["Mobile"];
                                                  _launched =
                                                      _openUrl('tel:$call}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.maps_ugc,
                                                  color: PrimaryColor,
                                                ),
                                                iconSize: 24,
                                                splashColor: Colors.green,
                                                onPressed: () {
                                                  String address =
                                                  retailerlist[index]
                                                  ["Address"];

                                                  setState(() {
                                                    _launched = _openUrl(
                                                        'google.navigation:q=$address&mode=d');
                                                  });
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                  icon: Icon(
                                                    Icons.attach_email,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: () {
                                                    String email =
                                                    retailerlist[index]
                                                    ["Email"];

                                                    setState(() {
                                                      _launched = _openUrl(
                                                          'mailto:$email}');
                                                    });
                                                  }),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Visibility(
                                      visible: retailerlist[index]["aadharcardPath"].toString()  == "null" && retailerlist[index]["aadharcardBacksidePath"].toString()  == "null" ?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Aadhar",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                               /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          checkAadharFrontPath1 = retailerlist[index]["aadharcardPath"].toString();
                                                          checkAadharbackpath1 =  retailerlist[index]["aadharcardBacksidePath"].toString();

                                                        });

                                                       if(checkAadharFrontPath1 == "null" && checkAadharbackpath1 == "null"){

                                                         uploadAadhardialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["pancardPath"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("PanCard",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  SizedBox(width: 3,
                                                    height: 5,),
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'upload PanCard Pic');
                                                          checkPanPath1 = retailerlist[index]["pancardPath"].toString();

                                                        });

                                                        if(checkPanPath1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["ShopwithSalfie"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Selfie",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'Selfie Upload');
                                                          checkSelfieShop1 = retailerlist[index]["ShopwithSalfie"].toString();

                                                        });

                                                         if(checkSelfieShop1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),

                                    Visibility(
                                      visible: retailerlist[index]["aadharsts"].toString() == "Y" && retailerlist[index]["PSAStatus"].toString() == "Y" && retailerlist[index]["ShopwithSalfieStatus"].toString() == "Y" && retailerlist[index]["videokycstatus"].toString() == "N" &&  retailerlist[index]["videokycpath"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Video Kyc",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [

                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {


                                                        userid1 = retailerlist[index]["UserID"].toString();

                                                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DealerToRetailerVideoKyc(userID: userid1,)));

                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),

                                  ],
                                ),
                              )

                            ],
                          ),
                        )
                      ],
                    );
                  }else if (retailerlist[index]["Name"]
                      .toLowerCase()
                      .contains(_textController.text) || retailerlist[index]["Name"]
                      .toUpperCase()
                      .contains(_textController.text)) {
                    return ExpansionTile(
                      childrenPadding: EdgeInsets.all(10),
                      textColor: Colors.black,
                      title: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          boxShadow: [BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: .5,
                            spreadRadius: 1,
                            offset: Offset(.0,.0),)
                          ],
                        ),
                        margin: EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 0),
                        child: Column(
                          children: [
                            Container(
                              height: 40,
                              margin: EdgeInsets.only(bottom: 10,top: 5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(width: 1,
                                      color: retailerlist[index]["Status"] == "Y" ? Colors.green:Colors.red)
                              ),
                              child: Column(
                                children: [
                                  Stack(
                                    fit: StackFit.loose,
                                    alignment: Alignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(left: 5,top: 4, right: 0, bottom: 0),
                                            child: Container(
                                              child: Stack(
                                                fit: StackFit.loose,
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    height: 30,
                                                    width: 30,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                      BorderRadius.circular(50),
                                                      child: Image(
                                                        fit: BoxFit.cover,
                                                        image: retailerlist[index]["Photo"] == "" ? NetworkImage("https://upload.wikimedia.org/wikipedia/commons/e/e0/Userimage.png",scale: 0.5)
                                                            : NetworkImage("https://www.ganeshpay.in/" + retailerlist[index]["Photo"]),
                                                        width: 20,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 1,
                                                    right: 0,
                                                    child: Container(
                                                        decoration:BoxDecoration(
                                                          borderRadius: BorderRadius.all(Radius.circular(100),),
                                                          color: TextColor,
                                                        ),
                                                        child: retailerlist[index]["Status"] == "Y" ? Icon(
                                                          Icons.check_circle,
                                                          color: Colors.green,
                                                          size: 10,
                                                        )
                                                            : Icon(Icons.cancel, color: Colors.red, size: 10,)
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              retailerlist[index]["Status"] == "Y" ?
                                              Container(
                                                padding: EdgeInsets.only(top: 5),
                                                width: 200,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                                  : Container(
                                                width: 290,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      retailerlist[index]["Status"] == "Y" ?
                                      Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.green),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      )
                                          : Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.red),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              transform: Matrix4.translationValues(
                                  0.0, -2.0, 0.0),
                              padding:
                              EdgeInsets.fromLTRB(0, 0, 0, 0),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color:
                                    PrimaryColor.withOpacity(0.06),
                                  )),
                              child: Padding(
                                padding:
                                const EdgeInsets.only(top: 0.0),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Main Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              "\u{20B9} " +
                                                  retailerlist[
                                                  index]
                                                  [
                                                  "RemainAmt"]
                                                      .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Pos Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "currentPosamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Hold Amount'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "totalholdamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.right,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Outstanding'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index]
                                              ["currentcr"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 4.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Retailer Name'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Name"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              height: 1,
                              color: PrimaryColor.withOpacity(0.1),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 5.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Registered Mobile'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Mobile"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      children: [
                        Container(
                          transform: Matrix4.translationValues(0.0, -10, 0.0),
                          margin: EdgeInsets.only(left: 7,right: 7),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(
                              color: PrimaryColor.withOpacity(0.08),
                              blurRadius: .5,
                              spreadRadius: 1,
                              offset: Offset(.0,.0),)
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Email'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["Email"]
                                            .toString()
                                            .toLowerCase(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Join Date'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["JoinDate"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'State'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["State"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'District'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["District"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Full Address'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Container(
                                      width: 225,
                                      child:Text(
                                        retailerlist[index]["Address"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 24,
                                transform: Matrix4.translationValues(0.0, -0, 0.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        transform: Matrix4.translationValues(
                                            0.0, -4.0, 0.0),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_comment,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String sms = retailerlist[index]
                                                  ["Mobile"];

                                                  _launched =
                                                      _openUrl('sms:$sms}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_call,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String call =
                                                  retailerlist[index]
                                                  ["Mobile"];
                                                  _launched =
                                                      _openUrl('tel:$call}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.maps_ugc,
                                                  color: PrimaryColor,
                                                ),
                                                iconSize: 24,
                                                splashColor: Colors.green,
                                                onPressed: () {
                                                  String address =
                                                  retailerlist[index]
                                                  ["Address"];

                                                  setState(() {
                                                    _launched = _openUrl(
                                                        'google.navigation:q=$address&mode=d');
                                                  });
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                  icon: Icon(
                                                    Icons.attach_email,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: () {
                                                    String email =
                                                    retailerlist[index]
                                                    ["Email"];

                                                    setState(() {
                                                      _launched = _openUrl(
                                                          'mailto:$email}');
                                                    });
                                                  }),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Visibility(
                                      visible: retailerlist[index]["aadharcardPath"].toString()  == "null" && retailerlist[index]["aadharcardBacksidePath"].toString()  == "null" ?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Aadhar",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          checkAadharFrontPath1 = retailerlist[index]["aadharcardPath"].toString();
                                                          checkAadharbackpath1 =  retailerlist[index]["aadharcardBacksidePath"].toString();

                                                        });

                                                        if(checkAadharFrontPath1 == "null" && checkAadharbackpath1 == "null"){

                                                          uploadAadhardialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["pancardPath"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("PanCard",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  SizedBox(width: 3,
                                                    height: 5,),
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'upload PanCard Pic');
                                                          checkPanPath1 = retailerlist[index]["pancardPath"].toString();

                                                        });

                                                        if(checkPanPath1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["ShopwithSalfie"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Selfie",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'Selfie Upload');
                                                          checkSelfieShop1 = retailerlist[index]["ShopwithSalfie"].toString();

                                                        });

                                                        if(checkSelfieShop1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    );
                  }else if (retailerlist[index]["firmName"]
                      .toLowerCase()
                      .contains(_textController.text) || retailerlist[index]["firmName"]
                      .toUpperCase()
                      .contains(_textController.text)) {
                    return ExpansionTile(
                      childrenPadding: EdgeInsets.all(10),
                      textColor: Colors.black,
                      title: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          boxShadow: [BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: .5,
                            spreadRadius: 1,
                            offset: Offset(.0,.0),)
                          ],
                        ),
                        margin: EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 0),
                        child: Column(
                          children: [
                            Container(
                              height: 40,
                              margin: EdgeInsets.only(bottom: 10,top: 5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(width: 1,
                                      color: retailerlist[index]["Status"] == "Y" ? Colors.green:Colors.red)
                              ),
                              child: Column(
                                children: [
                                  Stack(
                                    fit: StackFit.loose,
                                    alignment: Alignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(left: 5,top: 4, right: 0, bottom: 0),
                                            child: Container(
                                              child: Stack(
                                                fit: StackFit.loose,
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    height: 30,
                                                    width: 30,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                      BorderRadius.circular(50),
                                                      child: Image(
                                                        fit: BoxFit.cover,
                                                        image: retailerlist[index]["Photo"] == "" ? NetworkImage("https://upload.wikimedia.org/wikipedia/commons/e/e0/Userimage.png",scale: 0.5)
                                                            : NetworkImage("https://www.ganeshpay.in/" + retailerlist[index]["Photo"]),
                                                        width: 20,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 1,
                                                    right: 0,
                                                    child: Container(
                                                        decoration:BoxDecoration(
                                                          borderRadius: BorderRadius.all(Radius.circular(100),),
                                                          color: TextColor,
                                                        ),
                                                        child: retailerlist[index]["Status"] == "Y" ? Icon(
                                                          Icons.check_circle,
                                                          color: Colors.green,
                                                          size: 10,
                                                        )
                                                            : Icon(Icons.cancel, color: Colors.red, size: 10,)
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              retailerlist[index]["Status"] == "Y" ?
                                              Container(
                                                padding: EdgeInsets.only(top: 5),
                                                width: 200,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                                  : Container(
                                                width: 290,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      retailerlist[index]["Status"] == "Y" ?
                                      Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.green),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      )
                                          : Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.red),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              transform: Matrix4.translationValues(
                                  0.0, -2.0, 0.0),
                              padding:
                              EdgeInsets.fromLTRB(0, 0, 0, 0),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color:
                                    PrimaryColor.withOpacity(0.06),
                                  )),
                              child: Padding(
                                padding:
                                const EdgeInsets.only(top: 0.0),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Main Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              "\u{20B9} " +
                                                  retailerlist[
                                                  index]
                                                  [
                                                  "RemainAmt"]
                                                      .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Pos Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "currentPosamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Hold Amount'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "totalholdamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.right,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Outstanding'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index]
                                              ["currentcr"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 4.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Retailer Name'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Name"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              height: 1,
                              color: PrimaryColor.withOpacity(0.1),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 5.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Registered Mobile'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Mobile"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      children: [
                        Container(
                          transform: Matrix4.translationValues(0.0, -10, 0.0),
                          margin: EdgeInsets.only(left: 7,right: 7),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(
                              color: PrimaryColor.withOpacity(0.08),
                              blurRadius: .5,
                              spreadRadius: 1,
                              offset: Offset(.0,.0),)
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Email'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["Email"]
                                            .toString()
                                            .toLowerCase(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Join Date'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["JoinDate"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'State'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["State"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'District'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["District"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Full Address'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Container(
                                      width: 225,
                                      child:Text(
                                        retailerlist[index]["Address"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 24,
                                transform: Matrix4.translationValues(0.0, -0, 0.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        transform: Matrix4.translationValues(
                                            0.0, -4.0, 0.0),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_comment,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String sms = retailerlist[index]
                                                  ["Mobile"];

                                                  _launched =
                                                      _openUrl('sms:$sms}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_call,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String call =
                                                  retailerlist[index]
                                                  ["Mobile"];
                                                  _launched =
                                                      _openUrl('tel:$call}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.maps_ugc,
                                                  color: PrimaryColor,
                                                ),
                                                iconSize: 24,
                                                splashColor: Colors.green,
                                                onPressed: () {
                                                  String address =
                                                  retailerlist[index]
                                                  ["Address"];

                                                  setState(() {
                                                    _launched = _openUrl(
                                                        'google.navigation:q=$address&mode=d');
                                                  });
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                  icon: Icon(
                                                    Icons.attach_email,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: () {
                                                    String email =
                                                    retailerlist[index]
                                                    ["Email"];

                                                    setState(() {
                                                      _launched = _openUrl(
                                                          'mailto:$email}');
                                                    });
                                                  }),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Visibility(
                                      visible: retailerlist[index]["aadharcardPath"].toString()  == "null" && retailerlist[index]["aadharcardBacksidePath"].toString()  == "null" ?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Aadhar",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          checkAadharFrontPath1 = retailerlist[index]["aadharcardPath"].toString();
                                                          checkAadharbackpath1 =  retailerlist[index]["aadharcardBacksidePath"].toString();

                                                        });

                                                        if(checkAadharFrontPath1 == "null" && checkAadharbackpath1 == "null"){

                                                          uploadAadhardialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["pancardPath"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("PanCard",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  SizedBox(width: 3,
                                                    height: 5,),
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'upload PanCard Pic');
                                                          checkPanPath1 = retailerlist[index]["pancardPath"].toString();

                                                        });

                                                        if(checkPanPath1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["ShopwithSalfie"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Selfie",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'Selfie Upload');
                                                          checkSelfieShop1 = retailerlist[index]["ShopwithSalfie"].toString();

                                                        });

                                                        if(checkSelfieShop1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    );
                  }
                  else if (retailerlist[index]["Mobile"]
                      .toLowerCase()
                      .contains(_textController.text) || retailerlist[index]["Mobile"]
                      .toUpperCase()
                      .contains(_textController.text)) {
                    return ExpansionTile(
                      childrenPadding: EdgeInsets.all(10),
                      textColor: Colors.black,
                      title: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          boxShadow: [BoxShadow(
                            color: PrimaryColor.withOpacity(0.08),
                            blurRadius: .5,
                            spreadRadius: 1,
                            offset: Offset(.0,.0),)
                          ],
                        ),
                        margin: EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 0),
                        child: Column(
                          children: [
                            Container(
                              height: 40,
                              margin: EdgeInsets.only(bottom: 10,top: 5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(width: 1,
                                      color: retailerlist[index]["Status"] == "Y" ? Colors.green:Colors.red)
                              ),
                              child: Column(
                                children: [
                                  Stack(
                                    fit: StackFit.loose,
                                    alignment: Alignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(left: 5,top: 4, right: 0, bottom: 0),
                                            child: Container(
                                              child: Stack(
                                                fit: StackFit.loose,
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    height: 30,
                                                    width: 30,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                      BorderRadius.circular(50),
                                                      child: Image(
                                                        fit: BoxFit.cover,
                                                        image: retailerlist[index]["Photo"] == "" ? NetworkImage("https://upload.wikimedia.org/wikipedia/commons/e/e0/Userimage.png",scale: 0.5)
                                                            : NetworkImage("https://www.ganeshpay.in/" + retailerlist[index]["Photo"]),
                                                        width: 20,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 1,
                                                    right: 0,
                                                    child: Container(
                                                        decoration:BoxDecoration(
                                                          borderRadius: BorderRadius.all(Radius.circular(100),),
                                                          color: TextColor,
                                                        ),
                                                        child: retailerlist[index]["Status"] == "Y" ? Icon(
                                                          Icons.check_circle,
                                                          color: Colors.green,
                                                          size: 10,
                                                        )
                                                            : Icon(Icons.cancel, color: Colors.red, size: 10,)
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              retailerlist[index]["Status"] == "Y" ?
                                              Container(
                                                padding: EdgeInsets.only(top: 5),
                                                width: 200,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                                  : Container(
                                                width: 290,
                                                alignment: Alignment.center,
                                                child: Text(retailerlist[index]["firmName"].toString(),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      retailerlist[index]["Status"] == "Y" ?
                                      Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.green),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      )
                                          : Container(
                                        transform: Matrix4.translationValues(0.0, -18, 0.0),
                                        alignment: Alignment.center,
                                        width: 80,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            border: Border.all(width: 1, color: TextColor),
                                            color: Colors.red),
                                        child: Text(getTranslated(context, 'Firm Name'), style: TextStyle(fontSize: 8, color: TextColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              transform: Matrix4.translationValues(
                                  0.0, -2.0, 0.0),
                              padding:
                              EdgeInsets.fromLTRB(0, 0, 0, 0),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color:
                                    PrimaryColor.withOpacity(0.06),
                                  )),
                              child: Padding(
                                padding:
                                const EdgeInsets.only(top: 0.0),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Main Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              "\u{20B9} " +
                                                  retailerlist[
                                                  index]
                                                  [
                                                  "RemainAmt"]
                                                      .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Pos Wallet'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "currentPosamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Hold Amount'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index][
                                              "totalholdamount"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                              textAlign:
                                              TextAlign.right,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: 2,
                                            bottom: 0),
                                        decoration: BoxDecoration(
                                          color: PrimaryColor
                                              .withOpacity(0.06),
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              getTranslated(context, 'Outstanding'),
                                              style: TextStyle(
                                                  fontSize: 8),
                                            ),
                                            Text(
                                              retailerlist[index]
                                              ["currentcr"]
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 4.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Retailer Name'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Name"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              height: 1,
                              color: PrimaryColor.withOpacity(0.1),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 5.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getTranslated(context, 'Registered Mobile'),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    retailerlist[index]["Mobile"]
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      children: [
                        Container(
                          transform: Matrix4.translationValues(0.0, -10, 0.0),
                          margin: EdgeInsets.only(left: 7,right: 7),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(
                              color: PrimaryColor.withOpacity(0.08),
                              blurRadius: .5,
                              spreadRadius: 1,
                              offset: Offset(.0,.0),)
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Email'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["Email"]
                                            .toString()
                                            .toLowerCase(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Join Date'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["JoinDate"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'State'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["State"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'District'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Expanded(
                                      child: Text(
                                        retailerlist[index]["District"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                                padding: const EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getTranslated(context, 'Full Address'),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    Container(
                                      width: 225,
                                      child:Text(
                                        retailerlist[index]["Address"]
                                            .toString(),
                                        style: TextStyle(fontSize: 14),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 24,
                                transform: Matrix4.translationValues(0.0, -0, 0.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        transform: Matrix4.translationValues(
                                            0.0, -4.0, 0.0),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_comment,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String sms = retailerlist[index]
                                                  ["Mobile"];

                                                  _launched =
                                                      _openUrl('sms:$sms}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.add_call,
                                                ),
                                                iconSize: 24,
                                                color: PrimaryColor,
                                                splashColor: Colors.purple,
                                                onPressed: () {
                                                  String call =
                                                  retailerlist[index]
                                                  ["Mobile"];
                                                  _launched =
                                                      _openUrl('tel:$call}');
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.maps_ugc,
                                                  color: PrimaryColor,
                                                ),
                                                iconSize: 24,
                                                splashColor: Colors.green,
                                                onPressed: () {
                                                  String address =
                                                  retailerlist[index]
                                                  ["Address"];

                                                  setState(() {
                                                    _launched = _openUrl(
                                                        'google.navigation:q=$address&mode=d');
                                                  });
                                                },
                                              ),
                                            ),
                                            Expanded(
                                              child: IconButton(
                                                  icon: Icon(
                                                    Icons.attach_email,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: () {
                                                    String email =
                                                    retailerlist[index]
                                                    ["Email"];

                                                    setState(() {
                                                      _launched = _openUrl(
                                                          'mailto:$email}');
                                                    });
                                                  }),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1),)),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Visibility(
                                      visible: retailerlist[index]["aadharcardPath"].toString()  == "null" && retailerlist[index]["aadharcardBacksidePath"].toString()  == "null" ?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Aadhar",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          checkAadharFrontPath1 = retailerlist[index]["aadharcardPath"].toString();
                                                          checkAadharbackpath1 =  retailerlist[index]["aadharcardBacksidePath"].toString();

                                                        });

                                                        if(checkAadharFrontPath1 == "null" && checkAadharbackpath1 == "null"){

                                                          uploadAadhardialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["pancardPath"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("PanCard",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  SizedBox(width: 3,
                                                    height: 5,),
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'upload PanCard Pic');
                                                          checkPanPath1 = retailerlist[index]["pancardPath"].toString();

                                                        });

                                                        if(checkPanPath1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Visibility(
                                      visible: retailerlist[index]["ShopwithSalfie"].toString() == "null"?true:false,
                                      child: Expanded(
                                        child: Container(
                                          width: 55,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: TextColor,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Selfie",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  /*   selfieShopStatus1 == "Y" ? Icon(Icons.check_circle,color: Colors.green,size: 20,) :
                                                  selfieShopStatus1 == "N"  && checkSelfieShop1 == "null" ? Icon(Icons.cancel,color: Colors.red,size: 20,)
                                                      : Icon(Icons.watch_later,color: Colors.yellow,size: 20,),*/
                                                  Container(
                                                    height: 20,
                                                    width: 35,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {

                                                          userid1 = retailerlist[index]["UserID"].toString();
                                                          uploadType = getTranslated(context, 'Selfie Upload');
                                                          checkSelfieShop1 = retailerlist[index]["ShopwithSalfie"].toString();

                                                        });

                                                        if(checkSelfieShop1 == "null"){

                                                          uploaddialog();
                                                        }else{

                                                        }
                                                      },
                                                      child:Text(getTranslated(context, 'Upload'),style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    );
                  }
                  else {
                    return Container(
                    );
                  }
                }
            ),
          ),

        ],
      ),
    );
  }
}
