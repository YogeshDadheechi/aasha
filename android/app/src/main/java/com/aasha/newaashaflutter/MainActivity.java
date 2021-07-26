package com.aasha.newaashaflutter;

import in.credopay.payment.sdk.Utils;
import io.flutter.embedding.android.FlutterActivity;

import androidx.annotation.NonNull;
import androidx.core.content.ContextCompat;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugins.GeneratedPluginRegistrant;
import io.flutter.plugin.common.MethodChannel;

import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.PowerManager;
import android.os.Build.VERSION;
import android.os.Build.VERSION_CODES;
import android.os.Bundle;
import android.util.Log;
import android.widget.Toast;

import com.google.zxing.integration.android.IntentIntegrator;
import com.google.zxing.integration.android.IntentResult;

import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

import java.io.IOException;
import java.io.StringReader;
import java.util.HashMap;

import in.credopay.payment.sdk.CredopayPaymentConstants;
import in.credopay.payment.sdk.LoginActivity;
import in.credopay.payment.sdk.PaymentActivity;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.aasha/credoPay";
    private int paymentStatusCode;
    String uid,name,gender,yearOfBirth,careOf,villageTehsil,postOffice,district,state,postCode,number;
    String amount,password,loginId,uniqueid;
    boolean isPurchase = false;
    boolean ismicrostm = false;
    Boolean isNewLogin = false;
    boolean chhkbalance = false;
    Boolean ChangePassword;
    private static MethodChannel.Result result;

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler((call, result) -> {
                    MainActivity.result = result;
                    if (call.method.equals("payAmount")) {


                        ChangePassword = Boolean.parseBoolean(call.argument("isChangePassword").toString());
                        loginId = call.argument("loginid").toString();
                        uniqueid = call.argument("uniqid").toString();
                        password = call.argument("password").toString();
                        amount = call.argument("amount").toString();
                        isNewLogin = Boolean.parseBoolean(call.argument("newlogin").toString());
                        ismicrostm = Boolean.parseBoolean(call.argument("ismicroatm").toString());
                        isPurchase = Boolean.parseBoolean(call.argument("ispurchase").toString());
                        chhkbalance = Boolean.parseBoolean(call.argument("chkblnce").toString());

                        if (chhkbalance == true){

                            checkbalance();


                        }else{

                            payAmount(ChangePassword);

                        }


                    }else if (call.method.equals("aadhar")){

                        aadharscan();
                    }

                });
    }

    public void payAmount(boolean isChangePassword) {
        if (!amount.isEmpty() && !amount.equals("0") && amount != "") {
            Intent intent = new Intent(MainActivity.this, PaymentActivity.class);
            intent.putExtra("TRANSACTION_TYPE", isPurchase ? CredopayPaymentConstants.PURCHASE :  ismicrostm ? CredopayPaymentConstants.MICROATM : CredopayPaymentConstants.CASH_AT_POS);
            intent.putExtra("DEBUG_MODE", true);
            intent.putExtra("CUSTOM_FIELD1", uniqueid);
            intent.putExtra("PRODUCTION", true);
            intent.putExtra("AMOUNT", Integer.valueOf(amount + "00"));
            intent.putExtra("LOGIN_ID", loginId);
            if (isChangePassword) {
                intent.putExtra("LOGIN_PASSWORD", "VwiCredo@123");
            } else {
                intent.putExtra("LOGIN_PASSWORD", isNewLogin ? password : "VwiCredo@123");
            }
            intent.putExtra("LOGO", Utils.getVariableImage(ContextCompat.getDrawable(getApplicationContext(), R.drawable.aashalogo)));
            startActivityForResult(intent, 1);
        } else {
            Toast.makeText(this, "Please enter the amount", Toast.LENGTH_SHORT).show();
        }
    }

    public void checkbalance(){


        Intent intent = new Intent(MainActivity.this, PaymentActivity.class);
        intent.putExtra("TRANSACTION_TYPE",CredopayPaymentConstants.BALANCE_ENQUIRY);
        intent.putExtra("DEBUG_MODE", true);
        intent.putExtra("PRODUCTION", true);
        intent.putExtra("AMOUNT", 1000);
        intent.putExtra("LOGIN_ID",loginId);
        intent.putExtra("LOGIN_PASSWORD", isNewLogin ? password : "VwiCredo@123");
        intent.putExtra("LOGO", Utils.getVariableImage(ContextCompat.getDrawable(getApplicationContext(), R.drawable.aashalogo)));
        startActivityForResult(intent, 1);


    }


    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);

        if (requestCode == 1) {
            paymentStatusCode = resultCode;
            switch (resultCode) {
                case CredopayPaymentConstants.TRANSACTION_COMPLETED:
                    Toast.makeText(this, "Transaction Complete", Toast.LENGTH_LONG).show();
                    break;
                case CredopayPaymentConstants.TRANSACTION_CANCELLED:
                    Toast.makeText(this, "Transaction Cancelled", Toast.LENGTH_LONG).show();
                    break;
                case CredopayPaymentConstants.VOID_CANCELLED:
                    Toast.makeText(this, "VOID Cancelled", Toast.LENGTH_LONG).show();
                    break;
                case CredopayPaymentConstants.LOGIN_FAILED:
                    Toast.makeText(this, "LOGIN FAILED", Toast.LENGTH_LONG).show();
                    break;
                case CredopayPaymentConstants.CHANGE_PASSWORD:
                    // Toast.makeText(this, "CHANGE PASSWORD", Toast.LENGTH_LONG).show();
                    payAmount(true);
                    break;
                case CredopayPaymentConstants.CHANGE_PASSWORD_FAILED:
                    Toast.makeText(this, "CHANGE PASSWORD FAILED", Toast.LENGTH_LONG).show();
                    break;
                case CredopayPaymentConstants.CHANGE_PASSWORD_SUCCESS:
                    /*setChangePassword();*/
                    break;
                default:
                    if (data != null) {
                        Log.d("DEFAULT_RESULT", data.toString());
                    }

                    Toast.makeText(this, "ERROR WHILE LOGGING IN", Toast.LENGTH_LONG).show();
                    break;
            }
        }else if (requestCode == 49374){

            IntentResult scanningResult = IntentIntegrator.parseActivityResult(requestCode, resultCode, data);
            if (scanningResult != null) {
                //we have a result
                String scanContent = scanningResult.getContents();
                String scanFormat = scanningResult.getFormatName();
                // process received data
                processScannedData(scanContent);
            } else {
                Toast toast = Toast.makeText(getApplicationContext(), "No scan data received!", Toast.LENGTH_SHORT);
                toast.show();
            }
        }
    }

/**********************************Aadhar Scan**************************************/

   public void aadharscan(){

    IntentIntegrator integrator = new IntentIntegrator(MainActivity.this);
    integrator.setDesiredBarcodeFormats(IntentIntegrator.QR_CODE_TYPES);
    integrator.setPrompt("Scan a Aadharcard QR Code");
    integrator.setResultDisplayDuration(250);
    integrator.setCameraId(0); // Use a specific camera of the device
    integrator.initiateScan();

}

    protected void processScannedData(String scanData){
        Log.d("Rajdeol",scanData);
        XmlPullParserFactory pullParserFactory;
        try {
            // init the parserfactory
            pullParserFactory = XmlPullParserFactory.newInstance();
            // get the parser
            XmlPullParser parser = pullParserFactory.newPullParser();
            parser.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false);
            parser.setInput(new StringReader(scanData));
            // parse the XML
            int eventType = parser.getEventType();
            while (eventType != XmlPullParser.END_DOCUMENT) {
                if(eventType == XmlPullParser.START_DOCUMENT) {
                    Log.d("Rajdeol","Start document");
                } else if(eventType == XmlPullParser.START_TAG &&      DataAttributes.AADHAAR_DATA_TAG.equals(parser.getName())) {
                    // extract data from tag
                    //uid
                    uid = parser.getAttributeValue(null,DataAttributes.AADHAR_UID_ATTR);
                    //name
                    name = parser.getAttributeValue(null,DataAttributes.AADHAR_NAME_ATTR);
                    //gender
                    gender = parser.getAttributeValue(null,DataAttributes.AADHAR_GENDER_ATTR);
                    // year of birth
                    yearOfBirth = parser.getAttributeValue(null,DataAttributes.AADHAR_DOB_ATTR);
                    // care of
                    careOf = parser.getAttributeValue(null,DataAttributes.AADHAR_CO_ATTR);
                    // village Tehsil
                    villageTehsil = parser.getAttributeValue(null,DataAttributes.AADHAR_VTC_ATTR);
                    // Post Office
                    postOffice = parser.getAttributeValue(null,DataAttributes.AADHAR_PO_ATTR);
                    // district
                    district = parser.getAttributeValue(null,DataAttributes.AADHAR_DIST_ATTR);
                    // state
                    state = parser.getAttributeValue(null,DataAttributes.AADHAR_STATE_ATTR);
                    // Post Code
                    postCode = parser.getAttributeValue(null,DataAttributes.AADHAR_PC_ATTR);
                    Log.d("aadhnamee2",postCode);
                    number = parser.getAttributeValue(null,DataAttributes.AADHAR_MOBILE_ATTR);
                } else if(eventType == XmlPullParser.END_TAG) {
                    Log.d("Rajdeol","End tag "+parser.getName());
                } else if(eventType == XmlPullParser.TEXT) {
                    Log.d("Rajdeol","Text "+parser.getText());
                }
                // update eventType
                eventType = parser.next();
            }
            // display the data on screen
            displayScannedData();
        } catch (XmlPullParserException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }// EO

    public HashMap<String, String> displayScannedData(){

        HashMap<String, String> hash_map = new HashMap<String, String>();


        hash_map.put("1",name);
        hash_map.put("2",state);
        hash_map.put("3",district);
        hash_map.put("4",postCode);

        result.success(hash_map);

        return hash_map;


    }

}