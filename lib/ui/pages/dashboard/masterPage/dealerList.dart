import 'package:flutter/material.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/dashboard/delerpages/retailerList.dart';
import 'package:url_launcher/url_launcher.dart';


class DealerList extends StatefulWidget {
  const DealerList({Key key}) : super(key: key);

  @override
  _DealerListState createState() => _DealerListState();
}

class _DealerListState extends State<DealerList> {

  _sendingMails() async {
    const url = 'mailto:feedback@geeksforgeeks.org';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  _sendingSMS() async {
    const url = 'sms:9887990750';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),

      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Container(
              color: Colors.white.withOpacity(0.1),
              padding: EdgeInsets.only(top:6,left: 10, right: 10),
              child:TextField(
                onChanged: (value) {
                  setState(() {

                  });
                },
                decoration: InputDecoration(
                  labelText: "Search",
                  hintText: "Search",
                  labelStyle: TextStyle(color: PrimaryColor),
                  contentPadding: EdgeInsets.only(left: 25),
                  suffixIcon:Icon(Icons.search,color: PrimaryColor,) ,
                  border: OutlineInputBorder(
                      gapPadding: 1,
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(width: 1)
                  ),
                  enabledBorder: OutlineInputBorder(
                      gapPadding: 1,
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(width: 1)
                  ),
                  focusedBorder:  OutlineInputBorder(
                      gapPadding: 1,
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(width: 1)
                  ),
                ),
              ),
            ),
            ListView.builder(
                shrinkWrap: true,
                controller: tabScroll,
                itemCount: 10,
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
                            padding: EdgeInsets.all(6),

                            child: Column(
                              children: [

                                Row(

                                  children: <Widget>[

                                    Container(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            transform: Matrix4.translationValues(0.0, -5.0, 0.0),
                                            margin: EdgeInsets.only(left: 0, top:0, right: 0, bottom:0),
                                            width: 42,
                                            height: 42,
                                            child: Container(
                                              width: 30,
                                              height: 30,
                                              child: Stack(
                                                fit: StackFit.loose,
                                                alignment: Alignment.center,
                                                children: [
                                                  ConstrainedBox(
                                                      constraints:
                                                      BoxConstraints.tightFor(
                                                        width: 42,
                                                        height: 42,
                                                      ),
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            image: DecorationImage(
                                                              image: AssetImage(
                                                                "assets/SL3.png",
                                                              ),
                                                              fit: BoxFit.cover,
                                                            ),
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                            border: Border.all(
                                                                width: 1,
                                                                color:
                                                                Colors.green)),
                                                      )),
                                                  Positioned(
                                                    top: 2,
                                                    right: 1,
                                                    child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(100),
                                                          ),
                                                          color: Colors.white,
                                                        ),
                                                        child: Icon(
                                                          Icons.check_circle,
                                                          color: Colors.green,
                                                          size: 10,
                                                        )),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                        ],
                                      ),
                                    ),

                                    Column(
                                      children: [

                                        Container(
                                          margin: EdgeInsets.only(left: 5, top:0, right: 0, bottom:0),
                                          alignment: Alignment.center,
                                          width: 257,
                                          height: 40,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(50),
                                              border: Border.all(
                                                  width: 1,
                                                  color:Colors.green)
                                          ),

                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(

                                              'Aasha Digital India',
                                              style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,),
                                            ),
                                          ),

                                        ),
                                        Container(
                                          transform: Matrix4.translationValues(0.0, -45.0, 0.0),
                                          alignment: Alignment.center,
                                          width: 80,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(50),
                                              border: Border.all(
                                                  width: 1,
                                                  color:Colors.white),
                                              color: Colors.green
                                          ),
                                          child: Text('Firm Name',style: TextStyle(fontSize: 8,color: Colors.white),),
                                        ),
                                      ],
                                    ),


                                  ],
                                ),

                                Container(
                                  transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                                  padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: PrimaryColor.withOpacity(0.06),
                                      )
                                  ),

                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 0.0),

                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [

                                        Expanded(
                                          child: Container(
                                            padding:
                                            EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Main Wallet',
                                                  style: TextStyle(fontSize: 8),
                                                ),
                                                Text(
                                                  '0.0',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold),
                                                ),

                                              ],
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          child: Container(
                                            padding:
                                            EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                            decoration: BoxDecoration(
                                              color: PrimaryColor.withOpacity(0.06),
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Pos Wallet',
                                                  style: TextStyle(fontSize: 8),
                                                ),
                                                Text(
                                                  '0.0',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold),
                                                  textAlign: TextAlign.left,
                                                ),

                                              ],
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          child: Container(
                                            padding:
                                            EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                            decoration: BoxDecoration(
                                                color: Colors.white
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Hold Amount',
                                                  style: TextStyle(fontSize: 8),
                                                ),
                                                Text(
                                                  '0.0',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold),
                                                  textAlign: TextAlign.right,
                                                ),

                                              ],
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          child: Container(
                                            padding:
                                            EdgeInsets.only(left: 0, right: 0, top: 2, bottom: 0),
                                            decoration: BoxDecoration(
                                              color: PrimaryColor.withOpacity(0.06),
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Outstanding',
                                                  style: TextStyle(fontSize: 8),
                                                ),
                                                Text(
                                                  '0.0',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Text(
                                        'Distributor Name',
                                        style: TextStyle(fontSize: 16),
                                      ),


                                      Text(
                                        'Name',
                                        style: TextStyle(fontSize: 16),
                                        textAlign: TextAlign.end,
                                      ),

                                    ],
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(top:4),
                                  height: 1,
                                  color: PrimaryColor.withOpacity(0.1),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Text(
                                        'Registered Mobile',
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

                                Container(
                                  margin: EdgeInsets.only(top: 4),
                                  height: 1,
                                  color: PrimaryColor.withOpacity(0.1),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Text(
                                        'Aadhar No',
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

                                Container(
                                  margin: EdgeInsets.only(top: 4),
                                  height: 1,
                                  color: PrimaryColor.withOpacity(0.1),
                                ),

                                Container(
                                  height: 24,
                                  /*transform: Matrix4.translationValues(0.0, -2.0, 0.0),*/
                                  child: Row(

                                    children: [
                                      Expanded(
                                        child: GestureDetector(

                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Row(
                                              children: [

                                                Padding(
                                                  padding: const EdgeInsets.only(right: 0.0),
                                                  child: Column(
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: 3.0),
                                                        child: Visibility(
                                                          child: Text(
                                                            'Retailers',
                                                            style: TextStyle(fontSize: 16),
                                                          ),
                                                        ),
                                                      ),

                                                      /*Visibility(
                                                      visible: isVisible,
                                                      child: Text('Show Less',
                                                        style: TextStyle(fontSize: 16),),
                                                    )*/

                                                    ],
                                                  ),
                                                ),


                                                Container(
                                                  transform: Matrix4.translationValues(-7.0, -9.0, 0.0),
                                                  child: IconButton(

                                                    icon: Icon(
                                                      Icons.keyboard_arrow_down,
                                                      size: 29.0,
                                                      color: SecondaryColor,
                                                    ),
                                                    color: SecondaryColor,

                                                    splashColor: Colors.purple, onPressed: () {  },

                                                  ),

                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                      ),

                                      Expanded(
                                        child: Container(
                                          transform: Matrix4.translationValues(0.0, -4.0, 0.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [

                                              Expanded(
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.add_comment,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: _sendingSMS,
                                                ),
                                              ),

                                              Expanded(
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.add_call,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: () {},
                                                ),
                                              ),

                                              Expanded(
                                                child: IconButton(

                                                  icon: Icon(
                                                    Icons.maps_ugc,

                                                  ),
                                                  iconSize: 24,
                                                  color: Colors.green,
                                                  splashColor: Colors.green,
                                                  onPressed: () {},
                                                ),
                                              ),


                                              Expanded(
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.attach_email,
                                                  ),
                                                  iconSize: 24,
                                                  color: PrimaryColor,
                                                  splashColor: Colors.purple,
                                                  onPressed: _sendingMails,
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
                            ),
                          ),

                        ),
                        onTap: (){
                          /*Navigator.push(context, MaterialPageRoute(builder: (context) =>RetailerDetail()));*/
                        },
                      ),

                      Container(
                        child: ListView.builder(
                            shrinkWrap: true,
                            controller: tabScroll,
                            itemCount: 6,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  ListTile(
                                    visualDensity: VisualDensity(horizontal: 0, vertical: -4),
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
                                      EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 0),
                                      padding: EdgeInsets.all(1.0),

                                      child: Column(
                                        children: [


                                          Container(
                                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: PrimaryColor.withOpacity(0.06),
                                                )
                                            ),

                                            child: Padding(
                                              padding: const EdgeInsets.only(top: 0.0),

                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [

                                                  Container(
                                                    padding:
                                                    EdgeInsets.only(left: 2, right: 2, top: 2, bottom: 2),
                                                    decoration: BoxDecoration(
                                                    ),
                                                    alignment: Alignment.centerLeft,
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          'retailer name',
                                                          style: TextStyle(fontSize: 8),
                                                          textAlign: TextAlign.left,
                                                        ),
                                                        Text(
                                                          'asha digital india',
                                                          style: TextStyle(
                                                              fontWeight: FontWeight.bold,fontSize: 14),
                                                        ),

                                                      ],
                                                    ),
                                                  ),

                                                  Expanded(
                                                    child: Container(
                                                      padding:
                                                      EdgeInsets.only(left: 2, right: 2, top: 2, bottom: 2),
                                                      decoration: BoxDecoration(
                                                      ),
                                                      alignment: Alignment.center,
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            'Pos Wallet',
                                                            style: TextStyle(fontSize: 8),
                                                          ),
                                                          Text(
                                                            '0.0',
                                                            style: TextStyle(
                                                                fontWeight: FontWeight.bold,fontSize: 14),
                                                            textAlign: TextAlign.left,
                                                          ),

                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  Container(
                                                    width: 70,
                                                    child: Expanded(
                                                      child: Container(
                                                        padding:
                                                        EdgeInsets.only(left: 2, right: 2, top: 2, bottom: 2),
                                                        decoration: BoxDecoration(
                                                        ),
                                                        alignment: Alignment.centerRight,
                                                        child: Column(
                                                          children: [

                                                            Text(
                                                              'Main Wallet',
                                                              style: TextStyle(fontSize: 8),
                                                            ),

                                                            Text(
                                                              '0.0',
                                                              style: TextStyle(
                                                                  fontWeight: FontWeight.bold,fontSize: 14),
                                                              textAlign: TextAlign.right,
                                                            ),

                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                ],
                                              ),
                                            ),
                                          ),

                                        ],
                                      ),

                                    ),
                                    onTap: (){
                                      /*Navigator.push(context, MaterialPageRoute(builder: (context) =>RetailerDetail()));*/
                                    },
                                  ),

                                ],

                              );

                            }),

                      )

                    ],

                  );

                }),
          ],
        ),
      ),
    );
  }
}
