// ignore_for_file: depend_on_referenced_packages

import 'package:deep_link/presentation/screens/checkout_screen.dart';
import 'package:deep_link/presentation/screens/direct_debit/subscription_screen.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:package_info_plus/package_info_plus.dart';

// androids

void main() {
  usePathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  PackageInfo.fromPlatform();
  return runApp(MaterialApp.router(
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    theme: ThemeData(fontFamily: 'RobotoMedium'),
  ));
}

/// This handles '/' and '/details'.
/// FOR MOBILE
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) {
        return Scaffold(
          appBar: AppBar(actions: [
            Container(
                padding: const EdgeInsets.only(right: 10),
                alignment: Alignment.centerRight,
                child: FutureBuilder<PackageInfo>(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    if (snapshot.data != null) {
                      var packageInfo = snapshot.data!;
                      return Text(
                          "V${packageInfo.version}.${packageInfo.buildNumber}");
                    }
                    return const Text("V1.0.0.0");
                  },
                ))
          ], title: const Text('Home Screen')),
          body: const Center(
            child: Text("Welcome to Home Screen"),
          ),
        );
      },
    ),
    GoRoute(
      path: '/checkout/:id',
      builder: (_, state) {
        String id = state.pathParameters["id"].toString();
        return MobileConfirmScreen(
          id,
        );
      },
    ),
    GoRoute(
      path: '/subscribe/:billerCode/:subscribeNo',
      builder: (_, state) {
        final billerCode = state.pathParameters["billerCode"].toString();
        final subscribeNo = state.pathParameters["subscribeNo"].toString();
        return SubscriptionScreen(
          subscriptionNo: subscribeNo,
          billerCode: billerCode,
        );
      },
    ),
    GoRoute(
      path: '/detail',
      builder: (_, state) {
        //String id = state.pathParameters["id"].toString();
        return Scaffold(
          appBar: AppBar(title: const Text('Detail Screen')),
          body: const Center(
            child: Text("Welcome to Detail Screen"),
          ),
        );
      },
    )
  ],
);
