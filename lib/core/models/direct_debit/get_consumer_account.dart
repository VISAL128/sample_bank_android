import 'dart:convert';

List<BankAccount> bankAccountFromJson(String str) => List<BankAccount>.from(
    json.decode(str).map((x) => BankAccount.fromJson(x)));

String bankAccountToJson(List<BankAccount> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class BankAccount {
  final int id;
  final String accountNumber;
  final String currency;

  BankAccount({
    required this.id,
    required this.accountNumber,
    required this.currency,
  });

  factory BankAccount.fromJson(Map<String, dynamic> json) => BankAccount(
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
