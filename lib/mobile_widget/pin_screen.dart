
import 'dart:async';
import 'package:deep_link/const.dart';
import 'package:deep_link/mobile_widget/success.dart';
import 'package:flutter/material.dart';
import 'package:passcode_screen/passcode_screen.dart';


class PinScreen extends StatelessWidget {

final StreamController<bool> _verificationNotifier = StreamController<bool>.broadcast();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: PasscodeScreen(
          passwordDigits: 4,
          backgroundColor: CONST.backColor.withOpacity(0.9),
          title:const Text("Enter your PIN code to verify",style: TextStyle(fontSize: 20,color: Colors.white),), 
          passwordEnteredCallback: (pin){
            if(pin=="1234"){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const SuccessScreen()));   
            }
          }, 
          cancelButton: GestureDetector(
            onTap: ()=>Navigator.pop(context),
            child: Text("Cancel",style: TextStyle(color: CONST.white))), 
            deleteButton: Text("Delete",style: TextStyle(color: CONST.white),), 
            shouldTriggerVerification: _verificationNotifier.stream
          ),
      ),
    );
  }
}