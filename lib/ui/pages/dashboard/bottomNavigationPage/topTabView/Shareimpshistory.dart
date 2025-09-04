// ignore_for_file: public_member_api_docs
//@dart=2.9
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart';
import 'package:myapp/ui/pages/Languages/localization/language_constants.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;



class PrintImpsdata extends StatefulWidget {
  const PrintImpsdata({Key key, this.Number, this.amount, this.status, this.bnkname, this.txntype, this.trnsid, this.date, this.accno, this.ifsc, this.Rempre, this.Rempost, this.Remname, this.Charge, this.firm, this.email, this.mobile}) : super(key: key);
  final String Number;
  final String amount;
  final String status;
  final String bnkname;
  final String txntype;
  final String trnsid;
  final String date;
  final String accno;
  final String ifsc;
  final String Rempre;
  final String Rempost;
  final String Remname;
  final String Charge;
  final String firm;
  final String email;
  final String mobile;



  @override
  _PrintImpsdataState createState() => _PrintImpsdataState();
}

class _PrintImpsdataState extends State<PrintImpsdata> {

  @override
  void initState(){
    super.initState();
    slipStatus();
  }

  String impsConvience, impsEmail,impsMobile,impsCustomer,impsWeb;
  String admincustomer, adminweb;
  bool isConvience = true;
  bool isMobile = true;
  bool isEmail = true;
  bool isCustomer = true;
  bool isWeb = true;

  Future<void> slipStatus ()async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: "accessToken");

    var url =  Uri.http("api.ganeshpay.in", "Common/api/data/HideShowrechargeSlip");
    final Response response = await http.get(url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },).timeout(Duration(seconds: 15), onTimeout: (){
      setState(() {
        final snackBar2 = SnackBar(
          backgroundColor: Colors.greenAccent,
          content: Text(getTranslated(context, 'Data Not Found'),style: TextStyle(color: Colors.black),textAlign: TextAlign.center),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar2);

      });
    });

    print(response);

    if(response.statusCode == 200){
      var data =   json.decode(response.body);
      var nicklist = data["Hide_showslip_Slip"];
      var adminlist = data["adminlist"];
      impsConvience = nicklist[0]["status"].toString();
      impsMobile = nicklist[1]["status"].toString();
      impsEmail = nicklist[2]["status"].toString();
      impsCustomer = nicklist[3]["status"].toString();
      impsWeb = nicklist[4]["status"].toString();
      adminweb = adminlist[0]["WebsiteUrl"].toString();
      admincustomer = adminlist[0]["mobile1"].toString();

      if(impsConvience == "Y"){
        setState(() {
          isConvience = false;
        });
      }else if(impsEmail == "Y"){
        setState(() {
          isEmail = false;
        });
      }else if (impsMobile == "Y"){
        setState(() {
          isMobile = false;
        });
      }else if(impsCustomer == "Y"){
        setState(() {
          isCustomer = false;
        });
      } else if (impsWeb == "Y"){
        setState(() {
          isWeb = false;
        });
      }else{

      }

    }


  }





  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Transaction Detail")),
        body: Container(
          child: PdfPreview(
            canChangePageFormat: true,
            build: (format) => _generatePdf(format),
          ),
        )
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    var img = await imageFromAssetBundle('assets/aashalogo.png');

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        build: (context) {
          return pw.Column(
            children: [

              pw.SizedBox(
                height: 60,
                width: 60,
                child: pw.Image(img),
              ),

              pw.Text("Ganesh Pay",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 18,fontStyle: pw.FontStyle.italic)),

              pw.SizedBox(
                  height: 2
              ),

              pw.Container(
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [

                        pw.Center(
                            child: pw.Container(
                                child: pw.Text("IMPS History",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 30))
                            )
                        ),
                        pw.SizedBox(
                            height: 5
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Sender Number : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.Number,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 5
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Bank Name : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.bnkname,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),

                        pw.SizedBox(
                            height: 5
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Acc No.: ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.accno,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 5
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("IFSC Code : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.ifsc,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),

                        pw.SizedBox(
                            height: 5
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child:  pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Status : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.status,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child:  pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Transaction Amount : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.amount,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),

                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Row(
                            children:[
                              if(isConvience)
                                pw.Expanded(
                                  child: pw.Container(
                                    padding: pw.EdgeInsets.all(5),
                                    decoration: pw.BoxDecoration(
                                        border: pw.Border.all(
                                            width: 2
                                        )
                                    ),
                                    child:  pw.Row(
                                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                        children: [
                                          pw.Text("Convience Fee: ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                          pw.Text(widget.Charge,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                        ]
                                    ),
                                  ),
                                )
                            ]
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Text("Transaction Id : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.trnsid,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child:  pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [

                                pw.Text("Transaction Time : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                pw.Text(widget.date,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child:  pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.center,
                              children: [

                                pw.Text("Retail Partner Information  : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(
                                  width: 2
                              )
                          ),
                          child:  pw.Column(
                              children: [
                                pw.Row(
                                    mainAxisAlignment: pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text("Firm Name : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                      pw.Text(widget.firm,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                    ]
                                ),
                                pw.Row(
                                    children: [
                                      if(isEmail)
                                        pw.Expanded(
                                            child: pw.Container(
                                              child: pw.Row(
                                                  mainAxisAlignment: pw.MainAxisAlignment.start,
                                                  children: [
                                                    pw.Text("Email : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                                    pw.Text(widget.email,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                                  ]
                                              ),
                                            )
                                        )
                                    ]
                                ),
                                pw.Row(
                                    children: [
                                      if(isMobile)
                                        pw.Expanded(
                                            child:  pw.Container(
                                                child: pw.Row(
                                                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      pw.Text("Mobile No. : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                                      pw.Text(widget.mobile,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                                    ]
                                                )
                                            )
                                        )
                                    ]
                                )

                              ]
                          ),
                        ),
                        pw.SizedBox(
                            height: 3
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.all(5),
                          child:  pw.Column(
                              children: [
                                pw.Row(
                                    children: [
                                      if(isCustomer)
                                        pw.Row(
                                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                            children: [
                                              pw.Text("Customer care : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                              pw.Text(admincustomer.toString(),style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                            ]
                                        ),
                                    ]
                                ),
                                pw.Row(
                                    children: [
                                      if(isWeb)
                                        pw.Row(
                                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                            children: [
                                              pw.Text("Website : ",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                              pw.Text(adminweb,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 20)),
                                            ]
                                        ),
                                    ]
                                )


                              ]
                          ),
                        ),


                      ]
                  )

              )

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
