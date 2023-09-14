
import 'package:deep_link/mobile_widget/mobile_comfirm.dart';
import 'package:deep_link/mobile_widget/mobile_pin_screen.dart';
import 'package:deep_link/mobile_widget/mobile_success.dart';
import 'package:deep_link/model/new_model_test.dart';
import 'package:deep_link/web_widget/main_responsive/web_responsive_confirm.dart';
import 'package:deep_link/web_widget/main_responsive/web_responsive_success.dart';
import 'package:deep_link/web_widget/main_responsive/web_responsive_with_otp.dart';
// import 'package:deep_link/web_widget/response_web/res_web_confirm.dart';
// import 'package:deep_link/web_widget/response_web/res_web_confirm_with_otp.dart';
// import 'package:deep_link/web_widget/response_web/res_web_success.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:url_strategy/url_strategy.dart';

void main() {
  //setPathUrlStrategy();
  runApp(MaterialApp.router(
    routerConfig: router,
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: 'RobotoMedium',
    ),
  ));
}

final router = GoRouter(
  routes: [
    GoRoute(
        path: '/',
        builder: (_, __) =>  Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title:const Text("Not Found"),
          ),
          body:const Center(
            child: Text("Page Not Found",style: TextStyle(fontSize: 22),),
          ),),
        routes: [
          GoRoute(
            path: 'checkout/:suburl',
            builder: (_,state)=>  WebResponsive()
            ),
          GoRoute(
              name: 'confirm',
              path: 'confirm',
              builder: (_, __) =>const  WebResponsiveWithOTP()),
          GoRoute(
              name: 'success',
              path: 'success',
              builder: (_, __) =>const  WebResponsiveSuccess()),
        ]),
  ],
);

// final router = GoRouter(
//   routes: [
//     GoRoute(
//         path: '/:suburl',
        
//         builder: (_, __) =>  MobileConfirmScreen(),
//         routes: [
//           GoRoute(
//               name: 'confirm',
//               path: 'confirm',
//               builder: (_, __) =>  MobilePinScreen()),
//           GoRoute(
//               name: 'success',
//               path: 'success',
//               builder: (_, __) =>  MobileSuccessScreen()),
//         ]),
//   ],
// );