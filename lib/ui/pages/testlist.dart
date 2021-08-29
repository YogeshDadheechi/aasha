import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import '../../main.dart';
import 'Languages/language.dart';
import 'Languages/localization/language_constants.dart';

class HomePage extends StatefulWidget {
  final int id;
  final String flag;
  final String name;
  final String languageCode;
  HomePage({Key key, this.id, this.flag, this.name, this.languageCode,}) : super(key: key);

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



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TextColor,
      body: SafeArea(
        child: Column(
          children: [
            Row(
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

          ],
        )
      )
    );
  }


}
