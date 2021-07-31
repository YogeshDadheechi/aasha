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
  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();



  @override
  Widget build(BuildContext context) {

    return Material(
        child: SimpleAppBarWidget(
          title:Align(
              alignment:  Alignment(-.3, 0),
              child: Text("Add  Account & Add Wallet",style: TextStyle(color: Colors.white),textAlign: TextAlign.center,)),
          body: SingleChildScrollView(
            child: Column(
              children: [

                Visibility(
                  visible: editbtn,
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
                        color: Colors.white.withOpacity(0.5),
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
                                        "Bank Account Information",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn = false;
                                              savebtn = true;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_outlined,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              Text("Add",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              itemCount: 2,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                  padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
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
                                                  "Bank Name",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "IFSC Code",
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
                                                  "Account Holder Name",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Account No",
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
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Branch",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Account Type",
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
                                        "Add Bank Account",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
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
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              /*Icon(
                                                Icons.save_rounded,
                                                size: 14,
                                                color: Colors.white,
                                              ),*/
                                              Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Bank Name",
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
                                              "IFSC Code",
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
                                              "Account Holder Name",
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
                                              "Account No",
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
                                              "Branch",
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
                                              "Account Type",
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
                  child:Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 0),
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
                                        "Wallet Information",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),

                                      Container(
                                        alignment: Alignment.center,
                                        height: 26,
                                        width: 45,
                                        margin: EdgeInsets.only(top: 2),
                                        child: FlatButton(
                                          color: SecondaryColor,
                                          shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                          padding: EdgeInsets.all(0),
                                          onPressed: () {
                                            setState(() {
                                              editbtn2 = false;
                                              savebtn2 = true;

                                            });
                                          },
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_outlined,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              Text("Add",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              itemCount: 2,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                                  padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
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
                                                  "Company Name: ",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Expanded(
                                                  child:name1 == null ? DoteLoader():  Container(
                                                    alignment: Alignment.centerRight,
                                                    child: Text(name1,
                                                      style: TextStyle(
                                                          fontSize: 14,fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.left,
                                                      overflow: TextOverflow.clip,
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
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Wallet No.",
                                                  style: TextStyle(
                                                    fontSize: 10,),
                                                  textAlign: TextAlign.left,
                                                ),
                                                Text(
                                                  "Wallet Holder",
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
                                    ],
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

                Visibility(
                  visible: savebtn2,
                  child:
                  Container(
                    margin: EdgeInsets.only(left: 10, right: 10, bottom: 10,top: 0),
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
                                        "Add Wallet",
                                        style: TextStyle(
                                            fontSize: 20, color: SecondaryColor),
                                        textAlign: TextAlign.left,
                                      ),
                                      Container(
                                        alignment: Alignment.center,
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
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              /*Icon(
                                                Icons.save_rounded,
                                                size: 14,
                                                color: Colors.white,
                                              ),*/
                                              Text("Save",style: TextStyle(fontSize: 12,color: Colors.white),),
                                            ],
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Company Name",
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
                                            Text(
                                              "Wallet No",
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
                                              "Wallet Holder",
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
