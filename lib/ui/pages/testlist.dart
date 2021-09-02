import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import '../../main.dart';
import 'Languages/language.dart';
import 'Languages/localization/language_constants.dart';

class HomePage extends StatefulWidget {
  final int id;
  final String name;
  final String languageCode;

  HomePage({
    Key key,
    this.id,
    this.name,
    this.languageCode,
  }) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  void _changeLanguage(Language language) async {
    Locale _locale = await setLocale(language.languageCode);
    MyApp.setLocale(context, _locale);
  }

  TextEditingController _textController = TextEditingController();
  ScrollController listSlide = ScrollController();

  List lang = Language.languageList();


  String language = "";


  @override
  Widget build(BuildContext context) {
    print(lang);
    return Scaffold(
      backgroundColor: TextColor,
      body: SafeArea(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<Language>(
                underline: SizedBox(),
                hint: Text(getTranslated(context, 'change_language')),
                onChanged: (Language language) {
                  _changeLanguage(language);
                },
                items: Language.languageList().map<DropdownMenuItem<Language>>(
                      (e) => DropdownMenuItem<Language>(
                    value: e,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Text(e.name)
                      ],
                    ),
                  ),
                )
                    .toList(),
              ),
            ),
          ],
        ),
        /*Column(
          children: [
            FlatButton(
              onPressed: (){
                setState(() {

                  language = "English";
                });
                _changeLanguage(lang[0]);

              },
              child:Container(
                margin: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      child:language == "English"? Icon(Icons.check):Text(""),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(child: Text("English")),
                  ],
                ),
              ) ,
            ),
            FlatButton(
              onPressed: (){

                setState(() {
                  language = "हिंदी";
                });
                _changeLanguage(lang[1]);
              },
              child:Container(
                margin: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      child: language == "हिंदी" ? Icon(Icons.check):Text(""),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(child: Text("हिंदी")),
                  ],
                ),
              ) ,
            ),
            FlatButton(
              onPressed: (){

                setState(() {
                  language = "मराठी";
                });
                _changeLanguage(lang[2]);
              },
              child:Container(
                margin: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      child: language == "मराठी" ? Icon(Icons.check):Text(""),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(child: Text("मराठी")),
                  ],
                ),
              ) ,
            ),
          ],
        )*/

        /*ListView.builder(
          itemCount: lang.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              margin: EdgeInsets.only(left: 10,right: 10,top: 5),
              child:FlatButton(
                onPressed: (){
                  _changeLanguage(lang[index]);
                  test=true;
                },
                child:Container(
                  margin: EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [
                      Container(
                        height: 20,
                        width: 20,
                        child: test ? Icon(Icons.check):Text("")
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(child: Text(lang[index]))
                    ],
                  ),
                ) ,
              )
              */
        /* GestureDetector(
                onTap: () {
                  _changeLanguage(lang[index]);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [
                      Container(
                        height: 20,
                        width: 20,
                        child: Icon(Icons.check),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(child: Text(lang[index].name))
                    ],
                  ),
                ),
              )*/
        /*,
            );
          },
        ),*/
      ),
    );
  }
}