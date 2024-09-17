class GenerateSubscribeTokenRequest {
  final String billerCode;
  final String consumerCode;
  final String refNo;
  final String subscribeDate;

  GenerateSubscribeTokenRequest(
      {required this.billerCode,
      required this.consumerCode,
      required this.refNo,
      required this.subscribeDate});
}
