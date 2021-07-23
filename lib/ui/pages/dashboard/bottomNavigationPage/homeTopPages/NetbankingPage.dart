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
  }

  @override
  void dispose() {
    _safeXPayPaymentCallbackObservable.unRegister(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 15,bottom: 15,),
                  decoration: BoxDecoration(
                    color:PrimaryColor.withOpacity(0.9),),
                  child:Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 0),
                        child: IconButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddMoneyPage())),
                          icon: Icon(Icons.arrow_back,color: SecondaryColor,),

                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(left: 75),
                        child: Column(
                          children: [
                            Container(
                              height: 120,
                              width: 120,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.white,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    const Radius.circular(100),
                                  ),
                                  color: Colors.white
                              ),
                              child: Image.asset('assets/pngImages/netBanking.png'),
                            ),
                            SizedBox(height: 5,),
                            Text("Net Banking",style: TextStyle(color: Colors.white,fontSize: 18,),)
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: PrimaryColor.withOpacity(0.8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.only(top: 8,left: 20,right: 20,bottom: 8),
                          child: Column(
                            children: [
                              Text(
                                "Transaction Charges",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("\u{20B9}",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                                  Text(widget.netbnkcredit ,
                                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      Container(height: 35,width: 1,color: Colors.white,),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.only(top: 8,left: 20,right: 20,bottom: 8),
                          child: Column(
                            children: [
                              Text("Net Amount",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("\u{20B9}",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                                  Text(widget.netbnknet,
                                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  child:  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Amount ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      Text("\u{20B9} " + widget.amount,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.all(15),
                            backgroundColor:SecondaryColor ,
                            shadowColor:Colors.transparent,),
                          onPressed:()async{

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


                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: _isloading ? Center(child: SizedBox(
                                    height: 20,
                                    child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                                  ),) : Text("Pay",textAlign: TextAlign.center,style: TextStyle(color: Colors.white),)
                              ),
                            ],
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
      ),
    );
  }

  @override
  void onInitiatePaymentFailure(String errorMessage) {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState, message: 'Transaction failed');
  }

  @override
  void onPaymentCancelled() {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState, message: 'Transaction Cancelled');
  }

  @override
  void onPaymentComplete(String orderID, String transactionID, String paymentID,
      String paymentStatus) {
    Utility.showSnackBarMessage(
        state: _scaffoldKey.currentState, message: 'Transaction Successful');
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