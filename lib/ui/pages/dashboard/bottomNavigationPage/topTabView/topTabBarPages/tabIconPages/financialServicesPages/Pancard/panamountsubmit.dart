import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:jumping_dot/jumping_dot.dart';
import 'package:myapp/CommanWidget/buttons.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../../../../../../../../CommanWidget/inputTextField.dart';

class panamountpage extends StatefulWidget {
  String  psaid;

   panamountpage({Key key,  this.psaid}) : super(key: key);


  @override
  State<panamountpage> createState() => _panamountpageState();
}

class _panamountpageState extends State<panamountpage> {
  bool loader  = true ;

  TextEditingController   amnt= TextEditingController();

  Future<void> panamount( ) async {
    final prefs = await SharedPreferences.getInstance();
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");
    var url = new Uri.http("api.ganeshpay.in", "/PAN/api/PAN/Pancard_Transaction_new"  ,{
      "amount": amnt.text

    });{


      final http.Response response   = await http.post(
          url ,
          headers:{
            "Accept":"application/json",
            "Authorization":"Bearer $token"
          }
      ).timeout(Duration(seconds: 15),onTimeout: (){
        final snakBar2 = SnackBar(content:Text(getTranslated(context,"Data Not Found"))

        );
        ScaffoldMessenger.of(context).showSnackBar(snakBar2);
      });



      print(response);
      if(response.statusCode==200){

        var data = json.decode(response.body);
    var     sts = data["Response"];
        print(data);
        if(sts=="Success"){
          Fluttertoast.showToast(
              msg: "Success",
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.green.shade400,
              textColor: Colors.white,
              fontSize: 16.0
          );
        }else {
          Fluttertoast.showToast(
              msg: "$sts",
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.blue.shade400 ,
              textColor: Colors.white,
              fontSize: 16.0
          );
        }
      }else{
        Fluttertoast.showToast(
            msg: "Something went wrong !!!",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.TOP,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );
      }

    }

    @override
    void initState() {
      super.initState();

    };
    }
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: PrimaryColor,
            centerTitle: true,
            title: Text("Pan Card Purchase "),
          ),
          backgroundColor: IconPrimaryWhite,
          body: Container(
            height: 400,
            child: Column(
              children: [
                SizedBox(height: 30,),
                Image.asset("assets/pngImages/pancard.png",height: 80,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                     // border:Border.all()
                    ),
                    child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                             Text(getTranslated(context, "PSA ID"),style: TextStyle(
                          fontSize: 20,
                          color: PrimaryColor,

                        ),),

                        loader==false?   JumpingDots(
                          color: Colors.green,
                          radius: 10,
                          numberOfDots: 3,
                          // animationDuration = Duration(milliseconds: 200),
                        ):Text("${widget.psaid}",style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green
                        ),)
                      ],

                    ),
                  ),
                ),
                SizedBox(height: 10,),

                Expanded(
                  flex: 3,
                  child: InputTextField(
                    controller: amnt,
                    keyBordType: TextInputType.number,
                    label: getTranslated(context, 'Enter Amount'),
                    hint:getTranslated(context, 'Enter Amount'),
                    onChange: (String val) {
                      if (val.length > 0) {
                        setState(() {

                        });
                      }
                    },
                    obscureText: false,
                    labelStyle: TextStyle(color: PrimaryColor),
                  ),
                ),


                Row(
                  children: [
                    Expanded(
                        child: MainButton(
                          color: SecondaryColor,
                          onPressed: () {
                            panamount();
                          },
                          btnText: "Purchase",
                        )
                    )
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
