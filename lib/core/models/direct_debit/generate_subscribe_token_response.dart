import 'dart:convert';

GenerateTokenResponse generateTokenResponseFromJson(String str) =>
    GenerateTokenResponse.fromJson(json.decode(str));

String generateTokenResponseToJson(GenerateTokenResponse data) =>
    json.encode(data.toJson());

class GenerateTokenResponse {
  final String code;
  final String message;
  final String messageKh;
  final Data data;

  GenerateTokenResponse({
    required this.code,
    required this.message,
    required this.messageKh,
    required this.data,
  });

  factory GenerateTokenResponse.fromJson(Map<String, dynamic> json) =>
      GenerateTokenResponse(
        code: json["code"],
        message: json["message"],
        messageKh: json["message_kh"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "message_kh": messageKh,
        "data": data.toJson(),
      };
}

class Data {
  final String token;

  Data({
    required this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json["subscribe_token"],
      );

  Map<String, dynamic> toJson() => {
        "subscribe_token": token,
      };
}
