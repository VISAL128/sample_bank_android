class SubscribeRequest {
  final int accountId;
  final String subscriptionNo;
  final String subscribeRef;
  final String billerCode;

  SubscribeRequest({
    required this.accountId,
    required this.subscriptionNo,
    required this.subscribeRef,
    required this.billerCode,
  });
}
