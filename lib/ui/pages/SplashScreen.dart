import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/CommanWidget/app_logo.dart';
import 'package:myapp/CommanWidget/app_name.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:myapp/ui/pages/login/login.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SplashScreen extends StatefulWidget {

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final splashDelayTime = 3;
  SharedPreferences islogin;
  String username;
  bool newuser;
  Position _currentPosition;
  String _currentAddress = "";

  @override                         
  void initState() {
    super.initState();
    _loadNextPage();
    _getCurrentLocation();
  }

  _loadNextPage() async {
    var _duration = Duration(seconds: splashDelayTime);
    return Timer(_duration, checkingloginstatus);

  }



  checkingloginstatus() async{

    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    if(token == null){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => LoginPage()));
    }else{

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => Dashboard()));
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    "assets/background.png",
                  ),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.black12, BlendMode.darken)),
            ),
            
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                    child: AppLogo(),
                  height: MediaQuery.of(context).size.height/4,
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                    height: MediaQuery.of(context).size.height/4,
                    child: AppName(),
                ),
                Container(
                  alignment: Alignment.topCenter,
                  height: MediaQuery.of(context).size.height/5,
                  child: Text(
                    "App version 6",
                    style: TextStyle(
                      fontSize: 14,
                      color: TextColor,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

  }

  _getCurrentLocation() {
    Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
        forceAndroidLocationManager: true)
        .then((Position position) {
      setState(() {
        _currentPosition = position;
        _getAddressFromLatLng();
      });
    }).catchError((e) {
      print(e);
    });
  }

  _getAddressFromLatLng() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition.latitude, _currentPosition.longitude);

      Placemark place = placemarks[0];

      setState(() {
        _currentAddress =
        "${place.street}, ${place.locality} ,${place.postalCode}, ${place.country}";
      });
    } catch (e) {

      print(e);
    }
  }


}



