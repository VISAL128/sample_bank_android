import 'dart:convert';

SubscribeResponse subscribeResponseFromJson(String str) =>
    SubscribeResponse.fromJson(json.decode(str));

String subscribeResponseToJson(SubscribeResponse data) =>
    json.encode(data.toJson());

class SubscribeResponse {
  final String code;
  final String message;
  final String messageKh;

  SubscribeResponse({
    required this.code,
    required this.message,
    required this.messageKh,
  });

  factory SubscribeResponse.fromJson(Map<String, dynamic> json) =>
      SubscribeResponse(
        code: json["code"],
        message: json["message"],
        messageKh: json["message_kh"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "message_kh": messageKh,
      };
}
