import 'package:deep_link/api/inquiry_request.dart';
import 'package:deep_link/api/submit_payment.dart';
import 'package:deep_link/const.dart';
import 'package:deep_link/mobile_widget/mobile_pin_screen.dart';
import 'package:deep_link/model/confirm_request_model.dart';
import 'package:deep_link/model/enum.dart';
import 'package:deep_link/model/inquiry_response_model.dart';
import 'package:deep_link/model/inquriy_request_model.dart';
import 'package:flutter/material.dart';

class MobileConfirmScreen extends StatefulWidget {
  @override
  State<MobileConfirmScreen> createState() => _MobileConfirmScreenState();
}

class _MobileConfirmScreenState extends State<MobileConfirmScreen> {
  final _controller = TextEditingController(text: BankAccountNumber.firstAccount);

  bool _isFirstBankAccountSelected=true;
  bool _isSecondBankAccountSelected=false;
  bool _isThirdBankAccountSelected=false;


  
  // final _bankAccountNumber=BankAccountNumber();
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
                GestureDetector(
                  child: ListTile(
                    leading: Text(
                      BankAccountNumber.firstAccount,
                      style: TextStyle(color: CONST.fontColor, fontSize: 16),
                    ),
                    trailing: Icon(
                      Icons.radio_button_checked,
                      color:_isFirstBankAccountSelected? CONST.backColor :Colors.grey,
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      //////////////////////////////
                      _controller.text=BankAccountNumber.firstAccount;
                      _isFirstBankAccountSelected=true;
                      _isSecondBankAccountSelected=false;
                      _isThirdBankAccountSelected=false;
                    });
                    Navigator.pop(context);
                  },
                ),
                GestureDetector(
                  child: ListTile(
                    leading: Text(
                      BankAccountNumber.secondAccount,
                      style: TextStyle(color: CONST.fontColor, fontSize: 16),
                    ),
                    trailing:  Icon(
                      Icons.radio_button_checked,
                      color:_isSecondBankAccountSelected? CONST.backColor : Colors.grey,
                    ),
                  ),
                  onTap: (){
                    setState(() {
                      //////////////////////
                      _controller.text=BankAccountNumber.secondAccount;
                      _isSecondBankAccountSelected=true;
                      _isFirstBankAccountSelected=false;
                      _isThirdBankAccountSelected=false;
                    });
                    Navigator.pop(context);
                  },
                ),
                GestureDetector(
                  child: ListTile(
                    leading: Text(
                      BankAccountNumber.thirdAccount,
                      style: TextStyle(color: CONST.fontColor, fontSize: 16),
                    ),
                    trailing:  Icon(
                      Icons.radio_button_checked,
                      color:_isThirdBankAccountSelected? CONST.backColor :Colors.grey,
                    ),
                  ),
                  onTap: (){
                    setState(() {
                      //////////////////////////
                      _controller.text=BankAccountNumber.thirdAccount;
                      _isThirdBankAccountSelected=true;
                      _isFirstBankAccountSelected=false;
                      _isThirdBankAccountSelected=false;
                    });
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          );
        });
  }
 
  void inquiryConfirmPayment() async{
    InquiryRequestModel inquiryRequestModel=InquiryRequestModel(
      currency: "KHR", 
      customerCode: "customerCode", 
      billCode: "billCode");
    var inquiry =await InquiryRequest.requestInquiry(inquiryRequestModel);
    ConfirmRequestModel confirmRequestModel=ConfirmRequestModel(
      billCode: "", 
      customerCode: "customerCode", 
      billAmount: 0, 
      totalAmount: 0, 
      currency: "currency", 
      paymentToken: "paymentToken", 
      paymentBy: "paymentBy", 
      paymentAccount: "paymentAccount", 
      paymentType: "paymentType", 
      refNo: "refNo", 
      note: "note", 
      paymentAccountName: "paymentAccountName", 
      paymentAccountPhoneNumber: "paymentAccountPhoneNumber", 
      paymentFee: 0,
      paymentChannel: "paymentChannel", 
      paymentFeeChargeBy: "paymentFeeChargeBy");


  }
 
  @override
  void initState(){
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
