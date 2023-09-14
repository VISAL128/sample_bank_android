import 'package:deep_link/api/authorizetoken.dart';
import 'package:deep_link/api/inquiry_request.dart';
import 'package:deep_link/const.dart';
import 'package:deep_link/model/inquriy_request_model.dart';
import 'package:deep_link/model/new_model_test.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WebConfirm extends StatelessWidget {
  final _controller = TextEditingController(text: "039 894 788");


  _buildLeftSideWidget(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "asset/shop.png",
              height: 40,
              width: 40,
            ),
            const SizedBox(
              width: 10,
            ),
            const Text(
              "Shop Name",
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
        const SizedBox(
          height: 40,
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Amount to pay",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(
              height: 15,
            ),
            RichText(
                text: TextSpan(
                    text: '105,800',
                    style: TextStyle(
                        fontSize: 30,
                        color: CONST.fontColor,
                        fontWeight: FontWeight.bold),
                    children: [
                  TextSpan(
                      text: '  KHR',
                      style: TextStyle(fontSize: 18, color: CONST.fontColor))
                ]))
          ],
        ),
        const SizedBox(
          height: 40,
        ),
        Container(
            width: MediaQuery.sizeOf(context).width * 0.3,
            decoration: BoxDecoration(
                color: CONST.backColor, borderRadius: BorderRadius.circular(5)),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Original amount",
                      style: TextStyle(color: CONST.white),
                    ),
                    Text(
                      "105,800 KHR",
                      style: TextStyle(color: CONST.white),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Convinience fee",
                      style: TextStyle(color: CONST.white),
                    ),
                    Text(
                      "800 KHR",
                      style: TextStyle(color: CONST.white),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Divider(
                  thickness: 1,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total amount",
                      style: TextStyle(
                        color: CONST.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "105,800 KHR",
                      style: TextStyle(
                        color: CONST.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ],
            )),
      ],
    );
  }

  _buildRightSideWidget(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Bank Account",
          style: TextStyle(fontSize: 22),
        ),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          height: 50,
          width: MediaQuery.sizeOf(context).width * 0.3,
          child: TextFormField(
            readOnly: true,
            controller: _controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        GestureDetector(
          onTap: () {
            context.goNamed('confirm');
          },
          child: Container(
            alignment: Alignment.center,
            width: MediaQuery.sizeOf(context).width * 0.3,
            height: 50,
            decoration: BoxDecoration(color: CONST.backColor),
            child: Text(
              "Continue",
              style: TextStyle(color: CONST.white),
            ),
          ),
        )
      ],
    );
  }

  void inquiryAsyn() async{
   await InquiryRequest.requestInquiry(InquiryRequestModel(currency: "KHR", customerCode: "397700001027", billCode: "397700001027"));
  }
  @override
  Widget build(BuildContext context) {
    inquiryAsyn();
    //AuthorizeToken.authorizeToken();
    //InquiryRequest.requestInquiry();
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: CONST.backColor,
          centerTitle: false,
          title: Text(
            "Bank Name",
            style: TextStyle(color: CONST.white),
          ),
        ),
        body: Stack(
          children: [
            Container(
              color: CONST.backColor,
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: 10,
                  bottom: 40,
                  left: MediaQuery.of(context).size.height * 0.15,
                  right: MediaQuery.of(context).size.height * 0.15),
              child: Container(
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 10, bottom: 10),
                decoration: BoxDecoration(
                    color: CONST.white, borderRadius: BorderRadius.circular(5)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //LeftSide Widget
                    _buildLeftSideWidget(context),

                    const VerticalDivider(
                      thickness: 1,
                    ),
                    //RightSide Widget
                    _buildRightSideWidget(context)
                  ],
                ),
              ),
            )
          ],
        ));
  }
}
