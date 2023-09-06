import 'package:deep_link/comfirm.dart';
import 'package:deep_link/pin_screen.dart';
import 'package:deep_link/web_widget/web_confrim.dart';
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
       builder: (_, state) => const WebConfirm(),
       routes: [
         GoRoute(
           path: 'pin',
           builder: (_, __) => PinScreen()
         ),
       ],
     ),
   ],
 );