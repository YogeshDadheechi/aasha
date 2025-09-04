
//@dart=2.9
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:myapp/IntroSliderPages/IntroSlider.dart';
import 'package:myapp/ui/pages/dashboard/DealerMainPage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterMainPage.dart';
import 'package:myapp/ui/pages/login/PrivacyPolicy.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Noconnection.dart';
import 'dialogBox.dart';

class permissions extends StatefulWidget {
  const permissions({Key key}) : super(key: key);

  @override
  _permissionsState createState() => _permissionsState();
}

class _permissionsState extends State<permissions> {

  _launchURL() async {
    const url = 'https://play.google.com/store/apps/details?id=com.aasha.newaashaflutter';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  _launchURL1() async {
    const url = 'http://www.ganeshpay.in/Home/DownloadAPK';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }



















































































  Position _currentPosition;

  String _currentAddress = "";

  String currentVersion = "";

  String playStoreStatus;

  Future getstorage() async {

    if (await Permission.storage.request().isGranted) {

      getcontacts();

    } else if (await Permission.storage.request().isPermanentlyDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Storage Permission'),
            content: Text(
                'This app needs access the storage permission'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));

    } else if (await Permission.storage.request().isDenied) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Storage Permission'),
            content: Text(
                'This app needs access the storage permission'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.storage.request().isLimited) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Storage Permission'),
            content: Text(
                'This app needs access the storage permission'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.storage.request().isRestricted) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Storage Permission'),
            content: Text(
                'This app needs access the storage permission'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    }
  }

  Future getlocation() async {

    if (await Permission.location.request().isGranted) {

      getstorage();

    } else if (await Permission.location.request().isPermanentlyDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('location Permission'),
            content: Text(
                'This app needs access the location'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));

    } else if (await Permission.location.request().isDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('location Permission'),
            content: Text(
                'This app needs access the location'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.location.request().isLimited) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('location Permission'),
            content: Text(
                'This app needs access the location'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.location.request().isRestricted) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('location Permission'),
            content: Text(
                'This app needs access the location'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    }
  }

  Future getcontacts() async {

    if (await Permission.contacts.request().isGranted) {

      getcamera();

    } else if (await Permission.contacts.request().isPermanentlyDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('Contacts Permission'),
            content: Text(
                'This app needs access the Contacts'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));

    } else if (await Permission.contacts.request().isDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('Contacts Permission'),
            content: Text(
                'This app needs access the Contacts'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.contacts.request().isLimited) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('Contacts Permission'),
            content: Text(
                'This app needs access the Contacts'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.contacts.request().isRestricted) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title:   Text('Contacts Permission'),
            content: Text(
                'This app needs access the Contacts'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    }
  }

  Future getcamera() async {

    if (await Permission.camera.request().isGranted) {

      final storage = new FlutterSecureStorage();
      final prefs = await SharedPreferences.getInstance();
      var token = await storage.read(key: "accessToken");
      var role = await storage.read(key: "role");
      var kycvideosts = prefs.getString("kyvvideostatus");

      if(token == null){

        Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy(privacyButton: "true",privacyCheckBox: "true",)));

      } else{

        if(role == "Retailer") {

          Navigator.push(context, MaterialPageRoute(builder: (context) => Dashboard()));

        }else if (role == "Dealer"){

          Navigator.push(context, MaterialPageRoute(builder: (context) => DealermaninDashboard()));
        }
        else if (role == "master"){

          Navigator.push(context, MaterialPageRoute(builder: (context) => MasterManinDashboard()));

        }else{

          Navigator.push(context, MaterialPageRoute(builder: (context) => IntroSliderPage()));
        }
      }

    } else if (await Permission.camera.request().isPermanentlyDenied) {

      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Camera Permission'),
            content: Text(
                'This app needs camera access to take pictures for upload user profile photo'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));

    } else if (await Permission.camera.request().isDenied) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Camera Permission'),
            content: Text(
                'This app needs camera access to take pictures for upload user profile photo'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.camera.request().isLimited) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Camera Permission'),
            content: Text(
                'This app needs camera access to take pictures for upload user profile photo'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else if (await Permission.camera.request().isRestricted) {
      showDialog(
          context: context,
          builder: (BuildContext context) => CupertinoAlertDialog(
            title: Text('Camera Permission'),
            content: Text(
                'This app needs camera access to take pictures for upload user profile photo'),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('Deny'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              CupertinoDialogAction(
                  child: Text('Allow'),
                  onPressed: ()async {
                    openAppSettings();
                    Navigator.of(context).pop();

                  }
              ),
            ],
          ));
    } else{
      Navigator.push(context, MaterialPageRoute(builder: (context) => IntroSliderPage()));
    }
  }

  Future<void> checkversion() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var url = new Uri.http("api.ganeshpay.in", "/Common/api/data/Check_Android_Current_Version",
        {
          "vs_no":"6"
        });
    final http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(const Duration(seconds: 30), onTimeout: () {
      getlocation();
    });

    print(response);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      var status = data["status"];
      currentVersion = data["currentversion"].toString();
      playStoreStatus = data["isgoogle"].toString();
      var fTypee1 = data["aepscode"].toString();
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('aepscode', fTypee1);

      if(status == "Success"){


        getlocation();

      }else{

        if(currentVersion == "5"){

          getlocation();

        }else{

          showDialog(
              context: context,
              builder: (BuildContext context) {
                return updatedialog(
                  buttonText: playStoreStatus == "true" ?"Play Update":"Web Update",
                  color: Colors.yellow[800],
                  description: "Sorry for the inconvenience, Updated application is available with some improvements, you can update it by clicking the button below, if any inconvenience please uninstall the application and reinstall it",
                  title: " Update Notification",
                  icon: Icons.notification_important,
                  newversion: "NEW APP VERSION IS : 1.0.1",
                  oldversion: "CURRENT APP VERSION IS : 1.0.0",
                  /*onpress: () => Navigator.of(context).pop(),*/
                  onpress: () {
                    if(playStoreStatus == "true"){
                      _launchURL();
                    }else{
                      _launchURL1();
                    }

                  },
                );
              });
        }


      }


    } else {

      getlocation();

    }
  }

  Future<String> dataconnection() async{

    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        print('connected');
      }
    } on SocketException catch (_) {

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DataConnectionLost()));

    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkversion();
    dataconnection();

  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        child: Center(
          child: Image.asset('assets/aashalogo.png'),
        ),
      ),
    );
  }
}