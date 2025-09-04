//@dart =2.9
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:http/http.dart'as http;
import 'package:rainbow_color/rainbow_color.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../login/login.dart';

class OtherLinkPage extends StatefulWidget {
  const OtherLinkPage({Key key}) : super(key: key);

  @override
  State<OtherLinkPage> createState() => _OtherLinkPageState();
}

class _OtherLinkPageState extends State<OtherLinkPage> with SingleTickerProviderStateMixin {

   AnimationController controller;
   Animation<Color> _colorAnim;



  @override
  void initState(){
    super.initState();
    LinkList();
    controller = AnimationController(duration: Duration(seconds: 5), vsync: this);
    _colorAnim = RainbowColorTween([
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.blue,
      Colors.red,
      Colors.black,
      Colors.pink,
      Colors.lightGreenAccent])
        .animate(controller)
      ..addListener(() { setState(() {}); })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          controller.reset();
          controller.forward();
        } else if (status == AnimationStatus.dismissed) {
          controller.forward();
        }
      });
    controller.forward();
  }

   @override
   void dispose(){
     super.dispose();
     controller.dispose();
   }

  _launchURL1(link) async {
    if (await canLaunch(link)) {
      await launch(link);
    } else {
      throw 'Could not launch $link';
    }
  }

  Future<void> LinkList() async {

    final storage = new FlutterSecureStorage();
    var a = await storage.read(key: "accessToken");

    String token = a;

    var url = new Uri.http("api.ganeshpay.in", "/Common/api/data/UploadLink");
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
      var data = dataa1["uploadlink_list"];

      setState(() {
        inforeport = data;

      });


    } else  if (response.statusCode==401){
      final storage = new FlutterSecureStorage();
      storage.deleteAll();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }else{
      throw Exception('Failed to load themes');
    }


  }

  List inforeport = [];

  ScrollController _controllerList = new ScrollController();

  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: Align(
          alignment:  Alignment(-.4, 0),
          child: Text("OtherLinks",style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),

      body: SingleChildScrollView(
        child: Container(
          child: Container(
            color: TextColor,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                inforeport.length == 0 ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                        padding: EdgeInsets.all(5),
                        child: Text("No DATA",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                  ],
                ): ListView.builder(
                    controller: _controllerList,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount:inforeport.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          Card(
                            elevation: 5,
                            child: Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: PrimaryColor.withOpacity(0.08),
                                    blurRadius: .5,
                                    spreadRadius: 1,
                                    offset:
                                    Offset(.0, .0), // shadow direction: bottom right
                                  )
                                ],
                                border: Border.all(
                                  color: PrimaryColor,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10)
                              ),
                              margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                              child: Container(
                                color:Colors.white.withOpacity(0.5),
                                padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Name",style: TextStyle(fontSize: 18,),),
                                      ],
                                    ),
                                    InkWell(
                                      onTap: (){
                                        String linkconnect = inforeport[index]["Link"].toString();
                                        _launchURL1(linkconnect);

                                      },
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text("Click To",style: TextStyle(fontSize: 10,color: _colorAnim.value),),
                                          Text(inforeport[index]["Name"].toString(),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:SecondaryColor),
                                          ),
                                          /*Text(inforeport[index]["Link"] == null ? "" :inforeport[index]["Link"],style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: _colorAnim.value),)*/
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          )
                        ],
                      );

                    }
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
