import 'dart:convert';

import 'package:deep_link/model/confirm_response_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

class SubmitPayment{

  static Future<void> submitPayment() async{
      final url=Uri.parse("https://localhost:7179/submit");
      //const authToken="eyJhbGciOiJSUzI1NiIsImtpZCI6IjZCOUY3RDZBMjA2MTQxQzkzQ0I2NEVFNjRGOTBBNUQwQTQzOTZDODBSUzI1NiIsInR5cCI6ImF0K2p3dCIsIng1dCI6ImE1OTlhaUJoUWNrOHRrN21UNUNsMEtRNWJJQSJ9.eyJuYmYiOjE2OTQ1OTI5NTcsImV4cCI6MTY5NDYxNDU1NywiaXNzIjoiaHR0cDovL2RjLm9vbmUuYno6NDAwMTEiLCJhdWQiOlsiYmFua19hcGkiLCJodHRwOi8vZGMub29uZS5iejo0MDAxMS9yZXNvdXJjZXMiXSwiY2xpZW50X2lkIjoiYmFua19jbGllbnQiLCJzdWIiOiJkZTljMmRjZS1kOTZkLTQ2NjAtYWZkYS03Y2VmZDUwODAxOTYiLCJhdXRoX3RpbWUiOjE2OTQ1OTI5NTcsImlkcCI6ImxvY2FsIiwiZW1haWwiOiJiYW5rNkBnbWFpbC5jb20iLCJ1c2VybmFtZSI6IkJhbms2IiwiaWF0IjoxNjk0NTkyOTU3LCJzY29wZSI6WyJiYW5rX2FwaSIsIm9mZmxpbmVfYWNjZXNzIl0sImFtciI6WyJwYXNzd29yZCJdfQ.of0ea6VqVAbQrgF6RhMG36HqZpQS9tGq8pMahP_NYWMo6h0Xs-7EPg8-FmwGCryUp8izHMJXmdShLliT9pG5SB_zaz_VZ4mwx8NR6-urGZWkTFmLRoAC_Qp55unNkAaeX6ijcCvQAUVzgOvh9GkIRWhO1OwAzlrD-wO0UFU_J_hJRfoD367rBfX1nt_4pzkTWLUzGIYWcOtwBskY96vQe6QzEqpWKL6DpHOYwOzZ3Q3ptvdPhyhNJ_9khDnQW7C6q4l9zJsbuxuf6Ngk9NS1mWUmB29OgASa2Y3LHu3Smzvsm0qiFrVVtn65_1WUJhwsRinp5z8SzQxzkiPmfoN7Vg";
      final header=<String,String>{
        'Content-Type':'application/json',
      };
      final guid=const Uuid().v1();

      final body=<String,dynamic>{    
        "bill_code": "397700001027",
        "customer_code": "397700001027",
        "bill_amount": 40000,
        "total_amount": 40800,
        "currency": "KHR",
        "payment_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1dWlkIjoiODM1ZGQ3YTktYzY4NS00Y2FmLWFiNTktM2Y2YjUzYmIwMWE5IiwiY3N4IjoiS0hSIiwiaWRzIjoiTjUxY3lvUDkiLCJhbXQiOiI0MDAwMC4wMCIsImRtdCI6IjQwODAwLjAwIiwiZmVlIjoiODAwLjAwIiwibWluIjoiLTEiLCJtYXgiOiItMSIsInNpZCI6ImM4WDJ6T1JvIiwiYmNvIjoiIiwiY2lkIjoiTmdTZ3VFMkMiLCJjY28iOiIzOTc3MDAwMDA0IiwidHlwIjoicGF5X2JpbGwiLCJwY24iOiJDaGFuIFBpc2V5IiwicGNjIjoiMzk3NzAwMDAwNCIsInBjcCI6IjA5NiA3ODkgODQwIiwiZGVzIjoiIiwiZXhwIjoxNjk0NTk4MDI3fQ.p3awzE9gtCYfABoEgKB0htu-boSnnkqBD2tkqdyDaNY",
        "payment_by": "",
        "payment_account": "",
        "payment_type": "",
        "ref_no": guid,
        "note": "",
        "payment_account_name": "",
        "payment_account_phone_number": "",
        "payment_fee": 0,
        "payment_channel": "",
        "payment_fee_charge_by": ""
      };

      // final body=<String,dynamic>{    
      //   "bill_code": model.billCode,
      //   "customer_code": model.customerCode,
      //   "bill_amount": model.billAmount,
      //   "total_amount": model.totalAmount,
      //   "currency": model.currency,
      //   "payment_token": model.paymentToken,
      //   "payment_by": model.paymentBy,
      //   "payment_account": model.paymentAccount,
      //   "payment_type": model.paymentType,
      //   "ref_no": guid,
      //   "note": model.note,
      //   "payment_account_name": model.paymentAccountName,
      //   "payment_account_phone_number": model.paymentAccountPhoneNumber,
      //   "payment_fee": model.paymentFee,
      //   "payment_channel": model.paymentChannel,
      //   "payment_fee_charge_by": model.paymentFeeChargeBy
      // };

      try{

        var response=await http.post(url,headers: header,body: jsonEncode(body));

        var result=response.body;

        var confirmResponseModel=ConfirmResponseModel.fromJson(jsonDecode(result));

        debugPrint("====================>$confirmResponseModel");
        
      }catch(ex){
        debugPrint("------------->${ex.toString()}");
        throw Exception();
      }
  }
}