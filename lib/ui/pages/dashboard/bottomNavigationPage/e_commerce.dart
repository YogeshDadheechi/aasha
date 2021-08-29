import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';

class ECommerce extends StatefulWidget {
  const ECommerce({Key key}) : super(key: key);

  @override
  _ECommerceState createState() => _ECommerceState();
}

class _ECommerceState extends State<ECommerce> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: TextColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                alignment: Alignment.center,
                child: Text(getTranslated(context, 'Coming Soon'),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),))
          ],
        ),
      ),
    );
  }
}
