
import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';

class DealerOperatorStatus extends StatefulWidget {
  const DealerOperatorStatus({Key key}) : super(key: key);

  @override
  _DealerOperatorStatusState createState() => _DealerOperatorStatusState();

}
final _controller = AdvancedSwitchController();
List<String> options = <String>['One', 'Two', 'Free', 'Four'];

String dropdownValue = 'One';
class _DealerOperatorStatusState extends State<DealerOperatorStatus> {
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
                                          "All Retailer Block & UnBlock Status",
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
                                margin: EdgeInsets.only(top: 0, left: 10, right: 10,bottom: 5),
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
                                                            Flexible(
                                                              flex: 1,
                                                              child: Container(
                                                                margin: EdgeInsets.only(top: 4),
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    Text(
                                                                      "Operator Name",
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
                                                        alignment: Alignment.center,
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                          children: [
                                                            Text("Type".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,),
                                                            SizedBox(height: 1,),
                                                            Text('PrePaid',style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                                          ],
                                                        ),
                                                      ),
                                                    ),

                                                    Expanded(
                                                      child: Container(
                                                        alignment: Alignment.centerRight,
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                          children: [
                                                            Text("Status".toUpperCase(),style: TextStyle(fontSize: 12),overflow: TextOverflow.ellipsis,textAlign: TextAlign.center,),
                                                            SizedBox(height: 1,),
                                                            AdvancedSwitch(
                                                              controller: _controller,
                                                              activeColor: Colors.green,
                                                              inactiveColor: Colors.red[400],
                                                              activeChild: Text('ON'),
                                                              inactiveChild: Text('OFF'),
                                                              borderRadius: BorderRadius.all(const Radius.circular(2)),
                                                              width: 70.0,
                                                              height: 20.0,
                                                              enabled: true,
                                                              disabledOpacity: 0.5,
                                                            )],
                                                        ),
                                                      ),
                                                    )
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
