String domain = 'https://1f14adeb-5ea2-4646-897c-4b3a6581c657.mock.pstmn.io';
String subscriptionDetail = '/direct_debit/subscription/detail';
String consumerAccount = '/direct_debit/getconsumer';

String getSubscriptionDetailUrl = domain + subscriptionDetail;
String getConsumerAccountUrl = domain + consumerAccount;

String generateTokenUrl =
    'http://localhost:5322/directdebit/generate_subscribe_token';
String token = '47292bfb76de468c9d76dcc88cd6eb60';

String subscribeUrl = 'http://localhost:5322/directdebit/subscribe';
