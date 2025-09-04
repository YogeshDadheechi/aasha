//@dart =2.9
import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:myapp/ui/pages/Languages/localization/demo_localization.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'CommanWidget/Noconnection.dart';
import 'CommanWidget/Splashpermission.dart';
import 'ThemeColor/themes.dart';
import 'package:http/http.dart' as http;

const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
    playSound: true);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('A bg message just showed up :  ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeService();

  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  runApp(MyApp());
}

Future<void> initializeService() async {
  final service = FlutterBackgroundService();
  await service.configure(
    androidConfiguration: AndroidConfiguration(
      // this will be executed when app is in foreground or background in separated isolate

      onStart: onStart,

      // auto start service
      autoStart: true,
      isForegroundMode: false,
    ),
    /*iosConfiguration: IosConfiguration(
      // auto start service
      autoStart: true,

      // this will be executed when app is in foreground in separated isolate
      onForeground: onStart,

      // you have to enable background fetch capability on xcode project
      onBackground: onIosBackground,
    ),*/
  );
  service.startService();
}

String voiceStatus;


void onStart(ServiceInstance service) async {

  // Only available for flutter 3.0.0 and later
  DartPluginRegistrant.ensureInitialized();

  // For flutter prior to version 3.0.0
  // We have to register the plugin manually

  /*if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

service.on('setAsBackground').listen((event) {
    service.setAsBackgroundService();
  });

  }*/

  /*service.on('stopService').listen((event) {
    service.stopSelf();
  });*/


    Timer.periodic(const Duration(seconds: 15), (timer) async {

    final storage = new FlutterSecureStorage();
    voiceStatus = await storage.read(key: "voicestatus");

    if(voiceStatus == "English") {
      testVoice();
    } else if (voiceStatus == "Hindi") {
      testVoice();
    }else{

    }
      //authtask();
      /* final hello = preferences.getString("hello");
    print(hello);*/


      /// you can see this log in logcat

      // test using external plugin

      /*service.invoke(
      'update',
      {
        "device": "test",
      },
    );*/

    });

  }


final FlutterTts tts = FlutterTts();

Future<void> testVoice() async {
  final storage = new FlutterSecureStorage();
  var token = await storage.read(key: "accessToken");
  var url = new Uri.http("api.ganeshpay.in", "/Retailer/api/data/laterespmessages"
      );
  final http.Response response = await http.get(
    url,
    headers: {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  ).timeout(const Duration(seconds: 30), onTimeout: () {
  });

  print(response);

  if (response.statusCode == 200) {
    var data = json.decode(response.body);
    var voice = data["Message"];

    if(voiceStatus == "English"){
      tts.setLanguage('en');
    }else if(voiceStatus == "Hindi"){
      tts.setLanguage('hi-IN');
    }else{

    }


    try{

      tts.speak(voice).toString();

    } on PlatformException catch (e) {
      print(e);
    }



  }
}


class MyApp extends StatefulWidget {
  const MyApp({Key key}) : super(key: key);

  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState state = context.findAncestorStateOfType<_MyAppState>();
    state.setLocale(newLocale);
  }

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  Locale _locale;

  setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  void didChangeDependencies() {
    getLocale().then((locale) {
      setState(() {
        this._locale = locale;
      });
    });
    super.didChangeDependencies();
  }

  String titile,dis;
  List<String> notificationlist = List<String>();
  List<String> notificationlist2 = List<String>();

  @override
  void initState() {
    super.initState();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification notification = message.notification;
      AndroidNotification android = message.notification?.android;
      if (notification != null && android != null) {

        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
               channelDescription: channel.description,
                color: Colors.blue,
                playSound: true,
                icon: '@mipmap/ic_launcher',
              ),
            ));

           setState(() async{
            titile = notification.title.toString();
            dis = notification.body.toString();
            SharedPreferences prefs = await SharedPreferences.getInstance();
            notificationlist.add(titile);
            notificationlist2.add(dis);
            prefs.setStringList('Categories',  notificationlist);
            prefs.setStringList('Categories2', notificationlist2);
         });

      }
    });
    /*WidgetsBinding.instance.addObserver(this);
    _locale;
    print(_locale);*/
  }

 /* @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }*/

  /*ppLifecycleState _notification;*/

 /* @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() { _notification = state; });
  }*/


  /*static FirebaseAnalytics analytics =  new FirebaseAnalytics();
  static FirebaseAnalyticsObserver observer = new FirebaseAnalyticsObserver(analytics: analytics);
*/

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      themeMode: ThemeMode.system,
      theme: MyThemes.lightTheme,
      darkTheme: MyThemes.lightTheme,
      locale: _locale,
      supportedLocales: [
        Locale("en", "US"),
        Locale("ar", "SA"),
        Locale("hi", "IN"),
        Locale("mr", "IN"),
        Locale("gu", "IN"),
        Locale("ta", "IN"),
      ],
      localizationsDelegates: [
        DemoLocalization.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale.languageCode &&
              supportedLocale.countryCode == locale.countryCode) {
            return supportedLocale;
          }
        }
        return supportedLocales.first;
      },
       /* navigatorObservers: <NavigatorObserver>[observer],*/
      home:permissions(),
    );
  }
}
