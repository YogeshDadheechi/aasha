import 'package:flutter/material.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/HomePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/dealerhometab.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterFundTransfer.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterPurchaseOrder.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterToken.dart';
import 'package:myapp/ui/pages/dashboard/masterPage/masterUser.dart';

class MasterDashboard extends StatefulWidget {
  const MasterDashboard({Key key}) : super(key: key);

  @override
  _MasterDashboardState createState() => _MasterDashboardState();
}
List users = [];
List newslist = ["null"];
class _MasterDashboardState extends State<MasterDashboard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              height: 35,
              color: Colors.white,
              child: SliderTextWithImage(
                strings: users.length == 0 ? newslist : users,
              ),
            ),
            Container(
                height: 78,
                color: Colors.white.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [

                            Expanded(
                              child: IconButtonInk(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => MasterToken()));
                                },
                                icon: Icons.add,
                                colors: Colors.white,
                                text: "Add Token",
                                textStyle:
                                TextStyle(color: Colors.white, fontSize: 11),
                                iconSize: 20.0,
                              ),
                            ),

                            Expanded(
                              child: IconButtonInk(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => MasterUser()));
                                },
                                icon: Icons.person,
                                colors: Colors.white,
                                text: "Users",
                                textStyle:
                                TextStyle(color: Colors.white, fontSize: 11),
                                iconSize: 20.0,
                              ),
                            ),

                            Expanded(
                              child: IconButtonInk(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => MasterFundTransfer()));
                                },
                                icon: Icons.monetization_on_outlined ,
                                colors: Colors.white,
                                text: "Fund Transfer",
                                textStyle:
                                TextStyle(color: Colors.white, fontSize: 11),
                                iconSize: 20.0,
                              ),
                            ),

                            Expanded(
                              child: IconButtonInk(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => MasterPurchaseOrder()));
                                },
                                icon: Icons.account_balance_wallet_rounded,
                                colors: Colors.white,
                                text: "Purchase Order",
                                textStyle:
                                TextStyle(color: Colors.white, fontSize: 11),
                                iconSize: 20.0,
                              ),
                            ),

                          ],
                        ),
                      ]),
                )),
            SizedBox(
              height: 0,
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                margin: EdgeInsets.only(left: 4, right: 4),
                child: DealerTab(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
