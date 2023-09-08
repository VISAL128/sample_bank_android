import 'package:deep_link/const.dart';
import 'package:deep_link/mobile_widget/mobile_pin_screen.dart';
import 'package:flutter/material.dart';

class MobileConfirmScreen extends StatelessWidget {
  final _controller = TextEditingController();

  _showBottomSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.center,
                  color: CONST.backColor,
                  height: 40,
                  child: Text(
                    "Please Select account",
                    style: TextStyle(color: CONST.white, fontSize: 18),
                  ),
                ),
                ListTile(
                  leading: Text(
                    "039038300",
                    style: TextStyle(color: CONST.fontColor, fontSize: 16),
                  ),
                  trailing: Icon(
                    Icons.radio_button_checked,
                    color: CONST.backColor,
                  ),
                ),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    _controller.text = "039038300";
    return Scaffold(
      appBar: AppBar(
          backgroundColor: CONST.backColor,
          elevation: 0,
          title: const Text("Bank Name",style: TextStyle(fontSize: 18),)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(top: 10, bottom: 50),
                    decoration: BoxDecoration(
                      color: CONST.backColor,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        const Image(
                            height: 60,
                            width: 60,
                            image: AssetImage("asset/shop.png")),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Shop Name",
                          style: TextStyle(fontSize: 16, color: CONST.white),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Column(children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Select account",
                          style: TextStyle(
                              color: CONST.fontColor,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(height: 10,),
                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          readOnly: true,
                          textAlign: TextAlign.end,
                          controller: _controller,
                          decoration: InputDecoration(
                              border:  OutlineInputBorder(
                                borderSide: BorderSide(
                                  color:CONST.backColor
                                  
                                )
                              ),
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    _showBottomSheet(context);
                                  },
                                  icon: const Icon(Icons.arrow_drop_down))),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Original Amount ",
                            style: TextStyle(
                                color: CONST.fontColor,
                                fontWeight: FontWeight.w500),
                          ),
                          Text("20000 KHR",
                              style: TextStyle(color: CONST.fontColor))
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Convinien Fee",
                              style: TextStyle(
                                  color: CONST.fontColor,
                                  fontWeight: FontWeight.w500)),
                          Text("800 KHR",
                              style: TextStyle(color: CONST.fontColor))
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Divider(
                        thickness: 1,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Amount",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: CONST.fontColor,
                                  fontWeight: FontWeight.w500)),
                          Text("20800 KHR",
                              style: TextStyle(
                                fontSize: 16,
                                color: CONST.fontColor,
                                fontWeight: FontWeight.bold
                                ))
                        ],
                      )
                    ]),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: SafeArea(
                child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MobilePinScreen()));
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
                      child: Text(
                        "CONFIRM",
                        style: TextStyle(color: CONST.white, fontSize: 16),
                      ),
                    ))),
          )
        ],
      ),
    );
  }
}
