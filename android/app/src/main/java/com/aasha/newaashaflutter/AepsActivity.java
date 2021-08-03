/*
package com.aasha.newaashaflutter;

import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.os.Bundle;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import io.flutter.embedding.android.FlutterActivity;

public class AepsActivity extends FlutterActivity {
    String merchantTransactionId, PidDatatype, Piddata, ci, dc, dpID, errCode, errInfo, fCount, fType, hmac, iCount, mc, mi,iType;


    private void showMessageDialogue(String messageTxt, String argTitle) {
        new AlertDialog.Builder(AepsActivity.this)
                .setCancelable(false)
                .setTitle(argTitle)
                .setMessage(messageTxt)
                .setPositiveButton("OK", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.cancel();
                    }
                })
                .show();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        try {
            if (data == null) {
                if (requestCode == 3) {
                    showMessageDialogue("No change in setting!", "Message");
                } else if (resultCode == Activity.RESULT_OK) {
                    showMessageDialogue("Scan Data Missing!", "Message");
                    //btnAuthenticate.setEnabled(false);
                } else if (resultCode == Activity.RESULT_CANCELED) {
                    //btnAuthenticate.setEnabled(false);
                    showMessageDialogue("Scan Failed/Aborted!", "Message");
                }
            } else {
                super.onActivityResult(requestCode, resultCode, data);
                if (resultCode == Activity.RESULT_OK) {
                    if (requestCode == 9000) {
                        String rd_info1 = data.getStringExtra("RD_SERVICE_INFO");
                        if (rd_info1 != null && rd_info1.contains("NOTREADY")) {

                            //check_device.setText("Not Ready");
                            //imageView.setImageResource(R.drawable.dislike);
                            //CALLBACK METHOD
                            AddIntoList(foundPackName);
                        } else if (rd_info1 != null && rd_info1.contains("READY")) {
                            isRDReady = true;
                            check_device.setText("Ready");
                            imageView.setImageResource(R.drawable.like);
                            //CALLBACK METHOD
                            AddIntoList(foundPackName);
                        }

                        listCount = listCount + 1;
                        if (listCount < foundPackCount) {
                            Object rInfo = list.get(listCount);
                            final String packageName = ((ResolveInfo) rInfo).activityInfo.applicationInfo
                                    .packageName.trim();
                            foundPackName = packageName;
                            Intent intent1 = new Intent("in.gov.uidai.rdservice.fp.INFO", null);
                            intent1.setPackage(packageName);
                            startActivityForResult(intent1, 9000);
                        }
                    } else if (requestCode >= 100) {
                        String rd_info = data.getStringExtra("RD_SERVICE_INFO");
                        if (rd_info != null) {
                            showMessageDialogue(rd_info, "RD SERVICE INFO XML");
                        } else {
                            showMessageDialogue("NULL STRING RETURNED", "RD SERVICE INFO XML");
                        }

                        String dev_info = data.getStringExtra("DEVICE_INFO");
                        if (dev_info != null) {
                            showMessageDialogue(dev_info, "DEVICE INFO XML");
                        } else {
                            showMessageDialogue("NULL STRING RETURNED", "DEVICE INFO XML");
                        }
                    } else if (requestCode == 2) {
                        String pidDataXML = data.getStringExtra("PID_DATA");
                        //String pidDataXML="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><PidData>   <DeviceInfo dc=\"380d4e3a-d31e-459d-8734-3d73f083559d\" dpId=\"Morpho.SmartChip\" mc=\"MIIEBzCCAu+gAwIBAgIGAWer2Q/yMA0GCSqGSIb3DQEBCwUAMIGjMSEwHwYDVQQDExhEUyBTTUFSVCBDSElQIFBWVCBMVEQgMTIxHjAcBgNVBDMTFUQgMjE2IFNlY3RvciA2MyBOb2lkYTEOMAwGA1UECRMFTm9pZGExFjAUBgNVBAgTDVVUVEFSIFBSQURFU0gxDDAKBgNVBAsTA0RTQTEbMBkGA1UEChMSU01BUlQgQ0hJUCBQVlQgTFREMQswCQYDVQQGEwJJTjAeFw0xODEyMTQwODMzMDhaFw0xOTAxMTMwODMzMDhaMIHFMTcwNQYDVQQDDC5yZF9kZXZpY2VfMzgwZDRlM2EtZDMxZS00NTlkLTg3MzQtM2Q3M2YwODM1NTlkMQswCQYDVQQGEwJpbjEWMBQGA1UECBMNVXR0YXIgUHJhZGVzaDEOMAwGA1UEBxMFTm9pZGExMTAvBgkqhkiG9w0BCQEWInBhbmthai5hZ2Fyd2FsQHNtYXJ0Y2hpcG9ubGluZS5jb20xDDAKBgNVBAsTA0RTQTEUMBIGA1UEChMLTUFSUEhPUkRQT0MwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCX4WLCXAbUKhr0Z/LNfAYLl7MikW7FJdQZ4UeVko4ZBDasu/fq5eu4syNv1aFjAUngV1WOvlIAx9YgJsV9CyX+qbw4w2kMjqZ0qGk1cEoJeG1o7/mkr16zXSZOMqWoDu0HRksLQUgwTMAx0v8coSj3Z6ndQXg7g+XZDiFxBSlaEqWwItEYiAZN9EWFCaLjQv425olUdafhCGNgnWlxCKg+hBpwCkhxNRoUxDxxsyg6+7+jOUbUPhA0J1YBYH4y5ElHq6jZ6amHQtqqyEtI1sKB+lRHepHtg0rAB7RhEeHsw/OVovPlU3OTSLUGLn7mftFhbnwNr8CNx6IVqKkFcaZdAgMBAAGjHTAbMAwGA1UdEwQFMAMBAf8wCwYDVR0PBAQDAgGGMA0GCSqGSIb3DQEBCwUAA4IBAQA1rBkQKnAmFZUXF1MfMA9HdKuYECxVQ8rFHL1V0MEPIorLmKneYXiM+AlkFmOTfI/0v09CbA0YFzINGL4vpmLTgIj0q06q1TNblXgiN2ToCIZ3RnX4ZJEjwh87nLxBSYk9g4OONFQoP5pHpdeBrjJi6gwxYPH/ji6e0tVo1Uwh8ArTP3ZOCVDliY7GjrWy7V4NyPVcLgwe76M9YhhHog7Q61SUVg9nqg0cTIucjTSFLjgoKt1QvgAsISiShxxHaUAKGoGl5kczmi1x2wZ3YszHeWaRf5NlFS6GuYQapITiiWl8IZTZ+QIuWQLVTSB1hAV+9M664PtIsP7Os3dMYepT\" mi=\"MSO1300E2L0SW\" rdsId=\"SCPL.AND.001\" rdsVer=\"1.1.1\"/>   <Data type=\"X\">MjAxOC0xMi0xNFQxNDowNzowMiCP2CIVK2SlycheekTzxdFTl0VRhdvR06nTJYEdHqCbnN+6czW5BuAgtFb1OG3GXBxTRMIjeWZ2Kziu4yNc7BtAxGg3Chhr6tOUQvf6KYoFBZgGqHOLnqiZ9nKZeixKf8YF2ObbL0b6rdS28NmJizmYRjCFjl5Xbpy7JBXH59YUn+mQsNO3CFwCGu32O1KPn2k48EWJLUiUVcpM9l9MDEWJbqaBNJEomj7kFQgTJ6frtbarGwzp1bfaXypb5sRW+TWLmlysIImfYmSxjfjJ4w8VjDRJx+tmRVK/Lc0cKnVx5v5StgvU6E1UL43uZZnOgKeweWOsvKN+1KueKhUPOa6mo4L5sL2GstANNOf7iYAt2CPO0YC/9PrU1yxDAsGg1oX91bx5XqtGQvAq/mOGou1QckXHI8Y/5keKnTzeoe1OclNzjHlc5rEEokEzfRpzXw2pkCAjLPrhn2RL1qzbyIbyA9JpshaZ4f8o4ej17HIs8fsgz8MHUQ9dEGthRoKdpaFW5pPLHr762JbsYnMwXwPA/6Vm30pEDWghQ6iSlijkteerpKar9/BxhhyPus4OzUh8olup8jKvq57gQk+zm30B8zwh7+ByMhWkQpWI5BfEsWpdl6PylrsdUoeg3bWICGy9cBHf/kN7Wn9nPS99qXxp5YhaLdzCO7NAWxkm6eXhdHdAM8Oj+Yj83P4BS4n663j0Z/cKUgYJQIn93i/fuXDRhfiXgzynaH67jv9fv+BL81DHGTKw6JDXBHHB7yyzJRfdu891Nv6tqrU30wHM4pWSS6HxFCnPvnnRcjxGuLp3ZkSIWta3TWQGDpDOUPy4YfUFAjERLSCU3Sh+Hg/ub8B5/pogjJeY3H4+wagfoYh1Zg4pLfEsbCESiGZj+4+SPHY7aXOUmVKAErRQEIZVjsb3lOKdnt4PuHfQoM7T+Ac5+MZfIs0UYDKVUd7p5r296cDYFDRyMzdykH+TNCLT4/MaR78aJcSaOtCzsj0ln8peoLumUkxNYHy/u8AyDYv4X2UuqAjEa1LoyQuBLjaLQTGSP+152YrT5FGU0N4FcihZpQsi3x7dOUuCfmwdSKzNCyhzfhK30Rwf3AwiwKRXcGI8a6lVEb1sZpCePs0io3VTXB7VXUVlybjye+HCUJrW+83yJbxkfdlulUbF7TXhpLeF2eN1WrFB2cwmOKWoc7xHHGZPSmt+hZdJH4Ouqe5jSE0vxRP8WhPR3uyPCqyyRlqY7gVf1Q2tzG+JcCkA7OdIhsEy7UUsbVAC0XfOgD3sh0ufAZObQmTH7fAOLaNLDEX7iOBm</Data>   <Skey ci=\"20191230\">UmzkRsWxlcidNaXWHoDy5OEQ6PP6nUoyIwCR6WDQ4O7p29VwuOEI/pXP3Rzo7owVTgrFYfhKpix7BpGe+5s+TPHg0kBIHcCKthgoGs0YTY4sQRHM48MtoJ77JphO2McXyW6qp/fEakeFXqtHWoPYZIPCHK/AY9ZGHqxOVx6P1thmEZ5e6jpCA1o/pmfimEgK0pC0vOJu8iO1/CjtDOkqxzuAkKfxoWylTimkok/Hi4aAPMi6zSQggQiIfPU4egc197Vs9ZLXkQSw+j6ELGOezGS7nVWgOANTL5UChiZ502bViiTWnT2my9kt3iqY0kLZIX/oc9lzK/RM5uNxaqlQOQ==</Skey>   <Hmac>GtMT0xF7E6ACStP6um7cnJbLAz4d4ckpHXPxeVJIzl+rCzp5Nqw4bkhYvAf4YZzp</Hmac>   <Resp errCode=\"0\" fCount=\"1\" fType=\"0\" iCount=\"0\" iType=\"0\" nmPoints=\"44\" pCount=\"0\" pType=\"\" qScore=\"49\"/></PidData>\n";
                        Messge = data.getStringExtra("PID_DATA");

                        JSONObject jsonObj = null;
                        //String pidDataXML = dd;
                        if (pidDataXML != null) {
                            try {
                                if (MyDevice.equalsIgnoreCase("com.mantra.rdservice")){

                                    jsonObj = XML.toJSONObject(pidDataXML);
                                    //jsonObj=new JSONObject(dd);
                                    JSONObject jsonObject = jsonObj.getJSONObject("PidData");
                                    JSONObject jdata = jsonObject.getJSONObject("Data");
                                    PidDatatype = jdata.getString("type");
                                    Piddata = jdata.getString("content");

                                    JSONObject DeviceInfo = jsonObject.getJSONObject("DeviceInfo");
                                    dc = DeviceInfo.getString("dc");
                                    dpID = DeviceInfo.getString("dpId");
                                    mc = DeviceInfo.getString("mc");
                                    mi = DeviceInfo.getString("mi");
                                    rdsID = DeviceInfo.getString("rdsId");
                                    rdsVer = DeviceInfo.getString("rdsVer");

                                    hmac = jsonObject.getString("Hmac");

                                    JSONObject addinfooo = DeviceInfo.getJSONObject("additional_info");


                                    JSONArray jsonArray = addinfooo.getJSONArray("Param");
                                    for (int d = 0; d < jsonArray.length(); d++) {

                                        JSONObject param = jsonArray.getJSONObject(d);
                                        String name = param.getString("name");

                                        if (name.equalsIgnoreCase("srno")){

                                            Devicesrno = param.getString("value");

                                        }

                                    }
                                    JSONObject response = jsonObject.getJSONObject("Resp");
                                    errCode = response.getString("errCode");
                                    errInfo = response.getString("errInfo");
                                    fCount = response.getString("fCount");
                                    fType = response.getString("fType");
                                    iCount = response.getString("iCount");
                                    //iType = response.getString("iType");
                                    nmPoints = response.getString("nmPoints");
                                    pCount = response.getString("pCount");
                                    pType = response.getString("pType");
                                    qScore = response.getString("qScore");

                                    JSONObject Skey = jsonObject.getJSONObject("Skey");
                                    ci = Skey.getString("ci");
                                    sessionKey = Skey.getString("content");


                                }else if (MyDevice.equalsIgnoreCase("com.acpl.registersdk")){
                                    jsonObj = XML.toJSONObject(pidDataXML);
                                    //jsonObj=new JSONObject(dd);
                                    JSONObject jsonObject = jsonObj.getJSONObject("PidData");
                                    JSONObject jdata = jsonObject.getJSONObject("Data");
                                    PidDatatype = jdata.getString("type");
                                    Piddata = jdata.getString("content");

                                    JSONObject DeviceInfo = jsonObject.getJSONObject("DeviceInfo");
                                    dc = DeviceInfo.getString("dc");
                                    dpID = DeviceInfo.getString("dpId");
                                    mc = DeviceInfo.getString("mc");
                                    mi = DeviceInfo.getString("mi");
                                    rdsID = DeviceInfo.getString("rdsId");
                                    rdsVer = DeviceInfo.getString("rdsVer");

                                    hmac = jsonObject.getString("Hmac");

                                    JSONObject response = jsonObject.getJSONObject("Resp");
                                    errCode = response.getString("errCode");

                                    errInfo = response.getString("errInfo");
                                    fCount = response.getString("fCount");
                                    fType = response.getString("fType");
                                    //iCount = response.getString("iCount");
                                    //iType = response.getString("iType");
                                    nmPoints = response.getString("nmPoints");
                                    //pCount = response.getString("pCount");
                                    //pType = response.getString("pType");
                                    qScore = response.getString("qScore");

                                    JSONObject Skey = jsonObject.getJSONObject("Skey");
                                    ci = Skey.getString("ci");
                                    sessionKey = Skey.getString("content");

                                }else if (MyDevice.equalsIgnoreCase("com.scl.rdservice")){
                                    jsonObj = XML.toJSONObject(pidDataXML);
                                    //jsonObj=new JSONObject(dd);
                                    JSONObject jsonObject = jsonObj.getJSONObject("PidData");
                                    JSONObject jdata = jsonObject.getJSONObject("Data");
                                    PidDatatype = jdata.getString("type");
                                    Piddata = jdata.getString("content");

                                    JSONObject DeviceInfo = jsonObject.getJSONObject("DeviceInfo");
                                    dc = DeviceInfo.getString("dc");
                                    dpID = DeviceInfo.getString("dpId");
                                    mc = DeviceInfo.getString("mc");
                                    mi = DeviceInfo.getString("mi");
                                    rdsID = DeviceInfo.getString("rdsId");
                                    rdsVer = DeviceInfo.getString("rdsVer");

                                    hmac = jsonObject.getString("Hmac");

                                    JSONObject addinfooo = DeviceInfo.getJSONObject("additional_info");

                                    JSONArray jsonArray = addinfooo.getJSONArray("Param");

                                    for (int d = 0; d < jsonArray.length(); d++) {

                                        JSONObject param = jsonArray.getJSONObject(d);
                                        String name = param.getString("name");

                                        if (name.equalsIgnoreCase("srno")){

                                            Devicesrno = param.getString("value");

                                        }

                                    }

                                    JSONObject response = jsonObject.getJSONObject("Resp");
                                    errCode = response.getString("errCode");

                                    //errInfo = response.getString("errInfo");
                                    fCount = response.getString("fCount");
                                    fType = response.getString("fType");
                                    iCount = response.getString("iCount");
                                    iType = response.getString("iType");
                                    nmPoints = response.getString("nmPoints");

                                    pCount = response.getString("pCount");
                                    pType = response.getString("pType");
                                    qScore = response.getString("qScore");

                                    JSONObject Skey = jsonObject.getJSONObject("Skey");
                                    ci = Skey.getString("ci");
                                    sessionKey = Skey.getString("content");
                                }
                            } catch (JSONException e) {
                                Log.e("JSON exception", e.getMessage());
                                e.printStackTrace();
                            }

                            Log.d("XML", pidDataXML);

                            Log.d("JSON", jsonObj.toString());

                            //CommonUtils.showSuccessDialog(RdserviceActivity.this, jsonObj.toString());
                            RdserviceResponse();
                        }


                        if (pidDataXML != null) {
                            //showMessageDialogue(pidDataXML, "PID DATA XML");
                        } else {
                            showMessageDialogue("NULL STRING RETURNED", "PID DATA XML");
                        }

                    } else if (requestCode == 3) {
                        //CAPTURE ONLY
                    } else if (requestCode == 13) {
                        String value = data.getStringExtra("CLAIM");
                        if (value != null) {
                            showMessageDialogue(value, "INTERFACE CLAIM RESULT");
                        }
                    } else if (requestCode == 14) {
                        String value = data.getStringExtra("RELEASE");
                        if (value != null) {
                            showMessageDialogue(value, "INTERFACE RELEASE RESULT");
                        }
                    } else if (requestCode == 15) {
                        String value = data.getStringExtra("SET_REG");
                        if (value != null) {
                            showMessageDialogue(value, "REGISTRATION FLAG SET RESULT");
                        }
                    } else if (requestCode == 16) {
                        String value = data.getStringExtra("GET_REG");
                        if (value != null) {
                            showMessageDialogue(value, "REGISTRATION FLAG GET RESULT");
                        }
                    } else if (requestCode == 17) {
                        String value = data.getStringExtra("REVOKEREG");
                        if (value != null) {
                            showMessageDialogue(value, "REGISTRATION FLAG REVOKE RESULT");
                        }
                    } else if (requestCode == 19) {
                        String value = data.getStringExtra("SETLINKS");
                        if (value != null) {
                            showMessageDialogue(value, "SET LINK RESULT");
                        }
                    } else {

                    }
                } else if (resultCode == Activity.RESULT_CANCELED) {
                    //btnAuthenticate.setEnabled(false);
                    showMessageDialogue("Scan Failed/Aborted!", "CAPTURE RESULT");
                }
            }
        } catch (Exception ex) {
            showMessageDialogue("Error:-" + ex.getMessage(), "EXCEPTION");
            ex.printStackTrace();
        }
    }

}*/
