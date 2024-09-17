import 'dart:convert';

ConsumerAccount consumerAccountFromJson(String str) =>
    ConsumerAccount.fromJson(json.decode(str));

String consumerAccountToJson(ConsumerAccount data) =>
    json.encode(data.toJson());

class ConsumerAccount {
  final String code;
  final String message;
  final String messageKh;
  final List<Datum> data;

  ConsumerAccount({
    required this.code,
    required this.message,
    required this.messageKh,
    required this.data,
  });

  factory ConsumerAccount.fromJson(Map<String, dynamic> json) =>
      ConsumerAccount(
        code: json["code"] ?? '',
        message: json["message"] ?? '',
        messageKh: json["message_kh"] ?? '',
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "message_kh": messageKh,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  final int id;
  final String accountNumber;
  final String currency;

  Datum({
    required this.id,
    required this.accountNumber,
    required this.currency,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"] ?? '',
        accountNumber: json["accountNumber"] ?? '',
        currency: json["currency"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "accountNumber": accountNumber,
        "currency": currency,
      };
}
