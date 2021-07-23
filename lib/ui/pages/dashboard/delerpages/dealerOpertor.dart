import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

class DealerOperatorInfo extends StatefulWidget {
  const DealerOperatorInfo({Key key}) : super(key: key);

  @override
  _DealerOperatorInfoState createState() => _DealerOperatorInfoState();
}
List<String> options = <String>['One', 'Two', 'Free', 'Four'];

String dropdownValue = 'One';
class _DealerOperatorInfoState extends State<DealerOperatorInfo> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: SingleChildScrollView(
          child: StickyHeader(
            header: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    color: PrimaryColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          color: Colors.white.withOpacity(0.1),
                          padding: EdgeInsets.only(top: 5),

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [

                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(width: 40,alignment: Alignment.centerLeft,child: BackButton(color:SecondaryColor,)),

                                  Column(
                                    children: [


                                      Container(
                                        transform: Matrix4.translationValues(0.0, 0.0, 0.0),
                                        child: Text(
                                          "Operator Commission",
                                          style: TextStyle(
                                              fontSize: 18, color: Colors.white),

                                        ),
                                      ),

                                    ],
                                  ),

                                ],
                              ),

                              Container(
                                height: 45,
                                margin: EdgeInsets.only(top: 0, left: 10, right: 10,bottom: 15),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: PrimaryColor,
                                ),

                                child: DropdownButtonFormField<String>(
                                  value: dropdownValue,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    contentPadding: EdgeInsets.fromLTRB(10, 1, 1, 1),
                                  ),

                                  onChanged: (String newValue) {
                                    setState(() {
                                      dropdownValue = newValue;
                                    });
                                  },
                                  style: const TextStyle(color: PrimaryColor),
                                  selectedItemBuilder: (BuildContext context) {
                                    return options.map((String value) {
                                      return Text(
                                        dropdownValue,
                                        style: const TextStyle(color: Colors.white),
                                      );
                                    }).toList();
                                  },
                                  items: options.map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
            content: Container(
              child: SafeArea(
                child: Container(
                  child: Column(
                    children: [
                      Container(
                        height: double.maxFinite,
                        width: double.infinity,
                        alignment: Alignment.center,
                        color: Colors.white,
                        child: ListView.builder(
                            itemCount: 50,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  ListTile(
                                    title:Container(
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: PrimaryColor.withOpacity(0.08),
                                            blurRadius: .5,
                                            spreadRadius: 1,
                                            offset:
                                            Offset(.0, .0), // shadow direction: bottom right
                                          )
                                        ],
                                      ),
                                      margin:
                                      EdgeInsets.only(left: 0, right: 0, top: 6, bottom: 0),
                                      padding: EdgeInsets.all(1.0),

                                      child: Container(
                                        color:Colors.white.withOpacity(0.5),
                                        padding: EdgeInsets.all(4),

                                        child: Column(
                                          children: [

                                            Container(
                                              transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                                              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),


                                              child: Padding(
                                                padding: const EdgeInsets.only(top: 0.0),

                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Container(
                                                        margin: EdgeInsets.only(bottom: 5),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Container(
                                                              height: 37,
                                                              width: 37,
                                                              alignment: Alignment.center,

                                                              child: Icon(Icons.check_circle,color: Colors.green,size: 35,),

                                                            ),
                                                            SizedBox(
                                                              width: 8,
                                                            ),
                                                            Flexible(
                                                              flex: 1,
                                                              child: Container(
                                                                margin: EdgeInsets.only(top: 4),
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    Text(
                                                                      "Current Status",
                                                                      softWrap: true,
                                                                      style: TextStyle(fontSize: 12),
                                                                      textAlign: TextAlign.left,
                                                                    ),
                                                                    SizedBox(height: 1,),
                                                                    Text(
                                                                      'JIO PREPAID',
                                                                      overflow: TextOverflow.ellipsis,
                                                                      maxLines: 1,
                                                                      style: TextStyle(fontWeight: FontWeight.bold),
                                                                      textAlign: TextAlign.left,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),


                                                    Expanded(
                                                      child: Container(
                                                        alignment: Alignment.centerRight,
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                          children: [
                                                            Text("Type".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                            SizedBox(height: 1,),
                                                            Text('PrePaid',style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.only(top: 0.0),
                                              child: Container(
                                                color: Colors.white,
                                                padding: EdgeInsets.only(bottom: 4,top: 4,left: 2,right: 2),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [

                                                    Text(
                                                      'Blocked Time',
                                                      style: TextStyle(fontSize: 16),
                                                    ),


                                                    Text(
                                                      'Airtel',
                                                      style: TextStyle(fontSize: 16),
                                                      textAlign: TextAlign.end,
                                                    ),


                                                  ],
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.only(top: 0.0),
                                              child: Container(
                                                margin: EdgeInsets.only(top: 5),
                                                color: Colors.white,
                                                padding: EdgeInsets.only(bottom: 4,top: 4,left: 2,right: 2),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [

                                                    Text(
                                                      'Commission',
                                                      style: TextStyle(fontSize: 16),
                                                    ),


                                                    Text(
                                                      '0.50',
                                                      style: TextStyle(fontSize: 16),
                                                      textAlign: TextAlign.end,
                                                    ),


                                                  ],
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.only(top: 0.0),
                                              child: Container(
                                                margin: EdgeInsets.only(top: 5),
                                                color: Colors.white,
                                                padding: EdgeInsets.only(bottom: 4,top: 4,left: 2,right: 2),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [

                                                    Text(
                                                      'Code',
                                                      style: TextStyle(fontSize: 16),
                                                    ),


                                                    Text(
                                                      'VK',
                                                      style: TextStyle(fontSize: 16),
                                                      textAlign: TextAlign.end,
                                                    ),


                                                  ],
                                                ),
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),


                                    ),
                                    onTap: (){
                                      /*Navigator.push(context, MaterialPageRoute(builder: (context) =>RetailerDetail()));*/
                                    },
                                  ),

                                ],

                              );

                            }),
                      ),


                    ],
                  ),
                ),
              ),
            ),
          ),

        ),
      ),
    );
  }
}
