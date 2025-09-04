//@dart =2.9
import 'dart:convert';
import 'dart:io' as Io;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/qr.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:upi_payment_qrcode_generator/upi_payment_qrcode_generator.dart';

class qrtest extends StatefulWidget {

  const qrtest({Key key}) : super(key: key);

  @override
  State<qrtest> createState() => _qrtestState();
}

class _qrtestState extends State<qrtest> {
  int amnt = 500;
  final upiDetails = UPIDetails(
      upiID: "8989162188@paytm",
      payeeName: "Payee Name Here",
      amount: 10.0,
      transactionID: "11111",
      transactionNote: "Hello World");
  final upiDetailsWithoutAmount = UPIDetails(
      upiID: "8989162188@paytm",
      payeeName: "Payee name here",
      transactionID: "000000",
      transactionNote: "Hello World");

  @override
  Widget build(BuildContext context) {
    return Material(
      child: AppBarWidget(
        title: CenterAppbarTitle(
          svgImage: 'assets/pngImages/BBPS.png',
          topText: getTranslated(context, 'Selected Info'),
          selectedItemName: getTranslated(context, 'UPI'),
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: (){uploaddialog();}, icon: Icon(Icons.upload)),
              Text(
                "Scan QR to Pay",
                style: TextStyle(
                    color: Colors.grey[600], letterSpacing: 1.2, fontSize: 23),
              ),
              SizedBox(height: 30,),
              Container(
                child: UPIPaymentQRCode(
                  upiDetails: upiDetails,
                  size: 250,
                  //embeddedImagePath: 'assets/images/logo.png',
                  //embeddedImageSize: const Size(60, 60),
                ),
              ),


              MainButton(
                style: TextStyle(color: PrimaryColor),
                btnText: "Check Status",
                color: SecondaryColor,
              ),
              MainButton(
                onPressed: (){
                  _pickImageFromCamera3();
                },
                style: TextStyle(color: PrimaryColor),
                btnText: "Request",
                color: SecondaryColor,
              ),
              Row(
                children: [
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void uploaddialog() {
    showDialog(

        context: context,
        builder: (BuildContext context) {
          var uploadType;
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
                      //  Text(uploadType.toUpperCase() == getTranslated(context, 'upload PanCard Pic') ? getTranslated(context, 'Upload pan Card') :uploadType.toUpperCase(), style: TextStyle(fontSize: 18,color: TextColor,),),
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

                              //_pickImageFromCamera3();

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
  final qrcode = ImagePicker();
  _pickImageFromCamera3() async {
    PickedFile pickedFile = await qrcode.getImage(source: ImageSource.camera, imageQuality: 50);

    //File image = File(pickedFile.path).;

    final bytes1 = Io.File(pickedFile.path).readAsBytesSync();

   var  qr = base64Encode(bytes1);
   print(qr);

  }
}

