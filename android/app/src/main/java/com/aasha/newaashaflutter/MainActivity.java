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

import in.credopay.payment.sdk.CredopayPaymentConstants;
import in.credopay.payment.sdk.LoginActivity;
import in.credopay.payment.sdk.PaymentActivity;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.aasha/credoPay";
    private int paymentStatusCode;
    String amount,password,loginId,uniqueid;
    boolean isPurchase = false;
    boolean ismicrostm = false;
    Boolean isNewLogin = false;
    boolean chhkbalance = false;
    Boolean ChangePassword;


    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler((call, result) -> {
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
                            result.success(paymentStatusCode);

                        }else{

                            payAmount(ChangePassword);
                            result.success(paymentStatusCode);
                        }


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
        }
    }

}