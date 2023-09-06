import 'package:deep_link/web_widget/main_responsive/web_responsive_confirm.dart';
import 'package:deep_link/web_widget/response_web/res_web_confirm.dart';
import 'package:deep_link/web_widget/response_web/res_web_confirm_with_otp.dart';
import 'package:deep_link/web_widget/response_web/res_web_success.dart';
import 'package:deep_link/web_widget/web_confirm_with_otp.dart';
import 'package:deep_link/web_widget/web_confrim.dart';
import 'package:deep_link/web_widget/main_responsive/web_responsive_success.dart';
import 'package:deep_link/web_widget/main_responsive/web_responsive_with_otp.dart';
import 'package:deep_link/web_widget/web_success.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_strategy/url_strategy.dart';

void main(){
  setPathUrlStrategy();
  runApp(
    MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'RobotoMedium',
        
      ),
      ));
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(fontFamily: 'Roboto'),
//       home: const Home(),
//     );
//   }
// }

final router=GoRouter(
   routes: [
     GoRoute(
       path: '/',
       builder: (_, state) => const WebResponsive(),
       routes: [
         GoRoute(
            name: 'confirm',
            path: 'confirm',
           builder: (_, __) =>const WebResponsiveWithOTP()
         ),
         GoRoute(
          name: 'success',
          path: 'success',
          builder: (_, __)=> const WebResponsiveSuccess()
         ),
         
       ],
     ),
   ],
 );