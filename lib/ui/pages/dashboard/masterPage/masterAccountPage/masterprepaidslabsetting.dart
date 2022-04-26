import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';


class MasterPrepaidSlabSetting extends StatefulWidget {
  const MasterPrepaidSlabSetting({Key key}) : super(key: key);

  @override
  _MasterPrepaidSlabSettingState createState() => _MasterPrepaidSlabSettingState();
}

class _MasterPrepaidSlabSettingState extends State<MasterPrepaidSlabSetting> {
  ScrollController listScroll = ScrollController();
  bool prepaidtrue = true;
  List operatorInfoList = [];

  bool abc = true;
  @override
  Widget build(BuildContext context) {
    return SimpleAppBarWidget(
      title: Align(
          alignment:  Alignment(-.4, 0),
          child: Text(getTranslated(context, 'Operator Commission'),style: TextStyle(color: TextColor),textAlign: TextAlign.center,)),
      body: SingleChildScrollView(
        child: Column(children: [
          SingleChildScrollView(
            child: Container(
              child: Container(
                color: TextColor,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(child: Container(
                            margin: EdgeInsets.only(right: 5),
                            child: FlatButton(
                                color: abc == true ? PrimaryColor.withOpacity(0.8): Colors.transparent ,
                                shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor.withOpacity(0.8), width: 1, style: BorderStyle.solid),
                                  borderRadius: new BorderRadius.circular(50),),
                                onPressed: (){
                                  setState(() {
                                    abc = true;
                                  });
                                },
                                child: /*Icon(Icons.home,color: TextColor,),*/
                                Text("Common Slab",style: TextStyle(color: abc == true ? Colors.white: PrimaryColor.withOpacity(0.8),fontSize: 14),)
                            ),
                          ),),
                          Expanded(child: Container(
                            child: FlatButton(
                                color: abc == true ? Colors.transparent: PrimaryColor.withOpacity(0.8),
                                  shape:RoundedRectangleBorder(side: BorderSide(color: PrimaryColor.withOpacity(0.8), width: 1, style: BorderStyle.solid),
                                  borderRadius: new BorderRadius.circular(50),),
                                  onPressed: (){
                                    setState(() {
                                      abc = false;
                                    });
                                },
                                child: /*Icon(Icons.home,color: TextColor,),*/
                                Text("Distributor Slab",style: TextStyle(color: abc == true ? PrimaryColor.withOpacity(0.8): Colors.white,fontSize: 14),)
                            ),
                          ),),

                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 0,right: 0),
                      child:Column(
                        children: [
                          Container(
                            padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                            decoration: BoxDecoration(
                              color: PrimaryColor.withOpacity(0.8),
                              border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                  right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.only(right: 0,left: 7),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                          width: 130,
                                          padding: EdgeInsets.only(top: 10,bottom: 10,),
                                          alignment: Alignment.center,
                                          child: Text(getTranslated(context, 'Operator Name') ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.center,)),
                                      Expanded(
                                          child: Container(
                                              decoration: BoxDecoration(
                                                border: Border(
                                                    left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                              ),
                                              alignment: Alignment.center,
                                              child: Column(
                                                children: [
                                                  Container(
                                                      padding: EdgeInsets.only(top:5,bottom:5,left: 5,right: 5),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                        children: [
                                                          Text("Distributor %",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: TextColor),textAlign: TextAlign.right,),
                                                          Container(
                                                            height: 20,
                                                            width: 45,
                                                            child: FlatButton(
                                                              color: SecondaryColor,
                                                              shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(0.3),),
                                                              padding: EdgeInsets.all(0),
                                                              onPressed: () {
                                                                setState(() {
                                                                });
                                                              },
                                                              child:Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                children: [
                                                                  Text("Edit",style: TextStyle(fontSize: 12,color: TextColor),),
                                                                  Icon(Icons.edit_outlined,size: 13,color: Colors.white,)
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )),
                                                  Container(
                                                    height: 1,
                                                    color:PrimaryColor.withOpacity(0.5),
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(right: 7),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Container(
                                                              child: Text("1 To 100",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                              decoration: BoxDecoration(
                                                                border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5)),
                                                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.5))),
                                                              ),
                                                              child: Text("101 To 200",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                              child: Text("200 & Above",style: TextStyle(color: Colors.white,fontSize: 10),textAlign: TextAlign.center,)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ))),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  color:PrimaryColor.withOpacity(0.5),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: PrimaryColor.withOpacity(0.1),width: 1),
                              boxShadow: [BoxShadow(color: PrimaryColor.withOpacity(0.08), blurRadius: .5, spreadRadius: 1, offset: Offset(.0, .0),)],
                            ),
                            padding: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 0),
                            margin: EdgeInsets.only(left: 0,right: 0,top: 0,bottom: 10),
                            child: ListView.builder(
                                controller: listScroll,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount:1,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(right: 7,left: 7),
                                        decoration: BoxDecoration(border: Border(bottom: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)))),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: 130,
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.only(top: 3,bottom: 3),
                                              decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                              ),
                                              child: Text("Airtel",
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                            ),

                                            Expanded(
                                              child: Container(
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Text("0%",
                                                          overflow: TextOverflow.ellipsis,
                                                          style: TextStyle(color: Colors.black45,fontSize: 12,fontWeight: FontWeight.bold),),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        padding: EdgeInsets.only(top: 3,bottom: 3),
                                                        decoration: BoxDecoration(
                                                          border: Border(left: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1)),
                                                              right: BorderSide(width: 1,color: PrimaryColor.withOpacity(0.1))),
                                                        ),
                                                        alignment: Alignment.center,
                                                        child: Text("0%",
                                                          overflow: TextOverflow.ellipsis,
                                                          style: TextStyle(color: PrimaryColor,fontSize: 12,fontWeight: FontWeight.bold),),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Text("0%",
                                                          overflow: TextOverflow.ellipsis,
                                                          style: TextStyle(color: Colors.black45,fontSize: 12,fontWeight: FontWeight.bold),),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }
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
        ],),
      ),
    );
  }
}
