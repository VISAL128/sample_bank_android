import 'package:deep_link/core/api/direct_debit/request_api.dart';
import 'package:deep_link/core/models/direct_debit/get_consumer_account.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_response.dart';

import 'package:deep_link/core/provider/direct_debit_provider.dart';
import 'package:deep_link/presentation/widgets/account_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:universal_platform/universal_platform.dart';

// ignore: must_be_immutable
class SubscriptionScreen extends StatefulWidget {
  final String subscriptionNo;
  final String billerCode;
  SubscriptionScreen(
      {super.key, required this.subscriptionNo, required this.billerCode});

  late String consumerCode;
  late String refNo;
  late String subscribeDate;
  bool isLoading = false;

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  Future<List<BankAccount>>? consumerAccount;

  @override
  void initState() {
    super.initState();
    //subscriptionDetailFuture = getDetail();
    consumerAccount = getBankAccountAsync();
  }

  // Future<GetSubscriptionDetail?> getDetail() async {
  //   final model =
  //       GetSubscritptionRequest(subscriptionNo: widget.subscriptionId);
  //   return await getSubscriptionDetailAsync(model);
  // }

  Future<List<BankAccount>> getConsumerAccount() async {
    return await getBankAccountAsync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        title: const Text('Auto Direct Debit'),
      ),
      body: ChangeNotifierProvider(
        create: (_) => DirectDebitProvider(),
        child: Consumer<DirectDebitProvider>(
          builder: (context, provider, child) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    'Select your account to make auto payment',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    child: FutureBuilder(
                        future: consumerAccount,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (snapshot.hasError ||
                              snapshot.data == null) {
                            return Container(
                              alignment: Alignment.center,
                              child: const Text("No Data Found"),
                            );
                          } else {
                            return UniversalPlatform.isWeb
                                ? Align(
                                    alignment: Alignment.topCenter,
                                    child: Container(
                                        padding: const EdgeInsets.all(20.0),
                                        decoration: BoxDecoration(
                                            color: Colors.white54,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 2))
                                            ]),
                                        height: 680,
                                        width: 450,
                                        child: _buildBankAccount(
                                            snapshot.data!, provider)))
                                : _buildBankAccount(snapshot.data!, provider);
                          }
                        }),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  IgnorePointer(
                    ignoring: provider.isIgnore,
                    child: SafeArea(
                      child: SizedBox(
                        height: 45,
                        width: 150,
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStatePropertyAll(
                              provider.isIgnore
                                  ? Colors.blueAccent.withOpacity(0.7)
                                  : Colors.blueAccent,
                            ),
                            foregroundColor: MaterialStatePropertyAll(
                              provider.isIgnore
                                  ? Colors.white.withOpacity(0.7)
                                  : Colors.white,
                            ),
                            shape: MaterialStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                          onPressed: () async {
                            var subRequest = SubscribeRequest(
                                accountId: provider.accountId,
                                subscriptionNo: widget.subscriptionNo,
                                subscribeRef: widget.subscriptionNo,
                                billerCode: widget.billerCode);

                            SubscribeResponse? resp;

                            try {
                              setState(() {
                                widget.isLoading = true;
                              });
                              resp = await subscribeAsync(subRequest);
                            } catch (ex) {
                              debugPrint(ex.toString());
                            } finally {
                              setState(() {
                                widget.isLoading = false;

                                debugPrint(resp!.message);
                                _buildDialog(
                                    context, widget.isLoading, resp.message);
                              });
                            }
                          },
                          child: widget.isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Center(
                                      child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  )))
                              : const Text(
                                  'Continue',
                                  style: TextStyle(color: Colors.white),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBankAccount(
      List<BankAccount> account, DirectDebitProvider provider) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: account.length,
      itemBuilder: (context, index) {
        widget.refNo = account[index].accountNumber;
        return GestureDetector(
          onTap: () {
            provider.onSelectedItem(index, account[index].id);
          },
          child: AccountItem(
            color: provider.selectedIndex == index
                ? Colors.greenAccent
                : Colors.transparent,
            accountNo: account[index].accountNumber,
            currency: account[index].currency,
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Container(
            width: 50,
            height: 50,
            color: Colors.white,
            child: Image.network(
              'https://d29jfpodya3rmu.cloudfront.net/static/images/b24_logo.png',
              filterQuality: FilterQuality.high,
              fit: BoxFit.contain,
              errorBuilder: (context, obj, stac) {
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Auto Direct Debit'),
          ],
        ),
      ],
    );
  }
}

_buildDialog(BuildContext context, bool loading, String message) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Container(
            padding: const EdgeInsets.all(20.0),
            alignment: Alignment.center,
            width: 60,
            height: 80,
            child: loading
                ? const CircularProgressIndicator()
                : Text(
                    message,
                    textAlign: TextAlign.center,
                  ),
          ),
        );
      });
}
