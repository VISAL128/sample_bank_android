import 'dart:convert';

import 'package:deep_link/core/constant/constant.dart';
import 'package:deep_link/core/models/direct_debit/get_consumer_account.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_response.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Future<GetSubscriptionDetail?> getSubscriptionDetailAsync(
//     GetSubscritptionRequest model) async {
//   final url = Uri.parse(getSubscriptionDetailUrl);

//   GetSubscriptionDetail? responseData;
//   try {
//     final response = await http.post(url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"subscription_id": model.subscriptionNo}));

//     if (response.statusCode == 200) {
//       responseData = getSubscriptionDetailFromJson(response.body);
//       debugPrint(responseData.toString());
//     }
//   } catch (ex) {
//     debugPrint(ex.toString());
//   }

//   return responseData;
// }
Future<List<BankAccount>> getBankAccountAsync() async {
  final url = Uri.parse(getBankAccountUrl);
  List<BankAccount> responseData = [];

  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      responseData = bankAccountFromJson(response.body);
      debugPrint(response.body);
    } else {
      debugPrint('Error: ${response.statusCode}');
    }
  } catch (ex) {
    debugPrint('Exception: $ex');
  }

  return responseData;
}

Future<SubscribeResponse?> subscribeAsync(SubscribeRequest request) async {
  final url = Uri.parse(subscriptionUrl);

  SubscribeResponse? responseData;

  try {
    final response = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "account_id": request.accountId,
          "subscription_no": request.subscriptionNo,
          "subscribe_ref": request.subscribeRef,
          "biller_code": request.billerCode
        }));

    if (response.statusCode == 200) {
      responseData = subscribeResponseFromJson(response.body);
      debugPrint(response.body);
    } else {
      return SubscribeResponse(
          code: response.statusCode.toString(),
          message: response.reasonPhrase!,
          messageKh: response.reasonPhrase!);
    }
  } catch (ex) {
    debugPrint(ex.toString());
  }

  return responseData;
}


// Future<GenerateTokenResponse?> generateTokenAsync(
//     GenerateSubscribeTokenRequest request) async {
//   final url = Uri.parse(generateTokenUrl);

//   GenerateTokenResponse? responseData;

//   try {
//     final response = await http.post(url,
//         headers: {"Content-Type": "application/json", "token": token},
//         body: jsonEncode({
//           "biller_code": request.billerCode,
//           "consumer_code": request.consumerCode,
//           "ref_no": request.refNo,
//           "subscribe_date": request.subscribeDate
//         }));

//     if (response.statusCode == 200) {
//       responseData = generateTokenResponseFromJson(response.body);
//       debugPrint(response.body);
//     }
//   } catch (ex) {
//     debugPrint(ex.toString());
//   }

//   return responseData;
// }

// Future<SubscribeResponse?> subscribeAsync(SubscribeRequest request) async {
//   final url = Uri.parse(subscribeUrl);

//   SubscribeResponse? responseData;

//   try {
//     final response = await http.post(url,
//         headers: {"Content-Type": "application/json", "token": token},
//         body: jsonEncode({
//           "biller_code": request.billerCode,
//           "ref_no": request.refNo,
//           "subscribe_ref": request.subscribeRef,
//           "type": request.type,
//           "subscribe_date": request.subscribeDate,
//           "details": request.details.map((detail) => detail.toJson()).toList()
//         }));

//     if (response.statusCode == 200) {
//       responseData = subscribeResponseFromJson(response.body);
//       debugPrint(response.body);
//     }
//   } catch (ex) {
//     debugPrint(ex.toString());
//   }

//   return responseData;
// }
