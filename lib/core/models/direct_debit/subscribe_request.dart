class SubscribeRequest {
  final String billerCode;
  final String refNo;
  final String subscribeRef;
  final String type;
  final String subscribeDate;
  final List<Detail> details;

  SubscribeRequest({
    required this.billerCode,
    required this.refNo,
    required this.subscribeRef,
    required this.type,
    required this.subscribeDate,
    required this.details,
  });
}

class Detail {
  final String consumerCode;
  final String subscribeToken;

  Detail({
    required this.consumerCode,
    required this.subscribeToken,
  });

  Map<String, dynamic> toJson() {
    return {
      'consumer_code': consumerCode,
      'subscribe_token': subscribeToken,
    };
  }
}
