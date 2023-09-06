
import 'dart:async';

import 'package:deep_link/success.dart';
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
          title:const Text("Enter Pin",style: TextStyle(fontSize: 30,color: Colors.white),), 
          passwordEnteredCallback: (pin){
            if(pin=="1234"){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const SuccessScreen()));   
            }
          }, 
          cancelButton: GestureDetector(
            onTap: ()=>Navigator.pop(context),
            child: const Text("Cancel")), 
            deleteButton: const Text("Delete"), 
            shouldTriggerVerification: _verificationNotifier.stream
          ),
      ),
    );
  }
}