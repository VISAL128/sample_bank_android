class Transaction {
  String id;
  double? originalAmount;
  double? convenienceFeeAmount;
  double? sponsorFeeAmount;
  String feeChannel;
  double? totalAmount;
  String currency;
  String description;
  double? minAmount;
  double? maxAmount;
  String paymentToken;
  String redirectUrl;
  Transaction(
      {required this.id,
      required this.originalAmount,
      required this.convenienceFeeAmount,
      required this.sponsorFeeAmount,
      required this.feeChannel,
      required this.totalAmount,
      required this.currency,
      required this.description,
      required this.minAmount,
      required this.maxAmount,
      required this.paymentToken,
      required this.redirectUrl});

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
        id: json['id'],
        originalAmount: json['original_amount'] != null
            ? json['original_amount'].toDouble()
            : 0.0,
        convenienceFeeAmount: json['convenience_fee_amount'] != null
            ? json['convenience_fee_amount'].toDouble()
            : 0.0,
        sponsorFeeAmount: json['sponsor_fee_amount'] != null
            ? json['sponsor_fee_amount'].toDouble()
            : 0.0,
        feeChannel: json['fee_channel'],
        totalAmount: json['total_amount'] != null
            ? json['total_amount'].toDouble()
            : 0.0,
        currency: json['currency'],
        description: json['description'],
        minAmount: json['min'] != null ? json['min'].toDouble() : 0.0,
        maxAmount: json['max'] != null ? json['max'].toDouble() : 0.0,
        paymentToken: json['payment_token'],
        redirectUrl: json['redirect_url']);
  }
}
