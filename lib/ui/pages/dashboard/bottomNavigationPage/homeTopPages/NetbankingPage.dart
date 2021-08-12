import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/homeTopPages/addMoney.dart';
import 'package:safexpay/constants/strings.dart';
import 'package:safexpay/constants/utility.dart';
import 'package:safexpay/safexpay.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(netbankingpage());
}

class netbankingpage extends StatefulWidget {
  final String amount,netbnkcredit,netbnknet,mercentid,merchkey,succurl,failurl;
  const netbankingpage({Key key, this.amount, this.netbnkcredit, this.netbnknet, this.mercentid, this.merchkey, this.succurl, this.failurl}) : super(key: key);
  @override
  _netbankingpageState createState() => _netbankingpageState();
}

class _netbankingpageState extends State<netbankingpage> {
  String _platformVersion = 'Unknown';

  @override
  void initState() {
    super.initState();
    initPlatformState();
    MerchantConstants.setDetails(
        mId: widget.mercentid,
        mKey: widget.merchkey,
        aggId: 'PAYGATE',
        environment: Environment.PRODUCTION);
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    try {
      platformVersion =
          await Safexpay.platformVersion ?? 'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false, home: UserInputPage(amount: widget.amount,netbnkcredit: widget.netbnkcredit,netbnknet: widget.netbnknet,succurl: widget.succurl,failurl: widget.failurl));
  }
}

class UserInputPage extends StatefulWidget {
  final String amount,netbnkcredit,netbnknet,succurl,failurl;
  const UserInputPage({Key key, this.amount, this.netbnkcredit, this.netbnknet, this.succurl, this.failurl}) : super(key: key);
  @override
  _UserInputPageState createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage>
    implements SafeXPayPaymentCallback {
  TextEditingController controller = TextEditingController();
  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  SafeXPayPaymentCallbackObservable _safeXPayPaymentCallbackObservable;
  bool _isloading = false;


  @override
  void initState() {
    super.initState();
    _safeXPayPaymentCallbackObservable = SafeXPayPaymentCallbackObservable();
    _safeXPayPaymentCallbackObservable.register(this);

    paymode();
  }

  @override
  void dispose() {
    _safeXPayPaymentCallbackObservable.unRegister(this);
    super.dispose();
  }

  void paymode()async{

    final prefs = await SharedPreferences.getInstance();

    String name = prefs.getString("name");
    String email = prefs.getString("email");
    String mobile = prefs.getString("mobi");

    SafeXPayGateway safeXPayGateway = SafeXPayGateway(
        orderNo: '${Random().nextInt(1000)}',
        amount: double.parse(widget.amount),
        currency: 'INR',
        transactionType: 'SALE',
        channel: 'MOBILE',
        successUrl: widget.succurl,
        failureUrl: widget.failurl,
        countryCode: 'IND');

    safeXPayGateway.setUserDetails(
        name: name,
        emailId: email,
        mobile: mobile);

    safeXPayGateway.allowedPaymentMethods(
        allowCardPayment: false,
        allowNetBankingPayment: true,
        allowWalletPayment: false,
        allowUPIPayment: false);

    /*MHSafeXPayGateway safeXPayGateway = MHSafeXPayGateway(
                      orderNo: '${Random().nextInt(1000)}',
                      amount: double.parse(controller.text),
                      currency: 'INR',
                      transactionType: 'SALE',
                      channel: 'MOBILE',
                      successUrl: 'http://localhost/safexpay/response.php',
                      failureUrl: 'http://localhost/safexpay/response.php',
                      countryCode: 'IND',
                      pgDetails:'pg_id|paymode|scheme_id|emi_months',
                      customerDetails:'Customer_Name|Customer_Mail_ID|Customer_Number|Unique_id|Logged-in(Y/N)',
                      cardDetails:'||||',
                      billDetails:'||||',
                      shipDetails:'||||||',
                      itemDetails:'||',
                      upiDetails:'',
                      otherDetails:'||||');*/

    MaterialPageRoute route =
    MaterialPageRoute(builder: (context) => safeXPayGateway);
    Navigator.push(context, route);

  }

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(
      valueColor:
      AlwaysStoppedAnimation<Color>(
          SecondaryColor),
      strokeWidth: 2,
    ),);
  }

  @override
  void onInitiatePaymentFailure(
      String orderID,
      String transactionID,
      String paymentID,
      String paymentStatus,
      String date,
      String time,
      String paymode,
      String amount ,
      String udf1 ,
      String udf2 ,
      String udf3 ,
      String udf4 ,
      String udf5 ) {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState,
        message:
        '$orderID -- $transactionID -- $paymentID -- $paymentStatus -- $date -- $time -- $paymode-- $amount -- $udf1 -- $udf2 -- $udf3 -- $udf4 -- $udf5');
  }

  @override
  void onPaymentCancelled() {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState, message: 'Transaction Cancelled');
  }

  @override
  void onPaymentComplete(String orderID, String transactionID, String paymentID,
      String paymentStatus, String date, String time, String paymode ,String amount , String udf1 , String udf2 , String udf3 , String udf4 , String udf5 ) {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState,
        message:
        '$orderID -- $transactionID -- $paymentID -- $paymentStatus -- $date -- $time -- $paymode -- $amount -- $udf1 -- $udf2 -- $udf3 -- $udf4 -- $udf5');
  }
}

class NextPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // AppHeader(),
        Expanded(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            // home: LoginScreen(),
          ),
        ),
      ],
    );
  }
}