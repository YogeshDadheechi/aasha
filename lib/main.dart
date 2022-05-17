import 'package:cross_connectivity/cross_connectivity.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:myapp/ui/pages/Languages/localization/demo_localization.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'CommanWidget/Noconnection.dart';
import 'CommanWidget/Splashpermission.dart';
import 'ThemeColor/themes.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    'This channel is used for important notifications.', // description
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
                channel.description,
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
    _locale;
    print(_locale);
  }

  @override
  Widget build(BuildContext context) {
    return ConnectivityBuilder(
        builder: (context, isConnected, status){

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
            home: isConnected == true ? permissions() : DataConnectionLost(),
          );
        }
    );
  }
}
