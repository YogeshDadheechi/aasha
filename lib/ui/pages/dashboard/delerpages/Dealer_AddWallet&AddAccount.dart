import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart' as http;
import 'package:encrypt/encrypt.dart' as encrypt;
import '../dashboard.dart';

class AddAccountAndWallet extends StatefulWidget {
  @override
  _AddAccountAndWalletState createState() => _AddAccountAndWalletState();
}

class _AddAccountAndWalletState extends State<AddAccountAndWallet> {
  bool editbtn = true;
  bool savebtn = false;
  bool editbtn2 = true;
  bool savebtn2 = false;
  TextEditingController JoindateController = TextEditingController();
  TextEditingController FirmnameController = TextEditingController();
  TextEditingController NameController = TextEditingController();
  TextEditingController DobController = TextEditingController();
  TextEditingController MobileController = TextEditingController();
  TextEditingController EmailController = TextEditingController();
  TextEditingController PositionController = TextEditingController();
  TextEditingController BusinessController = TextEditingController();
  TextEditingController AadhaarController = TextEditingController();
  TextEditingController PenController = TextEditingController();
  TextEditingController GstController = TextEditingController();
  TextEditingController BusinessaddressController = TextEditingController();
  TextEditingController StateController = TextEditingController();
  TextEditingController DisctrictController = TextEditingController();
  TextEditingController CityController = TextEditingController();
  TextEditingController PinController = TextEditingController();


  String userid1 = "";
  String  name1 = "";
  String firmName1 = "";
  String mobile1 = "";
  String pinCode1 = "";
  String email1  = "";
  String address1 = "";
  String district1 = "";
  String districtId1 = "";
  String state1 = "";
  String stateId1 = "";
  String cityName1 = "";
  String aadharNumber1 =  "";
  String panNumber1 = "";
  String gstNumber1 = "";
  String status1 = "";
  String moneyStatus1 = "";
  String accountNumber1 = "";
  String accHolder1 = "";
  String accIfsc1 = "";
  String bankname1 = "";
  String bankAddress1 = "";
  String joinDate1 = "";
  String dobDate1  = "";
  String panPath1 = "";
  String aadharFrontPath1 = "";
  String aadharBackPath1  = "";
  String registerPath1 = "";
  String agreementPath1 = "";
  String selfieShop1 = "";
  String gstCertificatePath1 = "";
  String retailerPhoto1 = "";
  String checkAadharFrontPath1 = "";
  String checkAadharbackpath1 = "";
  String checkPanPath1 = "";
  String checkSelfieShop1 = "" ;
  String checkRegisterPath1 = "";
  String checkServiceAgrementPath1 = "";
  String aadharStatus1 = "";
  String panStatus1 = "";
  String selfieShopStatus1  = "";
  String businessType1 = "";
  String businessTypeCode1 = "";
  String serviceAgreeStatus1 = "";

  String pinNumber1 = "1234";
  String password1  =  "123456";

  String dateNow = "";
  String dobNow = "";
  /*File  _image;
  File _cameraImage;*/

  Future<void> remProfile() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.vastwebindia.com", "/Retailer/api/v1.1/data/Rem_profile");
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
      var result = dataa1["data"];
      var keyy = dataa1["value1"];
      var vii = dataa1["value2"];

      var keee = base64.decode(keyy);
      var viii = base64.decode(vii);

      String keySTR = utf8.decode(keee);
      String ivSTR = utf8.decode(viii);

      final key = encrypt.Key.fromUtf8(keySTR);
      final iv = encrypt.IV.fromUtf8(ivSTR);
      final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'));

      final decrypted1 =
      encrypter.decrypt(encrypt.Encrypted.fromBase64(result), iv: iv);

      var data2 = json.decode(decrypted1);


      userid1 = data2["UserID"];
      name1 = data2["Name"];
      firmName1 = data2["firmName"];
      mobile1 = data2["Mobile"];
      pinCode1 = data2["PIN"];
      email1 = data2["Email"];
      address1 = data2["Address"];
      district1 = data2["District"];
      districtId1 = data2["DistrictID"].toString();
      state1 = data2["State"];
      stateId1 = data2["StateID"].toString();
      cityName1 = data2["Cityname"];
      aadharNumber1 = data2["Aadhar"];
      panNumber1 = data2["PAN"];
      gstNumber1 = data2["GST"];
      status1 = data2["Status"];
      moneyStatus1 = data2["MoneySts"].toString();
      accountNumber1 = data2["Bankaccountno"];
      accHolder1 = data2["accountholder"];
      accIfsc1 = data2["Ifsccode"];
      bankname1 = data2["bankname"];
      bankAddress1 = data2["bankAddress"];
      joinDate1 = data2["JoinDate"];
      dobDate1 = data2["dob"];
      checkRegisterPath1 = data2["chkRegistractioncertificatepath"].toString();
      checkServiceAgrementPath1 = data2["chkserviceagreementpath"].toString();
      checkPanPath1 = data2["chkpanpath"].toString();
      checkAadharFrontPath1 = data2["chkaadharfront"].toString();
      checkAadharbackpath1 = data2["chkaadharback"].toString();
      checkSelfieShop1 = data2["chkShopwithSalfie"].toString();
      aadharStatus1 = data2["aadharsts"];
      panStatus1 = data2["PSAStatus"];
      retailerPhoto1 = data2["Photo"].toString();
      panPath1 = data2["pancardPath"].toString();
      aadharBackPath1 = data2["aadharcardBacksidePath"].toString();
      aadharFrontPath1 = data2["aadharcardPath"].toString();
      selfieShop1 = data2["ShopwithSalfie"].toString();
      selfieShopStatus1 = data2["ShopwithSalfieStatus"];
      serviceAgreeStatus1 = data2["Iserviceagreementtatus"].toString();
      businessType1 = data2["BusinessType"];
      businessTypeCode1 = data2["BusinessTypeCode"];

      DateTime dateJoin = DateTime.parse(joinDate1);
      dateNow = DateFormat.yMd().format(dateJoin);

      /* DateTime dobJoin = DateTime.parse(dobDate1);
      dobNow = DateFormat.yMd().format(dobJoin);*/

      setState(() {

        checkAadharFrontPath1;

        JoindateController.text = joinDate1;
        FirmnameController.text = firmName1;
        NameController.text = name1;
        MobileController.text = mobile1;
        DobController.text = dobDate1;
        EmailController.text = email1;
        PositionController.text = businessType1;
        BusinessController.text = businessTypeCode1;
        AadhaarController.text = aadharNumber1;
        PenController.text = panNumber1;
        GstController.text = gstNumber1;
        BusinessaddressController.text = address1;
        StateController.text = state1;
        DisctrictController.text = district1;
        CityController.text = cityName1;
        PinController.text = pinCode1;




      });


    } else {
      throw Exception('Failed to load themes');
    }


  }

  @override
  List statesList;
  List districtlist;
  String _myState;
  String _mydis;

  Future<void> statelist() async {


    String token = "";

    var url = new Uri.http("api.vastwebindia.com", "/Common/api/data/statelist");
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);

      setState(() {
        statesList = dataa;
      });

    } else {
      throw Exception('Failed');
    }


  }

  Future<void> distrilist(String code) async {


    String token = "";

    var url1 = new Uri.http("api.vastwebindia.com", "/Common/api/data/districtList", {
      "stateid": code,
    });
    final http.Response response = await http.get(
      url1,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response);

    if (response.statusCode == 200) {
      var dataa = json.decode(response.body);

      setState(() {
        districtlist = dataa;
      });

    } else {
      throw Exception('Failed');
    }


  }

  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();

  void statedialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee) {
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10, right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color: PrimaryColor,
                        padding: EdgeInsets.only(
                          top: 8,
                        ),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8, left: 8, right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Select Your State'.toUpperCase(),
                                style: TextStyle(
                                    color: Colors.white, fontSize: 20),
                                textAlign: TextAlign.center,
                              ),
                              CloseButton(color: SecondaryColor,)
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            top: 8, bottom: 8, left: 10, right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {});
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText: "Search",
                            hintText: "Search",
                            labelStyle: TextStyle(color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon: Icon(
                              Icons.search,
                              color: Colors.white,
                            ),
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                            focusedBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                          ),
                          style: TextStyle(color: Colors.white, fontSize: 20),
                          cursorColor: Colors.white,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(
                  // Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: statesList.length,
                          itemBuilder: (context, index) {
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
                                            overlayColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            shadowColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            backgroundColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              state = statesList[index]
                                              ["State Name"];
                                              _myState = statesList[index]["Sate Id"].toString();
                                              distrilist(_myState);
                                              Navigator.of(context).pop();

                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              statesList[index]["State Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else if (statesList[index]["State Name"]
                                .toLowerCase()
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
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              state = statesList[index]
                                              ["State Name"];
                                            });
                                            _myState = statesList[index]["Sate Id"].toString();
                                            distrilist(_myState);

                                            _textController.clear();
                                            Navigator.of(context).pop();
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              statesList[index]["State Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    )),
              ),
            );
          });
        });
  }

  void districtdialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setStatee) {
            return Container(
              color: Colors.black.withOpacity(0.8),
              child: AlertDialog(
                buttonPadding: EdgeInsets.all(0),
                titlePadding: EdgeInsets.all(0),
                contentPadding: EdgeInsets.only(left: 10, right: 10),
                title: Container(
                  child: Column(
                    children: [
                      Container(
                        color: PrimaryColor,
                        padding: EdgeInsets.only(
                          top: 8,
                        ),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8, left: 8, right: 8),
                          color: PrimaryColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Select Your district'.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              CloseButton(color: SecondaryColor,)
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            top: 8, bottom: 8, left: 10, right: 10),
                        color: PrimaryColor.withOpacity(0.9),
                        child: TextField(
                          onChanged: (value) {
                            setStatee(() {});
                          },
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText: "Search",
                            hintText: "Search",
                            labelStyle: TextStyle(color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white),
                            contentPadding: EdgeInsets.only(left: 25),
                            suffixIcon: Icon(
                              Icons.search,
                              color: Colors.white,
                            ),
                            border: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                            enabledBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                            focusedBorder: OutlineInputBorder(
                                gapPadding: 1,
                                borderRadius: BorderRadius.circular(50),
                                borderSide:
                                BorderSide(width: 1, color: Colors.white)),
                          ),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                          cursorColor: Colors.white,
                          cursorHeight: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                content: Container(
                  // Change as per your requirement
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Container(
                        child: ListView.builder(
                          padding: EdgeInsets.all(0),
                          shrinkWrap: true,
                          controller: listSlide,
                          itemCount: districtlist.length,
                          itemBuilder: (context, index) {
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
                                            overlayColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            shadowColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            backgroundColor:
                                            MaterialStateProperty.all(
                                                Colors.transparent),
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              district = districtlist[index]
                                              ["Dist Name"];
                                              _mydis = districtlist[index]
                                              ["Dist Id"].toString();
                                              Navigator.of(context).pop();
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              districtlist[index]["Dist Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else if (districtlist[index]["Dist Name"]
                                .toLowerCase()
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
                                            padding: MaterialStateProperty.all(
                                                EdgeInsets.all(0)),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              district = districtlist[index]
                                              ["Dist Name"];
                                              _mydis = districtlist[index]
                                              ["Dist Id"].toString();
                                              _textController.clear();
                                              Navigator.of(context).pop();
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              districtlist[index]["Dist Name"],
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  color: PrimaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 1,
                                    color: PrimaryColor,
                                    margin: EdgeInsets.only(top: 0, bottom: 0),
                                  )
                                ],
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    )),
              ),
            );
          });
        });
  }

  Future<bool> backbtn(){

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));
  }
  String state = "Select State";
  String district = "Select District";



  @override
  Widget build(BuildContext context) {

    return Material(
        child: SimpleAppBarWidget(
          title:Align(
              alignment:  Alignment(-.3, 0),
              child: Text("Add Account & Add Wallet",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,)),
          body: SingleChildScrollView(
            child: Column(
              children: [


                Visibility(
                  visible: editbtn,
                  child:Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                        color: Colors.white.withOpacity(0.5),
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
                                        "Personal Info & Doc's",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        height: 27,
                                        width: 27,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(50),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = false;
                                              savebtn = true;
                                            });
                                          },
                                          child: Icon(
                                            Icons.edit_outlined,
                                            size: 14,
                                            color: Colors.white,
                                          ),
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
                                        "Name",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.left,
                                      ),
                                      Text(
                                        "Date Of Birth",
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
                                        child:name1 == null ? DoteLoader():  Text(name1,
                                          style: TextStyle(
                                              fontSize: 14,fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.left,
                                          overflow: TextOverflow.clip,
                                        ),
                                      ),
                                      Expanded(
                                        child:dobDate1 == null ? DoteLoader():  Text(dobDate1,style: TextStyle(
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
                                        "Mobile No.",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.left,
                                      ),
                                      Text(
                                        "Email Id",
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
                                        child: mobile1 == null ? DoteLoader(): Text(mobile1,
                                          style: TextStyle(
                                              fontSize: 14,fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.left,
                                          overflow: TextOverflow.clip,
                                        ),
                                      ),
                                      Expanded(
                                        child:email1 == null ? DoteLoader():  Text(email1,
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
                                        "Position",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.left,
                                      ),
                                      Text(
                                        "Business Type",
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
                                        child:businessType1 == null ? DoteLoader():  Text(businessType1,
                                          style: TextStyle(
                                              fontSize: 14,fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.left,
                                          overflow: TextOverflow.clip,
                                        ),
                                      ),
                                      Expanded(
                                        child:businessTypeCode1 == null ? DoteLoader():  Text(businessTypeCode1,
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
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Visibility(
                  visible: savebtn,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                        color: Colors.white.withOpacity(0.5),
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
                                        "Personal Info & Doc's",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = true;
                                              savebtn = false;

                                            });





                                          },
                                          child:Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Name",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),

                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: NameController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),

                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Date Of Birth",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: DobController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Mobile No",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: MobileController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Email Id",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: EmailController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Position",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: PositionController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Business Type",
                                              style: TextStyle(
                                                fontSize: 10,),
                                              textAlign: TextAlign.left,
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: BusinessController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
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
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.check_circle,color: Colors.green,size: 10,),
                                                SizedBox(width: 3,),
                                                Text(
                                                  "Aadhaar Card",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: AadhaarController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child:Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              height: 26,
                                              width: 90,
                                              margin: EdgeInsets.only(top: 2),
                                              alignment: Alignment.centerRight,
                                              child: FlatButton(
                                                color: Colors.white,
                                                shape:RoundedRectangleBorder(side: BorderSide(
                                                    color: SecondaryColor.withOpacity(0.8),
                                                    width: 1,
                                                    style: BorderStyle.solid
                                                ),borderRadius: new BorderRadius.circular(0),),
                                                padding: EdgeInsets.all(0),
                                                onPressed: () {
                                                  setState(() {
                                                  });
                                                },
                                                child:Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.streetview_outlined,color: SecondaryColor,size: 16,),
                                                    SizedBox(width: 3,),
                                                    Text(
                                                      "VIEW",
                                                      style: TextStyle(color: SecondaryColor,fontSize: 16),
                                                    ),

                                                  ],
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
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.cancel,color: Colors.red,size: 10,),
                                                SizedBox(width: 3,),
                                                Text(
                                                  "Pen Card",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: PenController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child:Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              height: 26,
                                              width: 90,
                                              margin: EdgeInsets.only(top: 2),
                                              alignment: Alignment.centerRight,
                                              child: FlatButton(
                                                color: Colors.white,
                                                shape:RoundedRectangleBorder(side: BorderSide(
                                                    color: SecondaryColor.withOpacity(0.8),
                                                    width: 1,
                                                    style: BorderStyle.solid
                                                ),borderRadius: new BorderRadius.circular(0),),
                                                padding: EdgeInsets.all(0),
                                                onPressed: () {
                                                  setState(() {
                                                  });
                                                },
                                                child:Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.upload_file,color: SecondaryColor,size: 16,),
                                                    SizedBox(width: 3,),
                                                    Text(
                                                      "Upload",
                                                      style: TextStyle(color: SecondaryColor,fontSize: 16),
                                                    ),

                                                  ],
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
                              decoration: BoxDecoration(
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.pending,color: Colors.orange,size: 10,),
                                                SizedBox(width: 3,),
                                                Text(
                                                  "GST & Certificate",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              height: 30,
                                              child: TextField(
                                                controller: GstController,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child:Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              height: 26,
                                              width: 90,
                                              margin: EdgeInsets.only(top: 2),
                                              alignment: Alignment.centerRight,
                                              child: FlatButton(
                                                color: Colors.white,
                                                shape:RoundedRectangleBorder(side: BorderSide(
                                                    color: SecondaryColor.withOpacity(0.8),
                                                    width: 1,
                                                    style: BorderStyle.solid
                                                ),borderRadius: new BorderRadius.circular(0),),
                                                padding: EdgeInsets.all(0),
                                                onPressed: () {
                                                  setState(() {
                                                  });
                                                },
                                                child:Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.streetview_outlined,color: SecondaryColor,size: 16,),
                                                    SizedBox(width: 3,),
                                                    Text(
                                                      "VIEW",
                                                      style: TextStyle(color: SecondaryColor,fontSize: 16),
                                                    ),

                                                  ],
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
                              decoration: BoxDecoration(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Selfie With Representative",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Icon(Icons.cancel,color: Colors.red,size: 20,),
                                                  SizedBox(width: 3,),
                                                  Container(
                                                    height: 20,
                                                    width: 45,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {
                                                        });
                                                      },
                                                      child:Text("UPLOAD",style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10,),
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("Work Service Agreement",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Icon(Icons.check_circle,color: Colors.green,size: 20,),
                                                  SizedBox(width: 3,),
                                                  Container(
                                                    height: 20,
                                                    width: 45,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {
                                                        });
                                                      },
                                                      child:Text("View",style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10,),
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          padding: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: PrimaryColor.withOpacity(0.3),
                                            ),),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("View Status My Video KYC",style: TextStyle(fontSize: 8,),textAlign: TextAlign.start,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Icon(Icons.watch_later,color: Colors.yellow[800],size: 20,),
                                                  SizedBox(width: 3,),
                                                  Container(
                                                    height: 20,
                                                    width: 45,
                                                    margin: EdgeInsets.only(top: 2),
                                                    child: FlatButton(
                                                      color: SecondaryColor.withOpacity(0.4),
                                                      shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0),),
                                                      padding: EdgeInsets.all(0),
                                                      onPressed: () {
                                                        setState(() {
                                                        });
                                                      },
                                                      child:Text("View",style: TextStyle(fontSize: 10,),),
                                                    ),
                                                  ),
                                                ],
                                              )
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
                ),

                SizedBox(
                  height: 10,
                ),

                Visibility(
                  visible: editbtn2,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                        color: Colors.white.withOpacity(0.5),
                        padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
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
                                        "Registered Business Address",
                                        style: TextStyle(
                                            fontSize: 18, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        height: 27,
                                        width: 27,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(50),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn2 = false;
                                              savebtn2 = true;
                                            });
                                          },
                                          child: Icon(
                                            Icons.edit_outlined,
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      address1 == null ? DoteLoader(): Text(address1, style: TextStyle(
                                        fontSize: 16,),
                                        textAlign: TextAlign.left,)

                                    ],
                                  )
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
                                        "State",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.left,
                                      ),
                                      Text(
                                        "District",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.right,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      state1 == null ? DoteLoader(): Text(state1, style: TextStyle(
                                          fontSize: 14,fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.right,),
                                      district1 == null ? DoteLoader(): Text(district1, style: TextStyle(
                                          fontSize: 14,fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.right,),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              decoration: BoxDecoration(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "City",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.left,
                                      ),
                                      Text(
                                        "Pin",
                                        style: TextStyle(
                                          fontSize: 10,),
                                        textAlign: TextAlign.right,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      cityName1 == null ? DoteLoader(): Text(cityName1, style: TextStyle(
                                          fontSize: 14,fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.right,),

                                      pinCode1 == null ? DoteLoader(): Text(pinCode1, style: TextStyle(
                                          fontSize: 14,fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.right,),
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

                Visibility(
                  visible: savebtn2,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                        color: Colors.white.withOpacity(0.5),
                        padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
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
                                        "Registered Business Address",
                                        style: TextStyle(
                                            fontSize: 18, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn2 = true;
                                              savebtn2 = false;
                                            });
                                          },
                                          child:Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 160,
                                        child: TextField(
                                          controller: BusinessaddressController,
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black
                                          ),
                                          decoration: InputDecoration(
                                            contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(top: 5, left: 0, right: 0),
                                          child:OutlineButton(
                                            onPressed: statedialog,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            splashColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            clipBehavior: Clip.none,
                                            autofocus: false,
                                            disabledBorderColor: PrimaryColor,
                                            color: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            highlightedBorderColor: PrimaryColor,
                                            focusColor: PrimaryColor,
                                            padding: EdgeInsets.only(
                                                top: 16, bottom: 16, left: 10, right: 10),
                                            borderSide:
                                            BorderSide(width: 1, color: PrimaryColor),
                                            child: Container(
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      state,
                                                      overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      softWrap: true,
                                                      style: TextStyle(
                                                        color: PrimaryColor,
                                                        fontWeight: FontWeight.normal,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 20,
                                                    child:Icon(
                                                      Icons.arrow_drop_down,
                                                      color: PrimaryColor,
                                                    ),

                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(top: 5, left: 0, right: 0),
                                          child: OutlineButton(
                                            onPressed: districtdialog,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            splashColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            clipBehavior: Clip.none,
                                            autofocus: false,
                                            disabledBorderColor: PrimaryColor,
                                            color: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            highlightedBorderColor: PrimaryColor,
                                            focusColor: PrimaryColor,
                                            padding: EdgeInsets.only(
                                                top: 16, bottom: 16, left: 10, right: 10),
                                            borderSide:
                                            BorderSide(width: 1, color: PrimaryColor),
                                            child: Container(
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      district,
                                                      overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      softWrap: true,
                                                      style: TextStyle(
                                                        color: PrimaryColor,
                                                        fontWeight: FontWeight.normal,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 20,
                                                    child:Icon(
                                                      Icons.arrow_drop_down,
                                                      color: PrimaryColor,
                                                    ),

                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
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
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      child: TextFormField(
                                        controller: CityController,
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "City",
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:10),
                                  Expanded(
                                    child: Container(
                                      child: TextFormField(
                                        controller: PinController,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: PrimaryColor,
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Pin Code",
                                          labelStyle: TextStyle(color: PrimaryColor),
                                          contentPadding: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10,),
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
                    ),
                  ),
                ),

              ],
            ),
          ),
        )
    );
  }


}
