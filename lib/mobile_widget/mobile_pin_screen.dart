
import 'package:deep_link/const.dart';
import 'package:deep_link/mobile_widget/mobile_success.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:vibration/vibration.dart';

class MobilePinScreen extends StatefulWidget {

  @override
  State<MobilePinScreen> createState() => _MobilePinScreenState();
}

class _MobilePinScreenState extends State<MobilePinScreen> {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: ScreenLock(
          secretsConfig: const SecretsConfig(
            padding: EdgeInsets.only(top: 30,bottom: 50),
            secretConfig: SecretConfig(
              borderSize: 2,
              size: 25
            )
          ),
          title: Text("Please enter PIN code",style: TextStyle(
            fontSize: 20,
            color: CONST.white
            ),),
          onCancelled: ()=>Navigator.pop(context),
          cancelButton: Text("Back",style: TextStyle(color: CONST.white),),
          deleteButton: Icon(Icons.backspace_outlined,color: CONST.white,size: 32,),
          correctString: '1234', 
          onError: (value) {
            Vibration.vibrate(duration: 150);
          },
          onUnlocked: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> MobileSuccessScreen()));
          },
          keyPadConfig: KeyPadConfig(
            buttonConfig: KeyPadButtonConfig(
              buttonStyle: OutlinedButton.styleFrom(
                foregroundColor: CONST.white
              ),
              fontSize: 30,
              backgroundColor:CONST.fontColor.withOpacity(0.2)
            )
          ),
          ),
          backgroundColor: CONST.backColor,
      ),
    );
  }
}