import 'dart:convert';

import 'package:deep_link/model/inquriy_request_model.dart';
import 'package:deep_link/model/new_model_test.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class InquiryRequest{
 static Future<NewModelTest> requestInquiry(InquiryRequestModel model) async{
      final url= Uri.parse("http://dc.oone.bz:40010/payment/inquiry");
      const authToken="eyJhbGciOiJSUzI1NiIsImtpZCI6IjZCOUY3RDZBMjA2MTQxQzkzQ0I2NEVFNjRGOTBBNUQwQTQzOTZDODBSUzI1NiIsInR5cCI6ImF0K2p3dCIsIng1dCI6ImE1OTlhaUJoUWNrOHRrN21UNUNsMEtRNWJJQSJ9.eyJuYmYiOjE2OTQ1OTI5NTcsImV4cCI6MTY5NDYxNDU1NywiaXNzIjoiaHR0cDovL2RjLm9vbmUuYno6NDAwMTEiLCJhdWQiOlsiYmFua19hcGkiLCJodHRwOi8vZGMub29uZS5iejo0MDAxMS9yZXNvdXJjZXMiXSwiY2xpZW50X2lkIjoiYmFua19jbGllbnQiLCJzdWIiOiJkZTljMmRjZS1kOTZkLTQ2NjAtYWZkYS03Y2VmZDUwODAxOTYiLCJhdXRoX3RpbWUiOjE2OTQ1OTI5NTcsImlkcCI6ImxvY2FsIiwiZW1haWwiOiJiYW5rNkBnbWFpbC5jb20iLCJ1c2VybmFtZSI6IkJhbms2IiwiaWF0IjoxNjk0NTkyOTU3LCJzY29wZSI6WyJiYW5rX2FwaSIsIm9mZmxpbmVfYWNjZXNzIl0sImFtciI6WyJwYXNzd29yZCJdfQ.of0ea6VqVAbQrgF6RhMG36HqZpQS9tGq8pMahP_NYWMo6h0Xs-7EPg8-FmwGCryUp8izHMJXmdShLliT9pG5SB_zaz_VZ4mwx8NR6-urGZWkTFmLRoAC_Qp55unNkAaeX6ijcCvQAUVzgOvh9GkIRWhO1OwAzlrD-wO0UFU_J_hJRfoD367rBfX1nt_4pzkTWLUzGIYWcOtwBskY96vQe6QzEqpWKL6DpHOYwOzZ3Q3ptvdPhyhNJ_9khDnQW7C6q4l9zJsbuxuf6Ngk9NS1mWUmB29OgASa2Y3LHu3Smzvsm0qiFrVVtn65_1WUJhwsRinp5z8SzQxzkiPmfoN7Vg";
      final header=<String,String>{
        'Content-Type':'application/json',
        'Authorization':'Bearer $authToken'
      };
      // final body=<String,dynamic>{
      //   "currency": "KHR",
      //   "customer_code": "397700001027",
      //   "bill_code": "397700001027"
      // };
       final body=<String,dynamic>{
        "currency": model.currency,
        "customer_code": model.customerCode,
        "bill_code": model.billCode
      };

      try{
        var response=await http.post(url,headers: header,body:jsonEncode(body));

        var data=response.body;

        var result =NewModelTest.fromJson(jsonDecode(response.body));

        debugPrint("===================>$result");

        return result;
      }catch(ex)
      {
        debugPrint("------------------->$ex");
        throw Exception();
      }
  }
}