import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PhonePeUrl extends StatefulWidget {
  final String url;

  const PhonePeUrl({Key key, this.url}) : super(key: key);

  @override
  State<PhonePeUrl> createState() => _PhonePeUrlState();
}

class _PhonePeUrlState extends State<PhonePeUrl> {
  WebViewController _controller;
  @override
  void initState() {
    super.initState();
    // Hide system navigation buttons
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive, overlays: []);
  }

  @override
  void dispose() {
    // Enable system navigation buttons when the widget is disposed
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive, overlays: []);

    return Material(
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text("PhonePe Gateway"),
            automaticallyImplyLeading: false,
          ),
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              WebView(
                initialUrl: widget.url,
                javascriptMode: JavascriptMode.unrestricted,
                onWebViewCreated: (WebViewController controller) {
                  _controller = controller;
                },
                // Other parameters as needed
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Column(
                  children: [
                    Container(
                      height: 50,
                      color: Colors.blue,
                      child: InkWell(
                        onTap: (){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                        },
                        child: Center(
                          child: Text(
                            'Tap To Go Back',
                            style: TextStyle(color: Colors.white,fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CustomButton({Key key, this.icon, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      onPressed: onPressed,
    );
  }
}