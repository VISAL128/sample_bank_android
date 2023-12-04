// ignore_for_file: depend_on_referenced_packages
import 'package:deep_link/presentation/screens/checkout_screen.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:package_info_plus/package_info_plus.dart';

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
          appBar: AppBar(
             actions: [
            Container(
              padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child:FutureBuilder<PackageInfo>(
                future: PackageInfo.fromPlatform(),
                builder: (context,snapshot){
                  if(snapshot.data !=null){
                      var packageInfo=snapshot.data!;
                      return Text("V${packageInfo.version}.${packageInfo.buildNumber}");
                  }
                  return const Text("V1.0.0.0");
                },
              )
            )
          ],
            title: const Text('Home Screen')),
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

/// FOR WEB
///
// final router = GoRouter(
//   routes: [
//     GoRoute(
//         path: '/',
//         builder: (_, __) => Scaffold(
//               appBar: AppBar(
//                 backgroundColor: CONST.white,
//                 centerTitle: true,
//                 title: const Text("Not Found"),
//               ),
//               body: const Center(
//                 child: Text(
//                   "Page Not Found",
//                   style: TextStyle(fontSize: 22),
//                 ),
//               ),
//             ),
//         routes: [
//           GoRoute(
//               path: 'checkout/:id',
//               builder: (_, state) {
//                 String id = state.pathParameters['id'].toString();
//                 return WebMainConfirm(suburl: id,);
//               }),
//           GoRoute(
//               name: 'confirm',
//               path: 'confirm',
//               builder: (_, __) => WebMainWithOTP()),
//           GoRoute(
//               name: 'success',
//               path: 'success',
//               builder: (_, __) => WebMainSuccess()),
//         ]),
//   ],
// );
