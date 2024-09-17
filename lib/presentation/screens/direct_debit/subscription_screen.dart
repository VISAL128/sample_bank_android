import 'package:deep_link/core/api/direct_debit/request_api.dart';
import 'package:deep_link/core/helper/date_time_format.dart';
import 'package:deep_link/core/models/direct_debit/generate_subscribe_token_request.dart';
import 'package:deep_link/core/models/direct_debit/get_consumer_account.dart';
import 'package:deep_link/core/models/direct_debit/get_subscription_detail_respone.dart';
import 'package:deep_link/core/models/direct_debit/get_subscritption_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_request.dart';
import 'package:deep_link/core/models/direct_debit/subscribe_response.dart';
import 'package:deep_link/core/provider/direct_debit_provider.dart';
import 'package:deep_link/presentation/widgets/account_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:universal_platform/universal_platform.dart';

// ignore: must_be_immutable
class SubscriptionScreen extends StatefulWidget {
  final String subscriptionId;
  SubscriptionScreen({super.key, required this.subscriptionId});

  late String billerCode;
  late String consumerCode;
  late String refNo;
  late String subscribeDate;
  bool isLoading = false;

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  Future<GetSubscriptionDetail?>? subscriptionDetailFuture;
  Future<ConsumerAccount?>? consumerAccount;

  @override
  void initState() {
    super.initState();
    subscriptionDetailFuture = getDetail();
    consumerAccount = getConsumerAccountAsync();
  }

  Future<GetSubscriptionDetail?> getDetail() async {
    final model =
        GetSubscritptionRequest(subscriptionNo: widget.subscriptionId);
    return await getSubscriptionDetailAsync(model);
  }

  Future<ConsumerAccount?> getConsumerAccount() async {
    return await getConsumerAccountAsync();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GetSubscriptionDetail?>(
      future: subscriptionDetailFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Dialog(
            backgroundColor: Colors.transparent,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Error'),
            ),
            body: Center(
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        } else if (!snapshot.hasData || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('No Data'),
            ),
            body: const Center(
              child: Text('No subscription details available.'),
            ),
          );
        }

        final detail = snapshot.data!;
        return Scaffold(
          appBar: AppBar(
            elevation: 1,
            title: Text('${detail.data.billerName} - Auto Direct Debit'),
          ),
          body: ChangeNotifierProvider(
            create: (_) => DirectDebitProvider(),
            child: Consumer<DirectDebitProvider>(
              builder: (context, provider, child) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildHeader(detail),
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
                              } else {
                                var account = snapshot.data!.data;
                                widget.billerCode = detail.data.billerCode;
                                widget.consumerCode =
                                    detail.data.consumers[0].consumerCode;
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
                                                      offset:
                                                          const Offset(0, 2))
                                                ]),
                                            height: 680,
                                            width: 450,
                                            child: _buildBankAccount(
                                                account, provider)))
                                    : _buildBankAccount(account, provider);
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
                                backgroundColor: WidgetStatePropertyAll(
                                  provider.isIgnore
                                      ? Colors.blueAccent.withOpacity(0.7)
                                      : Colors.blueAccent,
                                ),
                                foregroundColor: WidgetStatePropertyAll(
                                  provider.isIgnore
                                      ? Colors.white.withOpacity(0.7)
                                      : Colors.white,
                                ),
                                shape: WidgetStatePropertyAll(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                              onPressed: () async {
                                var subscribeDate = dateTimeFormat();
                                var model = GenerateSubscribeTokenRequest(
                                    billerCode: widget.billerCode,
                                    consumerCode: widget.consumerCode,
                                    refNo: widget.refNo,
                                    subscribeDate: subscribeDate);

                                var generateTokenResponse =
                                    await generateTokenAsync(model);

                                debugPrint(generateTokenResponse!.code);

                                var detailModel = [
                                  Detail(
                                      consumerCode: widget.consumerCode,
                                      subscribeToken:
                                          generateTokenResponse.data.token)
                                ];

                                var subscribeModel = SubscribeRequest(
                                    billerCode: widget.billerCode,
                                    refNo: widget.refNo,
                                    subscribeRef: widget.subscriptionId,
                                    type: 'biller',
                                    subscribeDate: subscribeDate,
                                    details: detailModel);

                                SubscribeResponse? response;
                                try {
                                  setState(() {
                                    widget.isLoading = true;
                                  });
                                  response =
                                      await subscribeAsync(subscribeModel);
                                } catch (ex) {
                                  debugPrint(ex.toString());
                                } finally {
                                  debugPrint("Succcess");
                                  setState(() {
                                    widget.isLoading = false;
                                  });
                                }
                                _buildDialog(
                                    // ignore: use_build_context_synchronously
                                    context,
                                    widget.isLoading,
                                    response!.messageKh);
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
      },
    );
  }

  Widget _buildBankAccount(List<Datum> account, DirectDebitProvider provider) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: account.length,
      itemBuilder: (context, index) {
        widget.refNo = account[index].accountNumber;
        return GestureDetector(
          onTap: () {
            provider.onSelectedItem(index);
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

  Widget _buildHeader(GetSubscriptionDetail model) {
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
              model.data.billerLogo,
              filterQuality: FilterQuality.high,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${model.data.billerName} - Auto Direct Debit'),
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
            child: loading ? const CircularProgressIndicator() : Text(message),
          ),
        );
      });
}
