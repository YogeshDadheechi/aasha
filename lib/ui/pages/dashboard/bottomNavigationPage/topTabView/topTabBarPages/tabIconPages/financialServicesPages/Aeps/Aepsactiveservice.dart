import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/dthRechargePage.dart';

import '../../../../../../dashboard.dart';


class Aepsactiveservice extends StatefulWidget {
  const Aepsactiveservice({Key key}) : super(key: key);

  @override
  _AepsactiveserviceState createState() => _AepsactiveserviceState();
}

class _AepsactiveserviceState extends State<Aepsactiveservice> {

  bool _isloading = false;
  @override
  Widget build(BuildContext context) {
    return AppBarWidget(
      title: CenterAppbarTitle(
        svgImage: 'assets/pngImages/BBPS.png',
        topText: "Aeps",
        selectedItemName: "Service Active",
      ),
      body: Container(
        child: SingleChildScrollView(
          child: SafeArea(
              child: Column(
                children: [

                  SizedBox(height: 10,),

                  Center(
                    child:Column(
                      children: [
                        Image.asset('assets/pngImages/identity.png',height: 100,width: 100,),
                        SizedBox(
                          height: 10,
                        ),
                        Text("Your AEPS Service Not Active !",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: SecondaryColor),) ,
                      ],
                    )
                  ),
                  SizedBox(height: 10,),
                  Container(
                    margin: EdgeInsets.only(left: 10,right: 10),
                    child: Text("Your service is currently down, if you want to keep the service running smoothly, you will have to pay the service fee, which you see below and you can purchase the service by clicking the button.",style: TextStyle(fontSize: 16),textAlign: TextAlign.justify,),
                  ),
                  SizedBox(height: 10,),
                  MainButtonSecodn(

                      onPressed:() async{



                      },
                      color: SecondaryColor,
                      btnText:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                              child: _isloading ? Center(child: SizedBox(
                                height: 20,
                                child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                              ),) : Text("ACTIVE NOW",textAlign: TextAlign.center,style: TextStyle(color: Colors.white),)
                          ),
                        ],
                      )
                  ),
                ],
              )
          ),
        ),
      ),
    );
  }
}
