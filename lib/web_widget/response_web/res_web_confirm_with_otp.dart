import 'package:deep_link/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class ResWebConfirmWithOPT extends StatelessWidget {
  const ResWebConfirmWithOPT({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: CONST.backColor,
        centerTitle: false,
        title:  Text("Bank Name",style: TextStyle(color: CONST.white),),
      ),
      body: SingleChildScrollView(
        physics:const BouncingScrollPhysics(),
        child: Container(
          color: CONST.backColor,
          alignment: Alignment.center,
          padding:  EdgeInsets.only(top: 20,bottom: 40,right: MediaQuery.sizeOf(context).width*0.1,left: MediaQuery.sizeOf(context).width*0.1),
          child: Container(
            decoration: BoxDecoration(
                 color: CONST.white,
                 borderRadius: BorderRadius.circular(5)
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20,bottom: 20),
              child:
                  Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset("asset/shop.png",height: 40,width: 40,),
                          const SizedBox(width: 10,),
                          const Text("Shop Name",style: TextStyle(fontSize: 18),)
                        ],
                      ),
                      const SizedBox(height: 40,),
                       Container(
                         alignment: Alignment.center,  
                         child:  Column(
                           mainAxisSize: MainAxisSize.min,
                           children: [
                             const Text("Amount to pay",style: TextStyle(fontSize: 18),),
                              const SizedBox(height: 15,),
                             RichText(text: TextSpan(
                               text: '105,800',
                               style: TextStyle(fontSize: 30,color: CONST.fontColor,fontWeight: FontWeight.bold),
                               children: [
                                 TextSpan(
                                   text: '  KHR',
                                   style: TextStyle(fontSize: 18,color: CONST.fontColor)
                                 )
                               ]
                             ))
                           ],
                         ),
                       ),
                      const SizedBox(height: 40,),
                      Container(
                        width: MediaQuery.sizeOf(context).width*0.7,
                        decoration: BoxDecoration(
                          color: CONST.backColor,
                          borderRadius: BorderRadius.circular(5)
                        ),
                        padding:const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Original amount",style: TextStyle(color: CONST.white),),
                                Text("105,800 KHR",style: TextStyle(color: CONST.white),)
                              ],
                            ),
                            const SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Convinience fee",style: TextStyle(color: CONST.white),),
                                Text("800 KHR",style: TextStyle(color: CONST.white),)
                              ],
                            ),
                            const SizedBox(height: 10,),
                            const Divider(thickness: 1,),
                            const SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Total amount",style: TextStyle(color: CONST.white),),
                                Text("105,800 KHR",style: TextStyle(color: CONST.white),)
                              ],
                            ),
                          
                          ],
                        )
                  ),
                   SizedBox(
                    width: MediaQuery.sizeOf(context).width*0.7,
                    height: 60,
                    child: const  Divider(
                      thickness: 1,
                    ),
                  ),
                  Column(
                    children: [
                      const Text("OTP Verification",style: TextStyle(fontSize: 22),),
                      const SizedBox(height: 20,),
                      const Text("OTP was sent to 010****99"),
                      const SizedBox(height: 10,),
                      RichText(
                        text:const TextSpan(
                          text: "DON'T see OTP?",
                          children: [
                            TextSpan(
                              text: '   Resend',
                              style: TextStyle(color: Colors.blueAccent)
                            )
                          ]
                        ) ),
                      const SizedBox(height:10 ,),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 4,right: 4),
                            child: SizedBox(
                              width: 60,
                              height: 60,
                              child: TextFormField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(1)
                                ],
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5)
                                  )
                                ),
                              )
                              ),
                          ),
                            Padding(
                              padding: const EdgeInsets.only(left: 4,right: 4),
                              child: SizedBox(
                              width: 60,
                              height: 60,
                              child: TextFormField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(1)
                                ],
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5)
                                  ),
                                ),
                              )
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 4,right: 4),
                              child: SizedBox(
                              width: 60,
                              height: 60,
                              child: TextFormField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(1)
                                ],
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5)
                                  )
                                ),
                              )
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 4,right: 4),
                              child: SizedBox(
                              width: 60,
                              height: 60,
                              child: TextFormField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(1)
                                ],
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5)
                                  )
                                ),
                              )
                              ),
                            ),
                        ],
                      ),
      
                      GestureDetector(
                        onTap: (){
                            context.goNamed('success');
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: MediaQuery.sizeOf(context).width*0.7,
                          height: 50,
                          decoration: BoxDecoration(
                            color: CONST.backColor
                          ),
                          child: Text("Continue",style: TextStyle(color: CONST.white),),
                        ),
                      )
                    ],
                  )
                 ],
              ),
            ),
          ),
        ),
      )
    );
  }
}