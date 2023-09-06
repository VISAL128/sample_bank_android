import 'dart:io';

import 'package:deep_link/const.dart';
import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Scaffold(
        backgroundColor:CONST.backColor,
        body: Column(
          children: [ 
            const SizedBox(height: 20,),
             Expanded(
              child: Column(
                children: [
                Image.asset("asset/check.png",width: 80,height: 80,),
                const SizedBox(height: 20,),
                Text("Success",style: TextStyle(color: CONST.white),),
                const SizedBox(height: 10,),
                Text("Thank you for your payment",style: TextStyle(color: CONST.white),),
                const SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    padding:const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration:  BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: CONST.white
                    ),
                    child:  Column(
                      children: [
                        Image.asset("asset/shop.png",width: 60,height: 60,),
                        const SizedBox(height: 10,),
                        Text("Shop Name",style: TextStyle(color: CONST.fontColor),),
                        const SizedBox(height: 20,),
                        Text("-20800 KHR",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: CONST.fontColor),),
                        const SizedBox(height: 20,),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Transaction Date",style: TextStyle(color: CONST.fontColor)),
                            Text("Sep,23,2023 12:00 PM",style: TextStyle(color: CONST.fontColor))
                          ],
                        ),
                        const SizedBox(height: 10,),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Refference number",style: TextStyle(color: CONST.fontColor)),
                            Text("9038938739",style: TextStyle(color: CONST.fontColor))
                          ],
                        ),
                         const SizedBox(height: 10,),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Original amount",style: TextStyle(color: CONST.fontColor)),
                            Text("20000",style: TextStyle(color: CONST.fontColor))
                          ],
                        ),
                        const SizedBox(height: 10,),
                          Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Convineince fee",style: TextStyle(color: CONST.fontColor)),
                            Text("800",style: TextStyle(color: CONST.fontColor))
                          ],
                        ),
                        const SizedBox(height: 10,),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total amount",style: TextStyle(color: CONST.fontColor)),
                            Text("20800",style: TextStyle(color: CONST.fontColor))
                          ],
                        ),
                      ],
                    ),
                  ),
            ),
                ],
              )),
            Padding(
            padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10),
            child: SafeArea(
              child: GestureDetector(
                onTap: () {
                 exit(0);
                },
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  width: MediaQuery.sizeOf(context).width,
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: CONST.white,
                      ),  
                  child: Text("DONE",style: TextStyle(color: CONST.fontColor,fontSize: 16),),
                ))
              ),
          )
        ]),
      ),
    );
  }
}