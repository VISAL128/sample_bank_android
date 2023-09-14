import 'package:deep_link/model/new_model_test.dart';
import 'package:deep_link/web_widget/response_web/res_web_confirm.dart';
import 'package:deep_link/web_widget/web_confrim.dart';
import 'package:flutter/material.dart';

class WebResponsive extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context,constraints){
          if(constraints.maxWidth > 840){ 
            return  WebConfirm();
          }
          else{
            return ResWebConfirm();
          }
        }
        ),
    );
  }
}