import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/HomePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/holdAndCreditPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/recentHistory.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/toSelf.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/tabBar.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/dealerhometab.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/dealerHistory.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/dealerPurchaseOrder.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/dealerRecharge.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/dealerUsers.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/delerHomeTopPages/fundTransferRetailer.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/fundtransferuser.dart';

import 'delerHomeTopPages/dealerToken.dart';
import 'fundTrasferTab.dart';

class DealerDashboard extends StatefulWidget {
  const DealerDashboard({Key key}) : super(key: key);

  @override
  _DealerDashboardState createState() => _DealerDashboardState();
}

List users = [];
List newslist = ["null"];

class _DealerDashboardState extends State<DealerDashboard> {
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
                                          builder: (_) => DealerToken()));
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
                                          builder: (_) => DealerUser()));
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
                                          builder: (_) => FundTransferUser()));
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
                                          builder: (_) => DealerPurchaseOrder()));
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



