import 'package:deep_link/web_widget/response_web/res_web_success.dart';
import 'package:deep_link/web_widget/web_success.dart';
import 'package:flutter/material.dart';

class WebResponsiveSuccess extends StatelessWidget {
  const WebResponsiveSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context,constraints){
          if(constraints.maxWidth > 840){ 
            return const WebSuccess();
          }
          else{
            return const ResWebSuccess();
          }
        }
        ),
    );
  }
}