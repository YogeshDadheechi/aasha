import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

class MasterRechargeHistory extends StatefulWidget {
  const MasterRechargeHistory({Key key}) : super(key: key);

  @override
  _MasterRechargeHistoryState createState() => _MasterRechargeHistoryState();
}
List<String> options = <String>['Distributor', 'Two', 'Free', 'Four'];

String dropdownValue = 'Distributor';
int selectedIndex = 0;
class _MasterRechargeHistoryState extends State<MasterRechargeHistory> {

  bool firstTap = true;
  bool secondTap = false;

  void changeLay(int number) {
    if (number == 1) {
      setState(() {
        firstTap = true;
        secondTap = false;
        selectedIndex = 0;
      });
    } else if (number == 2) {
      setState(() {
        secondTap = true;
        firstTap = false;
        selectedIndex = 1;
      });
    }
  }

  TextStyle tabTextStyle= TextStyle(fontSize: 14,color: Colors.white);
  TextStyle tabTextStyle2= TextStyle(fontSize: 14,color: Colors.white);

  int page = 1;
  List<String> items = ['item 1', 'item 2', ];
  bool isLoading = false;

  Future _loadData() async {
    // perform fetching data delay
    await new Future.delayed(new Duration(seconds: 2));

    print("load more");
    // update data and loading status
    setState(() {
      items.addAll( ['item 1']);
      print('items: '+ items.toString());
      isLoading = false;
    });
  }

  ScrollController listScroll = ScrollController();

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
                                      Row(
                                        children: [
                                          Container(

                                            margin: EdgeInsets.only(left: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [

                                                Text(
                                                  "6/15/2021",
                                                  style: TextStyle(
                                                      fontSize: 10, color: Colors.white),

                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(

                                            margin: EdgeInsets.only(left: 10,right: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [

                                                Text(
                                                  "TO",
                                                  style: TextStyle(
                                                      fontSize: 10, color: Colors.white),

                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(

                                            margin: EdgeInsets.only(left: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [

                                                Text(
                                                  "6/15/2021",
                                                  style: TextStyle(
                                                      fontSize: 10, color: Colors.white),

                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),



                                    ],
                                  ),

                                ],
                              ),
                              Container(
                                        transform: Matrix4.translationValues(0.0, -10.0, 0.0),
                                        child: Container(
                                          height: 40,
                                          margin: EdgeInsets.only(top: 0, left: 10, right: 10,bottom: 0),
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
                                      ),



                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:firstTap ? PrimaryColor: PrimaryColor,
                                        ),
                                        borderRadius: BorderRadius.all(Radius.circular(0)),
                                        color: secondTap ? PrimaryColor.withOpacity(0.8) : PrimaryColor.withOpacity(0.9),
                                      ),
                                      child: FlatButton(
                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                        padding: EdgeInsets.all(0),
                                        onPressed: () {
                                          changeLay(1);
                                        },
                                        child:firstTap ? Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.check_circle,size: 16,color: Colors.white,),
                                            SizedBox(width: 2,),
                                            Text(
                                              "All".toUpperCase(),
                                              style: tabTextStyle2,
                                            ),
                                          ],
                                        ):Text(
                                          "All".toUpperCase(),
                                          style: tabTextStyle,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 0,),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:secondTap ? PrimaryColor: PrimaryColor,
                                        ),
                                        borderRadius: BorderRadius.all(Radius.circular(0)),
                                        color:firstTap ? PrimaryColor.withOpacity(0.8): PrimaryColor.withOpacity(0.9),
                                      ),
                                      child: FlatButton(
                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                        padding: EdgeInsets.all(0),
                                        onPressed: () {
                                          changeLay(2);
                                        },
                                        child:secondTap ? Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.check_circle,size: 16,color: Colors.white,),
                                            SizedBox(width: 2,),
                                            Text(
                                              "Success".toUpperCase(),
                                              style: tabTextStyle2,
                                            ),
                                          ],
                                        ): Text("Success".toUpperCase(),
                                          style: tabTextStyle,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 0,),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:secondTap ? PrimaryColor: PrimaryColor,
                                        ),
                                        borderRadius: BorderRadius.all(Radius.circular(0)),
                                        color:firstTap ? PrimaryColor.withOpacity(0.8): PrimaryColor.withOpacity(0.9),
                                      ),
                                      child: FlatButton(
                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                        padding: EdgeInsets.all(0),
                                        onPressed: () {
                                          changeLay(2);
                                        },
                                        child:secondTap ? Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.check_circle,size: 16,color: Colors.white,),
                                            SizedBox(width: 2,),
                                            Text(
                                              "Failed".toUpperCase(),
                                              style: tabTextStyle2,
                                            ),
                                          ],
                                        ): Text("Failed".toUpperCase(),
                                          style: tabTextStyle,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 0,),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:secondTap ? PrimaryColor: PrimaryColor,
                                        ),
                                        borderRadius: BorderRadius.all(Radius.circular(0)),
                                        color:firstTap ? PrimaryColor.withOpacity(0.8): PrimaryColor.withOpacity(0.9),
                                      ),
                                      child: FlatButton(
                                        shape:RoundedRectangleBorder(borderRadius: new BorderRadius.circular(30.0)),
                                        padding: EdgeInsets.all(0),
                                        onPressed: () {
                                          changeLay(2);
                                        },
                                        child:secondTap ? Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.check_circle,size: 16,color: Colors.white,),
                                            SizedBox(width: 2,),
                                            Text(
                                              "Pending".toUpperCase(),
                                              style: tabTextStyle2,
                                            ),
                                          ],
                                        ): Text("Pending".toUpperCase(),
                                          style: tabTextStyle,
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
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
              child: Expanded(
                child: Container(
                  alignment: Alignment.center,
                  color: Colors.white,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (ScrollNotification scrollInfo) {
                      if (!isLoading && scrollInfo.metrics.pixels ==
                          scrollInfo.metrics.maxScrollExtent) {
                        _loadData();
                        setState(() {
                          isLoading = true;
                        });
                      }
                    },
                    child: ListView.builder(
                        controller: listScroll,
                        shrinkWrap: true,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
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
                                                                  "Consumer Number",
                                                                  softWrap: true,
                                                                  style: TextStyle(fontSize: 12),
                                                                  textAlign: TextAlign.left,
                                                                ),
                                                                SizedBox(height: 1,),
                                                                Text(
                                                                  '${items[index]}',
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
                                                        Text("Amount".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                        SizedBox(height: 1,),
                                                        Text('100',style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.right,)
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
                                                  'Operator Info',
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
                                                  'Request ID',
                                                  style: TextStyle(fontSize: 16),
                                                ),


                                                Text(
                                                  '123456789',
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
                                                  'Date',
                                                  style: TextStyle(fontSize: 16),
                                                ),


                                                Text(
                                                  '6/26/2021 11:34:17 AM',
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
                ),
              ),
            ),

          ),

        ),
      ),
    );
  }
}
