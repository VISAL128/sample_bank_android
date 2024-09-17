import 'dart:convert';

GetSubscriptionDetail getSubscriptionDetailFromJson(String str) =>
    GetSubscriptionDetail.fromJson(json.decode(str));

String getSubscriptionDetailToJson(GetSubscriptionDetail data) =>
    json.encode(data.toJson());

class GetSubscriptionDetail {
  final String code;
  final String message;
  final String messageKh;
  final Data data;

  GetSubscriptionDetail({
    required this.code,
    required this.message,
    required this.messageKh,
    required this.data,
  });

  factory GetSubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      GetSubscriptionDetail(
        code: json["code"],
        message: json["message"] ?? '',
        messageKh: json["message_kh"] ?? '',
        data: Data.fromJson(json["data"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "message_kh": messageKh,
        "data": data.toJson(),
      };
}

class Data {
  final String billerCode;
  final String billerName;
  final String billerNameKh;
  final String billerLogo;
  final String subscribeRef;
  final List<Customer> consumers;

  Data({
    required this.billerCode,
    required this.billerName,
    required this.billerNameKh,
    required this.billerLogo,
    required this.subscribeRef,
    required this.consumers,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        billerCode: json["biller_code"] ?? '',
        billerName: json["biller_name"] ?? '',
        billerNameKh: json["biller_name_kh"] ?? '',
        billerLogo: json["biller_logo"] ?? '',
        subscribeRef: json["subscribe_ref"] ?? '',
        consumers: (json["consumers"] as List<dynamic>?)
                ?.map((x) => Customer.fromJson(x))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        "biller_code": billerCode,
        "biller_name": billerName,
        "biller_name_kh": billerNameKh,
        "biller_logo": billerLogo,
        "subscribe_ref": subscribeRef,
        "consumers": List<dynamic>.from(consumers.map((x) => x.toJson())),
      };
}

class Customer {
  final String consumerCode;
  final String consumerName;
  final String consumerNameLatin;
  final String additionalInformation;

  Customer({
    required this.consumerCode,
    required this.consumerName,
    required this.consumerNameLatin,
    required this.additionalInformation,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        consumerCode: json["consumer_code"] ?? '',
        consumerName: json["consumer_name"] ?? '',
        consumerNameLatin: json["consumer_name_latin"] ?? '',
        additionalInformation: json["additional_information"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "consumer_code": consumerCode,
        "consumer_name": consumerName,
        "consumer_name_latin": consumerNameLatin,
        "additional_information": additionalInformation,
      };
}
