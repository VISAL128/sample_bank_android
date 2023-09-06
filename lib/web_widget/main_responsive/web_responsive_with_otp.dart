import 'package:deep_link/web_widget/response_web/res_web_confirm_with_otp.dart';
import 'package:deep_link/web_widget/web_confirm_with_otp.dart';
import 'package:flutter/material.dart';

class WebResponsiveWithOTP extends StatelessWidget {
  const WebResponsiveWithOTP({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context,constraints){
          if(constraints.maxWidth > 840){ 
            return const WebConfrimWithOTP();
          }
          else{
            return const ResWebConfirmWithOPT();
          }
        }
        ),
    );
  }
}