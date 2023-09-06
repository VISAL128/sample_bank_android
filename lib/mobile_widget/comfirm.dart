import 'package:deep_link/const.dart';
import 'package:deep_link/mobile_widget/pin_screen.dart';
import 'package:flutter/material.dart';

class ConfirmScreen extends StatelessWidget {

  TextEditingController _controller=TextEditingController();

  // _showDialog(BuildContext context){
  //   return showDialog(
  //   context: context, 
  //   builder: (context){
  //     return const AlertDialog(
  //       title: Text("Success"),
  //       content: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //             Padding(
  //               padding: EdgeInsets.only(left: 10,right: 10),
  //               child: SingleChildScrollView(
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     Text("Transaction Date"),
  //                     Text("Sep,23,2019 3:00 PM")
  //                   ],
  //                 ),
  //               ),
  //             )
  //         ],

  //       ),
  //     );
  //   }
  //   );
  //}


  @override
  Widget build(BuildContext context) {
    _controller.text="039038300";
    return  Scaffold(
      appBar: AppBar(
        backgroundColor:CONST.backColor,
        elevation: 0,
        title:const Text("Bank Name")
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                          alignment: Alignment.center,
                          padding:const EdgeInsets.only(top: 10,bottom: 50),
                          decoration: BoxDecoration(
                            color: CONST.backColor,
                          ),
                          child:  Column(
                            children: [
                              const SizedBox(
                                height: 20,
                              ),
                             const Image(
                                  height: 80,
                                  width: 80,
                                  image: AssetImage("asset/shop.png")),
                             const  SizedBox(
                                height: 10,
                              ),
                              Text(
                                "Shop Name",
                                style: TextStyle(fontSize: 16,color: CONST.white),
                              )
                            ],
                          ),
                        ),
                  const SizedBox(height: 10,),
                  Padding(
                    padding: const  EdgeInsets.only(left: 10,right: 10),
                    child:  Align(
                      alignment: Alignment.centerLeft,
                      child:  Text("Select account",style: TextStyle(color: CONST.fontColor,fontWeight: FontWeight.w500),)
                      ),
                  ),
                  Padding(
                    padding:  const EdgeInsets.only(left: 10,right: 10,top: 8.0),
                    child:  SizedBox(
                      height: 50,
                      child: TextField(
                        readOnly: true,
                        textAlign: TextAlign.end,
                        controller: _controller,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 10,),
                  Padding(
                   padding:  const EdgeInsets.only(left: 10,right: 10),
                   child:  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Original Amount ",style: TextStyle(color: CONST.fontColor,fontWeight: FontWeight.w500),),
                        Text("20000",style: TextStyle(color: CONST.fontColor))
                      ],
                    ),
                 ),
                  const SizedBox(height: 10,),
                   Padding(
                    padding: const EdgeInsets.only(left: 10,right: 10),
                    child:  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Convinien Fee",style: TextStyle(color: CONST.fontColor,fontWeight: FontWeight.w500)),
                        Text("800",style: TextStyle(color: CONST.fontColor))
                      ],
                    ),
                  ),
                const SizedBox(height: 10,),
                const Divider(thickness: 1,),
                  Padding(
                    padding: const EdgeInsets.only(left: 10,right: 10),
                    child:  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total Amount",style: TextStyle(color: CONST.fontColor,fontWeight: FontWeight.w500)),
                        Text("20800",style: TextStyle(color: CONST.fontColor))
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
       
          Padding(
            padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10),
            child: SafeArea(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PinScreen()));
                },
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  width: MediaQuery.sizeOf(context).width,
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: CONST.backColor,
                      ),  
                  child: Text("CONFIRM",style: TextStyle(color: CONST.white,fontSize: 16),),
                ))
              ),
          )
        ],
      ),
    );
  }
}