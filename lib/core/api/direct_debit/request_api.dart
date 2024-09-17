import 'dart:convert';

import 'package:deep_link/core/constant/constant.dart';
import 'package:deep_link/core/models/direct_debit/generate_subscribe_token_request.dart';
import 'package:deep_link/core/models/direct_debit/generate_subscribe_token_response.dart';
import 'package:deep_link/core/models/direct_debit/get_consumer_account.dart';
import 'package:deep_link/core/models/direct_debit/get_subscription_detail_respone.dart';
import 'package:deep_link/core/models/direct_debit/get_subscritption_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_response.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<GetSubscriptionDetail?> getSubscriptionDetailAsync(
    GetSubscritptionRequest model) async {
  final url = Uri.parse(getSubscriptionDetailUrl);

  GetSubscriptionDetail? responseData;
  try {
    final response = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"subscription_id": model.subscriptionNo}));

    if (response.statusCode == 200) {
      responseData = getSubscriptionDetailFromJson(response.body);
      debugPrint(responseData.toString());
    }
  } catch (ex) {
    debugPrint(ex.toString());
  }

  return responseData;
}

Future<ConsumerAccount?> getConsumerAccountAsync() async {
  final url = Uri.parse(getConsumerAccountUrl);
  ConsumerAccount? responseData;

  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      responseData = consumerAccountFromJson(response.body);
      debugPrint(response.body);
    }
  } catch (ex) {
    debugPrint(ex.toString());
  }

  return responseData;
}

Future<GenerateTokenResponse?> generateTokenAsync(
    GenerateSubscribeTokenRequest request) async {
  final url = Uri.parse(generateTokenUrl);

  GenerateTokenResponse? responseData;

  try {
    final response = await http.post(url,
        headers: {"Content-Type": "application/json", "token": token},
        body: jsonEncode({
          "biller_code": request.billerCode,
          "consumer_code": request.consumerCode,
          "ref_no": request.refNo,
          "subscribe_date": request.subscribeDate
        }));

    if (response.statusCode == 200) {
      responseData = generateTokenResponseFromJson(response.body);
      debugPrint(response.body);
    }
  } catch (ex) {
    debugPrint(ex.toString());
  }

  return responseData;
}

Future<SubscribeResponse?> subscribeAsync(SubscribeRequest request) async {
  final url = Uri.parse(subscribeUrl);

  SubscribeResponse? responseData;

  try {
    final response = await http.post(url,
        headers: {"Content-Type": "application/json", "token": token},
        body: jsonEncode({
          "biller_code": request.billerCode,
          "ref_no": request.refNo,
          "subscribe_ref": request.subscribeRef,
          "type": request.type,
          "subscribe_date": request.subscribeDate,
          "details": request.details.map((detail) => detail.toJson()).toList()
        }));

    if (response.statusCode == 200) {
      responseData = subscribeResponseFromJson(response.body);
      debugPrint(response.body);
    }
  } catch (ex) {
    debugPrint(ex.toString());
  }

  return responseData;
}
