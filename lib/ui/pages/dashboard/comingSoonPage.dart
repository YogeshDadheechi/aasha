import 'package:flutter/material.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';

class ComingSoon extends StatefulWidget {
  const ComingSoon({Key key}) : super(key: key);

  @override
  _ComingSoonState createState() => _ComingSoonState();
}

class _ComingSoonState extends State<ComingSoon> {
  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Coming Soon",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white),),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                alignment: Alignment.center,
                child: Text("Coming Soon ....",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),))

          ],
        ),
      ),
    );
  }
}
