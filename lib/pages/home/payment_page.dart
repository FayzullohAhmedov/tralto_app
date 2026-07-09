import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/components/payment_selector.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/payment_method_page.dart';
import 'package:travel_app/pages/home/scan_card.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  int selectedPayment = 0;
  int selectedIndex = 0;

  Widget paymentItem({
    required int index,
    required String title,
    required String image,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        height: 80,
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppTheme.container(context),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: AppTheme.titleText(context)),
        ),
        child: Row(
          children: [
            Image.asset(image, width: 35, height: 35),
            SizedBox(width: 15),
            Text(
              title,
              style: GoogleFonts.ubuntu(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedIndex == index
                      ? Colors.blue
                      : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: selectedIndex == index
                  ? Center(
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        centerTitle: true,
        title: Text(
          "Payment".tr(),
          style: GoogleFonts.ubuntu(
            fontWeight: .bold,
            color: AppTheme.titleText(context),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ScanCard()),
              );
            },
            icon: Icon(Icons.document_scanner_outlined, color: Colors.orange),
          ),
        ],
      ),
      body: Padding(
        padding: .all(20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Payment Method".tr(),
                  style: GoogleFonts.ubuntu(
                    fontWeight: .bold,
                    fontSize: 25,
                    color: AppTheme.titleText(context),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          color: AppTheme.scaffold(context),
                          padding: .fromLTRB(20, 0, 20, 20),
                          height: 410,
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: .start,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Card Number".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontWeight: .bold,
                                  fontSize: 17,
                                  color: AppTheme.titleText(context),
                                ),
                              ),
                              SizedBox(height: 30),
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: "••••  ••••  ••••  9581",
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 25,
                                      vertical: 25,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: .circular(50),
                                      borderSide: BorderSide(
                                        color: Colors.grey,
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text(
                                          "Expires End".tr(),
                                          style: GoogleFonts.ubuntu(
                                            color: AppTheme.titleText(context),
                                            fontSize: 17,
                                            fontWeight: .bold,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        TextField(
                                          decoration: InputDecoration(
                                            hintText: "07/22",
                                            border: InputBorder.none,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                  horizontal: 25,
                                                  vertical: 25,
                                                ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: .circular(50),
                                              borderSide: BorderSide(
                                                color: Colors.grey,
                                                width: 1.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text(
                                          "CVV",
                                          style: GoogleFonts.ubuntu(
                                            color: AppTheme.titleText(context),
                                            fontSize: 17,
                                            fontWeight: .bold,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        TextField(
                                          decoration: InputDecoration(
                                            hintText: "581",
                                            border: InputBorder.none,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                  horizontal: 25,
                                                  vertical: 25,
                                                ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: .circular(50),
                                              borderSide: BorderSide(
                                                color: Colors.grey,
                                                width: 1.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 30),
                              Row(
                                crossAxisAlignment: .start,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: 24,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    "Save as a primary card".tr(),
                                    style: GoogleFonts.ubuntu(
                                      color: Colors.grey,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 30),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PaymentPage(),
                                      ),
                                    );
                                  },
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF29B6F6),
                                          Color(0xFF1976D2),
                                        ],
                                      ),
                                      borderRadius: .circular(50),
                                    ),
                                    child: Container(
                                      alignment: .center,
                                      child: Text(
                                        "Continue".tr(),
                                        style: GoogleFonts.ubuntu(
                                          fontSize: 20,
                                          fontWeight: .bold,
                                          color: Colors.white,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                  style:
                                      ElevatedButton.styleFrom(
                                        shape: StadiumBorder(),
                                        padding: EdgeInsets.zero,
                                        elevation: 6,
                                        shadowColor: Colors.blue.withOpacity(
                                          0.4,
                                        ),
                                      ).copyWith(
                                        backgroundColor:
                                            MaterialStateProperty.all(
                                              Colors.transparent,
                                            ),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Text(
                    "Add New Card".tr(),
                    style: GoogleFonts.ubuntu(fontSize: 25, color: Colors.blue),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            paymentItem(
              index: 0,
              title: "Apple Pay",
              image: "assets/images/img_1.png",
            ),
            SizedBox(height: 20),
            paymentItem(
              index: 1,
              title: "PayPal",
              image: "assets/images/img_1.png",
            ),
            SizedBox(height: 20),
            paymentItem(
              index: 2,
              title: "Google Pay",
              image: "assets/images/img_1.png",
            ),
            SizedBox(height: 35),
            Row(
              children: [
                Radio(
                  value: 0,
                  groupValue: selectedPayment,
                  onChanged: (value) {
                    setState(() {
                      selectedPayment = value!;
                    });
                  },
                ),
                Text(
                  "Pay by Debit/ Credit Card".tr(),
                  style: GoogleFonts.ubuntu(
                    color: AppTheme.titleText(context),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 80,
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: AppTheme.container(context),
                border: Border.all(color: AppTheme.titleText(context)),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                children: [
                  Image.asset("assets/images/img_1.png", width: 40),
                  SizedBox(width: 20),
                  Text(
                    "••••  ••••  ••••  9581",
                    style: GoogleFonts.ubuntu(
                      color: AppTheme.titleText(context),
                      fontWeight: .bold,
                      fontSize: 20,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Add Voucher".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 20,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 70,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "VOUCHER CODE".tr(),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 25),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 140,
                    height: 70,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffFBC64D),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(.circular(35)),
                        ),
                      ),
                      child: Text(
                        "Apply".tr(),
                        style: GoogleFonts.ubuntu(
                          fontWeight: .bold,
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 150),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentMethodPage(),
                    ),
                  );
                },
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF29B6F6), Color(0xFF1976D2)],
                    ),
                    borderRadius: .circular(50),
                  ),
                  child: Container(
                    alignment: .center,
                    child: Text(
                      "Continue".tr(),
                      style: GoogleFonts.ubuntu(
                        fontSize: 20,
                        fontWeight: .bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                style:
                    ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      padding: EdgeInsets.zero,
                      elevation: 6,
                      shadowColor: Colors.blue.withOpacity(0.4),
                    ).copyWith(
                      backgroundColor: MaterialStateProperty.all(
                        Colors.transparent,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
