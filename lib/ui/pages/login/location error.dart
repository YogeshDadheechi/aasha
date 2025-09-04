//@dart =2.9
import 'package:flutter/material.dart';

import '../../../CommanWidget/app_logo.dart';
import '../../../ThemeColor/Color.dart';
import '../Languages/localization/language_constants.dart';
 class locationerrorloginpage extends StatefulWidget {
   final String fcmtoken,androidid,lat,long,modelname,ipadd,address,city,postcode,netname;
   const locationerrorloginpage({Key key, this.fcmtoken, this.androidid, this.lat, this.long, this.modelname, this.ipadd, this.address, this.city, this.postcode, this.netname}) : super(key: key);

   @override
   State<locationerrorloginpage> createState() => _locationerrorloginpageState();
 }

 class _locationerrorloginpageState extends State<locationerrorloginpage> {
   @override
   Widget build(BuildContext context) {
     return Material(
       child: SafeArea(

         child: Scaffold(
           backgroundColor: Colors.white,
           body: Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
               children: [
                 Container(
                   height: MediaQuery.of(context).size.width * .40,
                   decoration: BoxDecoration(color: PrimaryColor),
                   child: Row(
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                     children: [
                       Container(
                         width: 90,
                         height: 90,
                         child: AppLogo(),
                       ),
                       Container(
                         alignment: Alignment.center,
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: <Widget>[
                             Container(
                               width: 250,
                               child: Text(
                                 "Ganesh Pay",
                                 style: TextStyle(
                                     height: 1.5,
                                     color: TextColor,
                                     fontWeight: FontWeight.w500,
                                     fontSize: 20),
                                 overflow: TextOverflow.ellipsis,
                               ),
                             ),
                             SizedBox(height: 3,),
                             Container(
                               width: 250,
                               child: Text(
                                 getTranslated(context, 'notshareidpass'),
                                 style: TextStyle(
                                     color:SecondaryColor,
                                     fontWeight: FontWeight.w400,
                                     fontSize: 11),
                                 overflow: TextOverflow.clip,
                               ),
                             ),
                           ],
                         ),
                       ),
                     ],
                   ),
                 ),
                 Text("Please Complate Address Details",style: TextStyle(color: PrimaryColor


                 ),),
                 TextField(
                   decoration: InputDecoration(
                     hintText: "State"
                   ),
                 ),
                 SizedBox(height: 10,),
                 TextField(
                   decoration: InputDecoration(
                       hintText: "City"
                   ),


                 ),
                 SizedBox(height: 10,),
                 TextField(
                   decoration: InputDecoration(
                       hintText: "Enter City"
                   ),
                 ),
                 SizedBox(height: 15,),

               ],
             ),
           )

         ),
       ),
     );
   }
 }

