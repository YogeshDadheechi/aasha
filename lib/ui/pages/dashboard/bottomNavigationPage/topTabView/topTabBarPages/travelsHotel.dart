import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/travelsHotelPages/Busbooking/busBookingPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/travelsHotelPages/antiVirusSecurity/antiVirusPage.dart';

import '../../HomePage.dart';
import 'RechargeAndBill.dart';

class TravelsHotel extends StatefulWidget {
  @override
  _TravelsHotelState createState() => _TravelsHotelState();
}
Image image1;
Image image2;
Image image3;
Image image4;
Image image5;
Image image6;
Image image7;
Image image8;
Image image9;
Image image10;
Image image11;
Image image12;


class _TravelsHotelState extends State<TravelsHotel> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    image1 = Image.asset('assets/pngImages/bus.png', width: 10,);
    image2 = Image.asset('assets/pngImages/airplane.png', width: 32,);
    image3 = Image.asset('assets/pngImages/wallet.png', width: 32,);
    image4 = Image.asset('assets/pngImages/cashDeposit.png', width: 32,);
    image5 = Image.asset('assets/pngImages/atm-machine.png', width: 32,);
    image6 = Image.asset('assets/pngImages/cashPos.png', width: 32,);
    image7 = Image.asset('assets/pngImages/Pos.png', width: 32,);
    image8 = Image.asset('assets/pngImages/Other-Pos.png', width: 32,);
    image9 = Image.asset('assets/pngImages/Aeps.png', width: 32,);
    image10 = Image.asset('assets/pngImages/Aadhaar-Pay.png', width: 32,);
    image11 = Image.asset('assets/pngImages/Mini-ststment.png', width: 32,);
    image12 = Image.asset('assets/pngImages/Check-Bal.png', width: 32,);


  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    precacheImage(image1.image, context);
    precacheImage(image2.image, context);
    precacheImage(image3.image, context);
    precacheImage(image4.image, context);
    precacheImage(image5.image, context);
    precacheImage(image6.image, context);
    precacheImage(image7.image, context);
    precacheImage(image8.image, context);
    precacheImage(image9.image, context);
    precacheImage(image10.image, context);
    precacheImage(image11.image, context);
    precacheImage(image12.image, context);

  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
      ),
      margin: EdgeInsets.only(left: 8,right: 8,top: 0),
      child: Column(
        children: [
          /*Travels ================*/
          Container(
            margin: EdgeInsets.only(left: 8, right: 8, top: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: Container(
              padding: EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
              color: PrimaryColor.withOpacity(0.9),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Container(
                              margin: EdgeInsets.only(
                                  left: 5,top: 6,bottom: 6),
                              child: Text(
                                "Travels & Hotels",
                                style: TextStyle(fontSize: 12,color: Colors.white),)))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                            Navigator.push(context, MaterialPageRoute(builder: (_) => BusBooking()));

                          },
                          icon:image1,
                          colors: Colors.white,
                          text: "Bus",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image2,
                          colors: Colors.white,
                          text: "Flight",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Train",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Hotels",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3,),
                ],
              ),
            ),
          ),

          /*Pos & Aadhaar Services================*/
          Container(
            margin: EdgeInsets.only(left: 8, right: 8, top: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: Container(
              padding: EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 10),
              color: PrimaryColor.withOpacity(0.9),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Container(
                              margin: EdgeInsets.only(
                                  left: 5,top: 6,bottom: 6),
                              child: Text(
                                "Digital & Physical Gift Card",
                                style: TextStyle(fontSize: 12,color: Colors.white),)))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image1,
                          colors: Colors.white,
                          text: "All",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image2,
                          colors: Colors.white,
                          text: "Health",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Entertainment",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Jewellery",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3,),
                  Row(
                    children: [
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image1,
                          colors: Colors.white,
                          text: "Eco & Online",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image2,
                          colors: Colors.white,
                          text: "Aadhaar Pay",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Fashion & Life",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Sport & Foot",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.only(left: 8, right: 8, top: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: Container(
              padding: EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
              color: PrimaryColor.withOpacity(0.9),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Container(
                              margin: EdgeInsets.only(left: 5,top: 6,bottom: 6),
                              child: Text("Device Security",
                                style: TextStyle(fontSize: 12,color: Colors.white),)))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){
                            Navigator.push(
                                context, MaterialPageRoute(
                                    builder: (_) => AntiVirusSecurity(),),);

                          },
                          icon:image1,
                          colors: Colors.white,
                          text: "Security",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image2,
                          colors: Colors.white,
                          text: "Security2",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Security3",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Expanded(
                        child: IconButtonInk1(
                          onPressed: (){

                          },
                          icon:image3,
                          colors: Colors.white,
                          text: "Security4",
                          textStyle: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),

                    ],
                  ),
                  SizedBox(height: 3,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
