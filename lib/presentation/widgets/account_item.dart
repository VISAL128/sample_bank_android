import 'package:flutter/material.dart';

class AccountItem extends StatelessWidget {
  final String accountNo;
  final String currency;
  final Color color;
  const AccountItem(
      {super.key,
      required this.accountNo,
      required this.color,
      required this.currency});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        height: 60,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6.0),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  blurRadius: 1,
                  color: Colors.black.withOpacity(0.1),
                  offset: const Offset(0, 2))
            ]),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                  color: color,
                  border: Border.all(width: 2, color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(50)),
            ),
            const SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Savings Account'),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      accountNo,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Text(' | '),
                    Text(
                      currency,
                      style: const TextStyle(fontWeight: FontWeight.w400),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
