import 'dart:io';

import 'package:deep_link/const.dart';
import 'package:deep_link/screenshot_widget/screenshot.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class WebSuccess extends StatelessWidget {

  ScreenshotController screenshotController=ScreenshotController();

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
      body: Container(
        color: CONST.backColor,
        padding:  EdgeInsets.only(
          top: 20,
          bottom: 40,
          right: MediaQuery.sizeOf(context).width*0.1,
          left: MediaQuery.sizeOf(context).width*0.1),
        child: Container(
          decoration: BoxDecoration(
               color: CONST.white,
               borderRadius: BorderRadius.circular(5)
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 20,bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      Row(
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
                           children: [
                              const SizedBox(height: 15,),
                              RichText(text: TextSpan(
                               text: '-105,800',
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
                      const SizedBox(height: 50,),
                      Container(
                        width: MediaQuery.sizeOf(context).width*0.3,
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
                        
                      )
                    ],
                  ),
                ),
                const VerticalDivider(
                  thickness: 1,
                ),
                Column(
                  children: [
                    Image.asset("asset/check.png",height: 60,width: 60,),
                    const SizedBox(height: 20,),
                    Text("Success",style: TextStyle(fontSize: 22,color: CONST.fontColor),),
                    const SizedBox(height:10 ,),
                    Text("Thank you for your payment",style: TextStyle(color: CONST.fontColor),),
                    const SizedBox(height: 40,),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                    
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("Transaction Date",style: TextStyle(color: CONST.fontColor),),
                          Text("01/08/2023 04:30 PM",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                     SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("Reference number",style: TextStyle(color: CONST.fontColor),),
                          Text("8394894894",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                     SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("From account",style: TextStyle(color: CONST.fontColor),),
                          Text("039 389 489",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                     SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("Original amount",style: TextStyle(color: CONST.fontColor),),
                          Text("105,800 KHR",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                     SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("Convinience fee",style: TextStyle(color: CONST.fontColor),),
                          Text("800 KHR",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
                     SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text("Total amount",style: TextStyle(color: CONST.fontColor),),
                          Text("105,800 KHR",style: TextStyle(color: CONST.fontColor),)
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width*0.3,
                      height: 20,
                    child:const Divider(),
                    ),
            
                    const SizedBox(
                      height: 20,
                    ),
            
                    Row(
                      children: [
                        IconButton(
                          onPressed: () async{
                              // screenshotController.captureFromWidget(
                              //   const ScreenShotWidget()
                              // ).then((image) async{
                              //     final directory = await getApplicationDocumentsDirectory();
                              //     final file = File('${directory.path}/imagechapture.png');
                              //     await file.writeAsBytes(image);

                              //     print('===================>${file.path}');
                              // });

                          },
                         icon: Icon(Icons.file_download_outlined,color: CONST.backColor.withOpacity(0.8),)
                         ),
                         const SizedBox(width: 20,),
                         IconButton(
                          onPressed: (){
                            //share image

                              
                          },
                         icon: Icon(Icons.share_outlined,color: CONST.backColor.withOpacity(0.8),)
                         ),
                      ],
                    ),
            
            
                    const SizedBox(height: 20,),
            
                    GestureDetector(
                      onTap: (){
                        
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: MediaQuery.sizeOf(context).width*0.3,
                        height: 50,
                        decoration: BoxDecoration(
                          color: CONST.backColor
                        ),
                        child: Text("Done",style: TextStyle(color: CONST.white),),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}