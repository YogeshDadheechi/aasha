
//@dart =2.9
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';
import 'package:cool_alert/cool_alert.dart';
import 'package:custom_timer/custom_timer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/IntroSliderPages/AppSignUpButton.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/HomePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/paymentOptions.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share/share.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:ui' as ui;
import '../../../../../CommanWidget/testingpage.dart';




class QRCodePage2 extends StatefulWidget {
  String qramount,status,qrts,qrcode1,generatedid;
  Uint8List qrshow;
  QRCodePage2({Key key, this.qramount,this.qrcode1,
    this.qrshow, this.qrts,this.status,this.generatedid}) : super(key: key);

  @override
  _QRCodePage2State createState() => _QRCodePage2State();
}

class _QRCodePage2State extends State<QRCodePage2> {
  final CustomTimerController _controller = new CustomTimerController();

  Uint8List showqr;
  Uint8List qrshow;
  String qrcode1;
  bool hideqr = true;
  var mszz = "Create";
  var status, upists, refID, amount, data;
  bool Succ = false;
  String todayDate;
  bool errmess = false;
  bool showtimer =true;
  Timer timer;
  bool qrdate = true;
  int remaining = 00;

  DateTime selectedDate = DateTime.now();

  Future<void> Qrcodestatus() async
  {

    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Transfer",{
      "amountqr":widget.qramount
    });

    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 15), onTimeout: (){
      setState((){

      });
    }

    );

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["Status"];
      mszz = data["Message"];


      if(status == "Success") {
        qrcode1 = data["QRCODE"];
        /* qrcode1.split('data:image/png;base64,');*/ /*////////

        showqr = base64.decode(qrcode1);
        */ /*showqr = base64Decode(qrcode1);*/ /*///////////


        setState(() {
          showqr:qrshow;
        });
        //showqrcode();/////

     }else{

        setState(() {
          mszz;
        });
      }


    } else {
      throw Exception('Failed');
    }
  }*/
      }}}
  Future <void> postGUI(  generatedid)async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");
    String token = a;
    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPIRESPONSEPHONEPE",
        {
          "generatedid": widget.generatedid
        });
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },

    );/*.timeout(Duration(seconds: 15), onTimeout: () {
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",
              style: TextStyle(color: Colors.yellowAccent),
              textAlign: TextAlign.center),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar2);
      });
    });*/
    print(response);
    if (response.statusCode == 200) {
      data = jsonDecode(response.body);
      status = data["status"];
      upists = data["upists"];
      refID = data["refid"];
      amount = data["amount"];
      print(response);
      print(data);
      setState((){
      });
      /* if(status !="FAILED"){
        if(status=="SUCCCESS"){
          CoolAlert.show(context: context, type: CoolAlertType.success,
              text: "Go Back",
              ti
        }
      }else{
        if(status == "SUCCESS"){
          CoolAlert.show(context: context,
              type: CoolAlertType.success,
              text: " Money Added  $amount",
              title: "$upists");
        }else{
          CoolAlert.show(context: context,
              type: CoolAlertType.error,
              text: "NO RESPONSE FOUND !!!",
              title: "$upists");
        }
      }*/
      if (status=="SUCCESS") {//f
        setState(() {
          qrdate = false;
          //Succ = true;
          hideqr = false;
          showtimer =false;
        });
        CoolAlert.show(
          context: context,
          type: CoolAlertType.success,
          text: "Received : $amount\n "
              " Txn ID:$refID\n",
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
          },
          title: "$upists",
        );
      } else if (status=="FAILED") {
        postGid();
        //CoolAlert.show(context: context, type: CoolAlertType.confirm);
      }
    } else {
      /*  if(status =="FAILED"){
          CoolAlert.show(context: context, type: CoolAlertType.error);
      }*/
    }
  }

  Future<void> Qrcodestatus1() async {

    showqr = base64.decode(widget.qrcode1);

    setState((){
      showqr;

    });

    //postGUI( widget.generatedid);
    //_controller.start();
    postGUI(widget.generatedid)
        . then((value) => TimeoutcoolA()). then((value) =>  _controller.start()).
    then((value) => hideqrcode());

    //_controller.start();
  }
/*  urlHit(){

      new Timer.periodic(Duration(seconds: 5), (Timer t) {
       return postGUI(widget.generatedid);
      });

  }*/
  postGid(){
    Future.delayed(Duration(seconds:3), (){
      postGUI(widget.generatedid);
    });
  }

  Future<void> showqrcode() async {
    showqr = base64.decode(widget.qrcode1);
    setState((){
      showqr;
    });
  }
/*
  Future<void> showqrcode() async {
    if(qrts=="Success"){

    showqr:  CoolAlert.show(context: context, type: CoolAlertType.error);
    }
    setState((){
showqr;
    });

    //final storage = new FlutterSecureStorage();
    //var a = await storage.read(key: "accessToken");

   // String token = a;
   // var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/UPI_Transfer",{
    //  "amountqr":widget.qramount
   // });
   // final http.Response response = await http.get(
     // url,
//: 'application/json',
       // 'Authorization': 'Bearer $token',
    //  },
   // ).timeout(Duration(seconds: 15), onTimeout: (){
      //setState(() {
      //  final snackBar2 = SnackBar(
      //    backgroundColor: Colors.red[900],
     //     content: Text(getTranslated(context, 'Data Not Found') + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
      //  );

       // ScaffoldMessenger.of(context).showSnackBar(snackBar2);

    //  });
   // });
    //failed assertion byte=1 null is not true

   // print(response);

  //  if (response.statusCode == 200) {
    //  var data = json.decode(response.body);
    //  var status1 = data["Status"];
     // var msz1 = data["Message"];
     // var charge1 = data["charge"];
     // var min1 = data["min"];
     // qrcode1 = data["QRCODE"];
     */
/* qrcode1.split('data:image/png;base64,');*//*
.Succe

      //showqr = base64.decode(qrcode1);
      */
/*showqr = base64Decode(qrcode1);*//*
      setState(() {
        showqr:widget.qrshow;
      });
   // } else {
    //  throw Exception('Failed to load themes');
   // }
  }
*/
  Timeout(){
    return Visibility(
      visible: showtimer,
      child: Column(
        children: [
          Column(
            children: [
              Visibility(
                  visible: hideqr,
                  child: Text("Time Left ")),
              Timeout(),
              erromesz(),
            ],
          ),
          Container(
            child: CustomTimer(
              controller: _controller,
              from: Duration(minutes:8),
              to: Duration(seconds: 00),
              interval: Duration(seconds:1 ),
              builder: (CustomTimerRemainingTime remaining) {
                return Text(
                  "${remaining.minutes}:${remaining.seconds}",
                  style: TextStyle(fontSize: 30.0),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  TimeoutcoolA(){
    Future.delayed(Duration(seconds:475), (){
      return CoolAlert.show(context: context,
        type: CoolAlertType.error,
        backgroundColor: Colors.white,
        onConfirmBtnTap: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
        },
        title: " Please Go Back",
        text: "No Response Found \n",
        // " Txn ID:$refID\n",
        // title: "Please Go To backs",
      );
    });
  }
  erromesz(){
    return Visibility(
      visible: errmess,
      child: Container(
        child: Column(
          children: [
            Text("⏰ Time Out ⏰ \n",style: TextStyle(color: Colors.red,fontSize: 18),),
            Text(
              "No Response Found\n"
              ,style: TextStyle(color: Colors.red,fontSize: 18),),
            Text(
              "Please Try Letter",style: TextStyle(color: Colors.red,fontSize: 18),),
          ],
        ),
      ),
    );

  }
  Success(){
    return Visibility(
      visible:Succ,
      child: Container(
        height: 150,
        decoration:BoxDecoration(
            color: Colors.green.shade400,
            borderRadius: BorderRadius.circular(15)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // context: context,
              //  type: CoolAlertType.success,
              // text: "Received : $amount "
              //   " Txn ID:$refID\n",
              //title: "$upists",
              Expanded(child: Text("Status : $upists",style: TextStyle(color: Colors.white,fontSize: 16),)),
              Expanded(child: Text("Recieved : $amount",style: TextStyle(color: Colors.white,fontSize: 16),)),
              Expanded(child: Text("Txn Id : $refID",style: TextStyle(color: Colors.white,fontSize: 16),)),
              //Expanded(child: Text("Recieved : $",style: TextStyle(color: Colors.white,fontSize: 16),)),

            ],

          ),
        ),
      ),
    );
  }
  Future<void> generateqrcode() async {
    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;
    var url = new Uri.http("api.ganeshpay.in", "/UPI/api/data/ADD_UPI_Transfer");
    final http.Response response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );/*.timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.red[900],
          content: Text(getTranslated(context, 'Data Not Found') + " !!!",style: TextStyle(color: Colors.yellowAccent),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });*/

    print(response);
    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["Status"].toString();
      var msz = data["Message"].toString();
      if (status== "") {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.7),
          context: context,
          type: CoolAlertType.success,
          title: status,
          text: getTranslated(context, 'Add SuccessFully'),
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.green,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Dashboard()));
          },
        );
      } else {
        CoolAlert.show(
          backgroundColor: PrimaryColor.withOpacity(0.6),
          context: context,
          type: CoolAlertType.error,
          title: status,
          text: msz,
          confirmBtnText: 'OK',
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: (){
            Navigator.of(context).pop();
          },
        );
      }

    } else {
      throw Exception('Failed to load themes');
    }
  }
  List<String> imagePaths = [];
  var scr= new GlobalKey();
  static GlobalKey previewContainer = new GlobalKey();
  final _boundaryKey = GlobalKey();

  _onShareData(BuildContext context) async {

    final RenderBox box = context.findRenderObject();

    if (imagePaths.isNotEmpty) {
      await Share.shareFiles(imagePaths,
          text: "",
          subject: "",
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
    } else {
      await Share.share("",
          subject: "",
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
    }
  }
  hideqrcode(){
    Future.delayed(Duration(seconds:475), (){
      hideqr = false;
      showtimer =false;
      errmess = true;
    });
  }
  void dateFunction(){
    DateTime tempDate1 = DateTime.parse(selectedDate.toString());
    todayDate = DateFormat.yMMMd().add_jm().format(tempDate1);
  }

  @override
  void initState() {
    // TODO: implement initState
    showqr;
    super.initState();
    dateFunction();
    timer = Timer.periodic(Duration(seconds: 60), (Timer t) => dateFunction());
    Qrcodestatus1();
    Qrcodestatus();
    if(widget.generatedid== ""){
      setState(() {
        showtimer =false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    final snackBar = SnackBar(
      content: Text(getTranslated(context, 'QR Code Downloaded'),style: TextStyle(color: Colors.yellowAccent),),
    );
    String pickedFile = imagePaths ==null?"":imagePaths.toString();
    String trimmedFileName = pickedFile.split("/").last;
    return Material(
        child: Scaffold(
            backgroundColor: TextColor,
            body: SingleChildScrollView(
                child: SafeArea(
                    child: Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        child: Column(
                          children: [
                            /*select Option=============*/
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              height: 60,
                              width: 60,
                              child: Stack(
                                fit: StackFit.loose,
                                alignment: Alignment.center,
                                children: [
                                  ConstrainedBox(
                                      constraints: BoxConstraints.tightFor(
                                        width: 100, height: 100,),
                                      child:OutlinedButton(
                                        /*     shape: CircleBorder(
                                  side: BorderSide(
                                      width:1,color: Colors.green)),*/
                                          style: ButtonStyle(

                                          ),
                                          onPressed: (){

                                          },
                                          child:   Image.asset('assets/pngImages/qr-code.png',height: 35)
                                        //child: Image.memory(showqr),
                                      )
                                  ),
                                  Positioned(
                                    top: -1,
                                    right: -2,
                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(100),
                                          ),
                                          color: TextColor,
                                        ),
                                        child: Icon(Icons.check_circle,color: Colors.green,)
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Visibility(
                              visible: widget.status == "PRICEBASE" ? false : true,
                              child: Container(
                                child:  Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(getTranslated(context, 'BY QR CODE')),
                                    Text("\u{20B9}" + widget.qramount,style: TextStyle(fontWeight: FontWeight.bold),),
                                  ],
                                ),
                              ),
                              replacement: Column(
                                children: [
                                  Container(

                                    child: Text("QR CODE",style: TextStyle(fontWeight: FontWeight.bold),),
                                  ),
                                  SizedBox(height: 10,),

                                  Visibility(
                                    visible: hideqr,
                                    child: Container(
                                        height: 30,width:210,
                                        decoration: BoxDecoration(
                                          borderRadius:BorderRadius.circular(15),
                                          color: Colors.green,
                                        ),


                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(child: Text("TOTAL PAY  : ${widget.qramount}",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
                                        )),
                                  )
                                ],
                              ),),
                            SizedBox(
                              height: 20,
                            ),
                            Success(),
                            SizedBox(
                              height: 20,
                            ),
                            Visibility(
                              visible: hideqr,
                              child: Container(
                                child: mszz == "qr" ?
                                Image.asset('assets/pngImages/qr-code.png',height: 35) :RepaintBoundary(
                                  key: previewContainer,
                                  child: Image.memory(showqr),
                                ) ,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                  /*          Visibility(
                              visible: hideqr ,
                              child: Container(
                                child: Text("This QR Is Valid On " + todayDate.toString()),
                              ),
                            ),*/
                            SizedBox(
                              height: 30,
                            ),

                            //TimeoutcoolA(),
                            Visibility(
                              visible: mszz == "Create" ? true :false,
                              child: MainButtonSecodn(
                                  onPressed: () async{
                                    setState(() {
                                      generateqrcode();
                                    });
                                  },
                                  color: SecondaryColor,

                                  btnText:Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        //child:Image.memory(showqr),
                                          child:Text("Generate QR Code",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)
                                      ),
                                    ],
                                  )
                              ),),
                            Visibility(
                                visible:widget.status == "PRICEBASE" ? false : true ,
                                child: Container(
                                  margin: EdgeInsets.only(right: 15,left: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      BackButtons(),
                                      TextButtons(
                                        onPressed: ()async{
                                          Uint8List bytes = base64.decode(qrcode1);
                                          String dir = (await getApplicationDocumentsDirectory()).path;
                                          String fullPath = '$dir/abc.png';
                                          print("local file full path ${fullPath}");
                                          File file = File(fullPath);
                                          await file.writeAsBytes(bytes);
                                          final result = await ImageGallerySaver.saveImage(bytes);
                                          SnackBar;
                                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                        },
                                        textButtonStyle: TextStyle(color: SecondaryColor,fontSize: 14),
                                        buttonText: getTranslated(context, 'Download QR Code'),
                                        textButtonText:"" ,
                                      )
                                    ],
                                  ),
                                ),
                                replacement:Container(
                                  child: TextButton(
                                  ),
                                  /*   child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.all(15),
                    backgroundColor:SecondaryColor ,
                    shadowColor:Colors.transparent,),
              onPressed:()async{

                RenderRepaintBoundary boundary = previewContainer.currentContext.findRenderObject();
                ui.Image image = await boundary.toImage();
                final directory = (await getApplicationDocumentsDirectory()).path;
                ByteData byteData = await image.toByteData(format: ui.ImageByteFormat.png);
                Uint8List pngBytes = byteData.buffer.asUint8List();
                print(pngBytes);
                File imgFile =new File('$directory/ddd.png');
                imgFile.writeAsBytes(pngBytes);

                final result = await ImageGallerySaver.saveImage(pngBytes);

                final imagePicker = ImagePicker();
                final pickedFile = await imagePicker.getImage(
                  source: ImageSource.gallery,
                );
                if (pickedFile != null) {
                  setState(() {
                    imagePaths.add(pickedFile.path);
                  });
                }

                _onShareData(context);

              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                ],
              ),
            )*/
                                )
                            ),
                            Container(

                            )
                          ],
                        )
                    )
                )
            ))
    );
  }
}
