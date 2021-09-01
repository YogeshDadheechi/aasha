import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:myapp/CommanWidget/dialogBox.dart';
import 'package:myapp/ThemeColor/Color.dart';
import 'package:myapp/ui/pages/BluetoothDeviceListEntry.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/MicroAtm/CheckbalancePage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/MicroAtm/MicroatmmainPage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/MicroAtm/cashatposmainpage.dart';
import 'package:myapp/ui/pages/dashboard/bottomNavigationPage/topTabView/topTabBarPages/tabIconPages/financialServicesPages/MicroAtm/purchasemainpage.dart';
import 'package:myapp/ui/pages/dashboard/dashboard.dart';


class bluetooth extends StatefulWidget {
  bluetooth({Key key, this.deviceid, this.pagenamee}) : super(key: key);
  final String deviceid,pagenamee;
  @override
  _bluetoothState createState() => _bluetoothState();
}

class _bluetoothState extends State<bluetooth> {


  String address ;

  @override
  void initState() {
    super.initState();
    startDiscovery();

  }



  var concatenate = StringBuffer();

  List<BluetoothDiscoveryResult> results = List<BluetoothDiscoveryResult>();


  List bluelist = [];

  void startDiscovery() {
    try {
      var streamSubscription = FlutterBluetoothSerial.instance.startDiscovery().listen((r) {

        print(r.device.name);

        if(r.device.name.contains("VM30")){

          results.add(r);

        }




        if (r.device.isBonded) {

          if(widget.pagenamee == "microatm"){
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => MatmMainPage(),
                transitionDuration: Duration(seconds: 0),
              ),);

          }else if(widget.pagenamee == "cashpos"){
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => CashatposPage(),
                transitionDuration: Duration(seconds: 0),
              ),);

          }else if(widget.pagenamee == "purchase"){
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => Purchasemainpage(),
                transitionDuration: Duration(seconds: 0),
              ),);


          }else if(widget.pagenamee == "checkbalnce"){
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => CheckbalancePage(),
                transitionDuration: Duration(seconds: 0),
              ),);


          }

        } else {
          print('Bonding with ${r.device.address}...');

        }




        setState(() {
          bluelist = results;
        });


      });
      streamSubscription.onDone(() {
      });

    }catch(e){

      print(e);
    }


  }



  void connectdevice(String address)async{
    try {
      BluetoothConnection connection = await BluetoothConnection.toAddress(address);
      print('Connected to the device');

      connection.input.listen((Uint8List data) {
        print('Data incoming: ${ascii.decode(data)}');
        connection.output.add(data); // Sending data

        if (ascii.decode(data).contains('!')) {
          connection.finish(); // Closing connection
          print('Disconnecting by local host');
        }
      }).onDone(() {
        print('Disconnected by remote request');
      });
    }
    catch (exception) {
      print('Cannot connect, exception occured');
    }
  }

  ScrollController _listScroll = ScrollController();



  @override
  Widget build(BuildContext context) {
    setState(() {
      startDiscovery();
    });

    final snackBar = SnackBar(
      content: Text(getTranslated(context, 'Device Not Connected Please try Again'),style: TextStyle(color: Colors.yellowAccent),),
    );

    return Material(
      child: SafeArea(
        child: Scaffold(
            backgroundColor: TextColor,
            body: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 15,bottom: 10,),
                  decoration: BoxDecoration(
                    color:PrimaryColor.withOpacity(0.8),),
                  child:Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 0),
                            child: IconButton(
                              onPressed:(){
                                Navigator.pushReplacement(
                                  context,
                                  PageRouteBuilder(
                                    pageBuilder: (context, animation1, animation2) => Dashboard(),
                                    transitionDuration: Duration(seconds: 0),
                                  ),);
                              },
                              icon: Icon(Icons.arrow_back,color: SecondaryColor,),

                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            margin: EdgeInsets.only(left: 15),
                            child: Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 1,
                                        color: TextColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                        const Radius.circular(100),
                                      ),
                                      color: TextColor
                                  ),
                                  child: Icon(Icons.bluetooth,size: 50,),
                                ),
                                Container(
                                    alignment: Alignment.centerLeft,
                                    margin: EdgeInsets.only(top: 10, left: 10, right: 10,bottom: 5),
                                    padding: EdgeInsets.only(top: 10,bottom: 10,right: 10,left: 10),
                                    decoration: BoxDecoration(
                                      border: Border.all(width: 1,color: PrimaryColor),
                                      borderRadius: BorderRadius.circular(50),
                                      color: PrimaryColor,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(getTranslated(context, 'Device Number'),style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: TextColor),),
                                        Text(" :  " + widget.deviceid,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: TextColor),),
                                      ],
                                    )
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                results.length == 0 ? Column(
                  children: [
                    Center(
                      child: Text(getTranslated(context, 'Your M-ATM device is currently not found'),style: TextStyle(
                          fontWeight: FontWeight.bold,color: SecondaryColor,fontSize: 18
                      ),),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 10,right: 10),
                      alignment: Alignment.centerLeft,
                      child: Text(getTranslated(context, '1 Check'),),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 10,right: 10),
                      alignment: Alignment.centerLeft,
                      child: Text(getTranslated(context, '2 Check'),),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 10,right: 10),
                      alignment: Alignment.centerLeft,
                      child: Text(getTranslated(context, '3 Check'),),
                    ),
                  ],
                ):Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 10,right: 10),
                      child: Text(getTranslated(context, '4 Check'),style: TextStyle(fontWeight: FontWeight.bold),textAlign: TextAlign.justify,),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      child: ListView.builder(
                        shrinkWrap: true,
                        controller:_listScroll ,
                        itemCount: results.length,
                        itemBuilder: (BuildContext context, index) {
                          BluetoothDiscoveryResult result = results[index];
                          return Container(
                            height: 50,
                            margin: EdgeInsets.only(top: 0,bottom: 0,left: 10,right: 10),
                            decoration: BoxDecoration(
                                border: Border(top: BorderSide(color: PrimaryColor.withOpacity(0.1),width: 1,))
                            ),
                            child: BluetoothDeviceListEntry(
                              device: result.device,
                              onTap: () async{
                                try {
                                  bool bonded = false;
                                  if (result.device.isBonded) {
                                    print('Unbonding from ${result.device.address}...');
                                    await FlutterBluetoothSerial.instance.removeDeviceBondWithAddress(result.device.address);
                                    print('Unbonding from ${result.device.address} has succed');
                                  } else {
                                    print('Bonding with ${result.device.address}...');
                                    bonded = await FlutterBluetoothSerial.instance.bondDeviceAtAddress(result.device.address);
                                    print('Bonding with ${result.device.address} has ${bonded ? 'succed' : 'failed'}.');
                                  }
                                  setState(() {
                                    results[results.indexOf(result)] = BluetoothDiscoveryResult(
                                        device: BluetoothDevice(
                                          name: result.device.name ?? '',
                                          address: result.device.address,
                                          type: result.device.type,
                                          bondState: bonded ?
                                          BluetoothBondState.bonded :
                                          BluetoothBondState.none,
                                        ),
                                        rssi: result.rssi);
                                    if(bonded == true){

                                      if(widget.pagenamee == "microatm"){

                                        Navigator.push(context, MaterialPageRoute(builder: (context) => MatmMainPage()));

                                      }else if(widget.pagenamee == "cashpos"){

                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => CashatposPage()));

                                      }else if(widget.pagenamee == "purchase"){

                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => Purchasemainpage()));

                                      }else if(widget.pagenamee == "checkbalnce"){

                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => CheckbalancePage()));

                                      }

                                    }else{
                                      ScaffoldMessenger.of(context).showSnackBar(snackBar);

                                    }
                                  });


                                } catch (ex) {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: Text(getTranslated(context, 'Error occured while bonding')),
                                        content: Text("${ex.toString()}"),
                                        actions: <Widget>[
                                          new FlatButton(
                                            child: new Text(getTranslated(context, 'Close')),
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),

                    ),
                  ],
                )
              ],
            )
        ),
      ),
    );
  }
}




