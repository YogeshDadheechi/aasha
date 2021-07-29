import 'package:flutter/material.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/CommanWidget/inputTextField.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/DealerMainPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/RechargesPages/BroadbandPage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';
import 'package:uuid/uuid.dart';

class MasterFundTransfer extends StatefulWidget {
  const MasterFundTransfer({Key key}) : super(key: key);

  @override
  _MasterFundTransferState createState() => _MasterFundTransferState();
}

class _MasterFundTransferState extends State<MasterFundTransfer> {
  List paymentMode = ["Cash","Credit","Branch/Cms Deposit","Online Transfer","Wallet"];
  List paymenttype = ["NEFT","IMPS","RTGS","UPI","Same Bank"];
  List dealerBankname;
  List dealerwallet;

  String dealerwallet1 = "Select Wallet";
  String dealerwalletno;

  String dealerbank1 = "Select Dealer Bank";
  String dealerbankacc;

  List districtlist;
  String _myState;
  String _mydis;
  String dropdownValue = "sikandr";
  int _value = 1;
  String paymentMode1 = "Select Payment Mode";
  String Distributor1 = "Select Distributor";
  String paymentType1 = "Payment Type";

  TextEditingController collectionController = TextEditingController();
  TextEditingController commentController = TextEditingController();
  TextEditingController utrController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  TextEditingController walletController = TextEditingController();
  TextEditingController bankController = TextEditingController();
  TextEditingController depositslipcontroller = TextEditingController();
  TextEditingController transactioncontroller = TextEditingController();
  TextEditingController walletbankController = TextEditingController();



  int _ratingController;

  bool paymentOptions = false;
  bool paymentslip = false;
  bool paymentcollection = true;
  bool paymentcomment = true;
  bool paymentutr = false;
  bool paymentaccount = false;
  bool paymentbank = false;
  bool paymentwallet = false;
  bool paymentbank1 = false;
  bool paymenttrasaction = false;
  bool paymentwalletbank = false;

  bool _isloading = false;


  String roll = "Distributor";
  String roll1 = "Retailer";

  void paymentModedialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              /*insetPadding: EdgeInsets.only(right: 122, left: 0,top: 38,),*/
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.all(0),
              contentPadding: EdgeInsets.only(left: 10, right: 10),
              title: Container(
                margin: EdgeInsets.only(bottom: 8),
                padding:
                EdgeInsets.only(top: 15, bottom: 15, left: 10, right: 10),
                color: PrimaryColor,
                child: Text(
                  'Select Payment Mode',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
              content: Container(
                // Change as per your requirement
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return ListTile(
                      visualDensity: VisualDensity(vertical: 0, horizontal: 0),
                      isThreeLine: false,
                      contentPadding: EdgeInsets.all(0),
                      minVerticalPadding: 2,
                      horizontalTitleGap: 0,
                      onTap: () {

                      },
                      title: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              paymentMode[index],
                              textAlign: TextAlign.left,
                            ),
                            Container(
                              height: 1,
                              color: PrimaryColor,
                              margin: EdgeInsets.only(top: 8, bottom: 0),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        });
  }

  void paymenttypedialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              /*insetPadding: EdgeInsets.only(right: 122, left: 0,top: 38,),*/
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.all(0),
              contentPadding: EdgeInsets.only(left: 10, right: 10),
              title: Container(
                margin: EdgeInsets.only(bottom: 8),
                padding:
                EdgeInsets.only(top: 15, bottom: 15, left: 10, right: 10),
                color: PrimaryColor,
                child: Text(
                  'Select Payment Type',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
              content: Container(
                // Change as per your requirement
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  shrinkWrap: true,
                  itemCount: paymenttype.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      visualDensity: VisualDensity(vertical: 0, horizontal: 0),
                      isThreeLine: false,
                      contentPadding: EdgeInsets.all(0),
                      minVerticalPadding: 2,
                      horizontalTitleGap: 0,
                      onTap: () {

                        setState(() {
                          paymentType1 = paymenttype[index];
                        });

                        Navigator.of(context).pop();
                      },
                      title: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              paymenttype[index],
                              textAlign: TextAlign.left,
                            ),
                            Container(
                              height: 1,
                              color: PrimaryColor,
                              margin: EdgeInsets.only(top: 8, bottom: 0),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        });
  }


  void dealerbankdialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              /*insetPadding: EdgeInsets.only(right: 122, left: 0,top: 38,),*/
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.all(0),
              contentPadding: EdgeInsets.only(left: 10, right: 10),
              title: Container(
                margin: EdgeInsets.only(bottom: 8),
                padding:
                EdgeInsets.only(top: 15, bottom: 15, left: 10, right: 10),
                color: PrimaryColor,
                child: Text(
                  'Select Distributer Bank',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
              content: Container(
                // Change as per your requirement
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  shrinkWrap: true,
                  itemCount: dealerBankname.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      visualDensity: VisualDensity(vertical: 0, horizontal: 0),
                      isThreeLine: false,
                      contentPadding: EdgeInsets.all(0),
                      minVerticalPadding: 2,
                      horizontalTitleGap: 0,
                      onTap: () {

                        setState(() {
                          dealerbank1 = dealerBankname[index]["banknm"];
                          dealerbankacc = dealerBankname[index]["acno"];

                          paymentaccount = true;
                        });

                        Navigator.of(context).pop();
                      },
                      title: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              dealerBankname[index]["banknm"],
                              textAlign: TextAlign.left,
                            ),
                            Container(
                              height: 1,
                              color: PrimaryColor,
                              margin: EdgeInsets.only(top: 8, bottom: 0),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        });
  }


  void dealerwalletdialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Container(
            color: Colors.black.withOpacity(0.8),
            alignment: Alignment.topLeft,
            child: AlertDialog(
              /*insetPadding: EdgeInsets.only(right: 122, left: 0,top: 38,),*/
              buttonPadding: EdgeInsets.all(0),
              titlePadding: EdgeInsets.all(0),
              contentPadding: EdgeInsets.only(left: 10, right: 10),
              title: Container(
                margin: EdgeInsets.only(bottom: 8),
                padding:
                EdgeInsets.only(top: 15, bottom: 15, left: 10, right: 10),
                color: PrimaryColor,
                child: Text(
                  'Select Wallet',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
              content: Container(
                // Change as per your requirement
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  shrinkWrap: true,
                  itemCount: dealerwallet.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      visualDensity: VisualDensity(vertical: 0, horizontal: 0),
                      isThreeLine: false,
                      contentPadding: EdgeInsets.all(0),
                      minVerticalPadding: 2,
                      horizontalTitleGap: 0,
                      onTap: () {

                        setState(() {
                          dealerwallet1 = dealerwallet[index]["walletname"];
                          dealerwalletno = dealerwallet[index]["walletno"];

                          paymentwallet = true;
                        });

                        Navigator.of(context).pop();
                      },
                      title: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              dealerwallet[index]["walletname"],
                              textAlign: TextAlign.left,
                            ),
                            Container(
                              height: 1,
                              color: PrimaryColor,
                              margin: EdgeInsets.only(top: 8, bottom: 0),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        });
  }
  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: CenterAppbarTitleSecond(
        pngImage: "assets/pngImages/money-transfer.png",
        topText: "Selected Info",
        selectedItemName: "Fund Transfer",
      ),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.only(left: 0, right: 0),
          child: Column(
            children: [
              /*select Option=============*/
              SizedBox(
                height: 20,
              ),

              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Fund Transfer To Distributor"),
                    Text("\u{20B9} " ,style: TextStyle(fontWeight: FontWeight.bold),),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                child: OutlineButton(
                  shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  clipBehavior: Clip.none,
                  autofocus: false,
                  color:Colors.transparent ,
                  highlightColor:Colors.transparent ,
                  highlightedBorderColor: PrimaryColor,
                  focusColor:PrimaryColor ,
                  padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                  borderSide: BorderSide(width: 1,color: PrimaryColor),
                  onPressed: paymentModedialog,
                  child: Container(
                    child: Row(
                      children: [
                        Expanded(child: Text(Distributor1,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal),)),
                        SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                child: OutlineButton(
                  shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  clipBehavior: Clip.none,
                  autofocus: false,
                  color:Colors.transparent ,
                  highlightColor:Colors.transparent ,
                  highlightedBorderColor: PrimaryColor,
                  focusColor:PrimaryColor ,
                  padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                  borderSide: BorderSide(width: 1,color: PrimaryColor),
                  onPressed: paymentModedialog,
                  child: Container(
                    child: Row(
                      children: [
                        Expanded(child: Text(paymentMode1,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal),)),
                        SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                      ],
                    ),
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible:paymentOptions ,
                child: Container(
                  margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                  child: OutlineButton(
                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    clipBehavior: Clip.none,
                    autofocus: false,
                    color:Colors.transparent ,
                    highlightColor:Colors.transparent ,
                    highlightedBorderColor: PrimaryColor,
                    focusColor:PrimaryColor ,
                    padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                    borderSide: BorderSide(width: 1,color: PrimaryColor),
                    onPressed: paymenttypedialog,
                    child: Container(
                      child: Row(
                        children: [
                          Expanded(child: Text(paymentType1,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal),)),
                          SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentwalletbank,
                child: Container(
                  margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                  child: OutlineButton(
                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    clipBehavior: Clip.none,
                    autofocus: false,
                    color:Colors.transparent ,
                    highlightColor:Colors.transparent ,
                    highlightedBorderColor: PrimaryColor,
                    focusColor:PrimaryColor ,
                    padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                    borderSide: BorderSide(width: 1,color: PrimaryColor),
                    onPressed: dealerwalletdialog,
                    child: Container(
                      child: Row(
                        children: [
                          Expanded(child: Text(dealerwallet1,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal),)),
                          SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentwallet,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(

                    controller: walletController,
                    checkenable:  false,
                    hint:  "Wallet No.",
                    label: dealerwalletno,
                    obscureText: false,

                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentbank,
                child: Container(
                  margin: EdgeInsets.only(left: 10,right: 10,top: 20,),
                  child: OutlineButton(
                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(4) ),
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    clipBehavior: Clip.none,
                    autofocus: false,
                    color:Colors.transparent ,
                    highlightColor:Colors.transparent ,
                    highlightedBorderColor: PrimaryColor,
                    focusColor:PrimaryColor ,
                    padding: EdgeInsets.only(top: 16,bottom: 16,left: 10,right: 10),
                    borderSide: BorderSide(width: 1,color: PrimaryColor),
                    onPressed: dealerbankdialog,
                    child: Container(
                      child: Row(
                        children: [
                          Expanded(child: Text(dealerbank1,style: TextStyle(color: PrimaryColor,fontWeight: FontWeight.normal),)),
                          SizedBox(width: 20,child: Icon(Icons.arrow_drop_down,color: PrimaryColor,),)
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentaccount,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: accountController,
                    checkenable: false,
                    hint: "Account No.",
                    label: dealerbankacc,
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentslip,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: depositslipcontroller,
                    label: "Deposit Slip No.",
                    obscureText: false,

                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentutr,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: utrController,
                    label: "UTR NO.",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentbank1,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: bankController,
                    label: "Bank",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymenttrasaction,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: transactioncontroller,
                    label: "transaction No.",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentcollection,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: collectionController,
                    label: "Enter Amount",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {
                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentcollection,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: collectionController,
                    label: "Collection By",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {
                    },
                  ),
                ),
              ),

              Visibility(
                maintainSize: false,
                visible: paymentcomment,
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: InputTextField(
                    controller: commentController,
                    label: "Comment",
                    obscureText: false,
                    labelStyle: TextStyle(
                      color: PrimaryColor,
                    ),
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    onChange: (String value) {

                    },
                  ),
                ),
              ),

              MainButtonSecodn(
                  onPressed: () {

                    setState(() {
                      _isloading = true;

                    });

                    if(paymentMode1 == "Cash"){

                      requestdealer(paymentMode1, collectionController.text,
                          commentController.text, roll1, roll);

                    }else if (paymentMode1 == "Credit"){

                      requestdealer(paymentMode1, collectionController.text,
                          commentController.text, roll1, roll);

                    }else if (paymentMode1 == "Branch/Cms Deposit") {

                      requestdealerbranch(paymentMode1,dealerbank1,dealerbankacc,depositslipcontroller.text,
                          commentController.text, roll1, roll);

                    } else if(paymentMode1 == "Online Transfer") {

                      requestdealerOnline(paymentMode1,dealerbank1,paymentType1,utrController.text,dealerbankacc, roll1, roll);


                    }
                  },
                  color: SecondaryColor,
                  btnText:Expanded(
                      child:_isloading ? Center(child: SizedBox(
                        height: 20,
                        child: LinearProgressIndicator(backgroundColor: PrimaryColor,valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                      ),) :
                      Text("Submit",style: TextStyle(color: Colors.white),)
                  )
              ),

              Container(
                child: Row(
                  children: [
                    BackButtons(
                      btnText: "back",
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),

    );
  }
}


void requestdealer(String mode,String collection, String comment,String retailerroll,String dealerroll) async{



  var uuid = Uuid();
  var keyst = uuid.v1().substring(0,16);
  var ivstr = uuid.v4().substring(0,16);

  String keySTR = keyst.toString(); //16 byte
  String ivSTR =  ivstr.toString(); //16 byte








  String type1 = "";
  String deposit1 = "";
  String utrno1 = "";
  String account1 = "";
  String walletno1 = "";
  String bank1 = "";
  String transaction1 = "";
  String walletbank1 = "";



}


void requestdealerbranch(String mode,String bank,String account, String deposit, String comment,String retailerroll,String dealerroll) async{



  var uuid = Uuid();
  var keyst = uuid.v1().substring(0,16);
  var ivstr = uuid.v4().substring(0,16);

  String keySTR = keyst.toString(); //16 byte
  String ivSTR =  ivstr.toString(); //16 byte





  String type1 = "";
  String collection1 = "";
  String utrno1 = "";
  String walletno1 = "";
  String transaction1 = "";
  String walletbank1 = "";



}


void requestdealerOnline(String mode,String bank, String type,String utrno , String account,String retailerroll,String dealerroll) async{}