import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/confirmation_page.dart';
import 'package:travel_app/pages/home/home_page.dart';
import 'package:travel_app/pages/home/payment_page.dart';

class PaymentMethodPage extends StatefulWidget {
  const PaymentMethodPage({super.key});

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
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
      ),
      body: Padding(
        padding: .all(20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              "Payment Method".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Container(
              width: double.infinity,
              height: 230,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3CC8F0), Color(0xFF7EE8C8)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 25, top: 25),
                    child: Text(
                      "VISA",
                      style: GoogleFonts.ubuntu(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    child: Text(
                      "••••  ••••  ••••  3090",
                      style: GoogleFonts.ubuntu(
                        color: Colors.white,
                        fontSize: 30,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Container(
                    height: 70,
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "EXP DATE",
                              style: GoogleFonts.ubuntu(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "09/24",
                              style: GoogleFonts.ubuntu(
                                color: Colors.white,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "CVV NUM",
                              style: GoogleFonts.ubuntu(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "657",
                              style: GoogleFonts.ubuntu(
                                color: Colors.white,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 35),
            Text(
              "Voucher".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Card(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.container(context),
                  border: .all(color: AppTheme.titleText(context)),
                  borderRadius: .all(.circular(15)),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          "APPLIED VOUCHER CODE".tr(),
                          style: GoogleFonts.ubuntu(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.close, size: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "Lindborcay".tr(),
                          style: GoogleFonts.ubuntu(
                            fontSize: 20,
                            fontWeight: .bold,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        SizedBox(width: 10),
                        Card(
                          color: Colors.green,
                          child: Padding(
                            padding: EdgeInsets.all(7),
                            child: Text(
                              "25% off".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 250),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ConfirmationPage()),
                  );
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(20),
                        ),
                        child: Container(
                          color: AppTheme.scaffold(context),
                          height: 650,
                          width: double.infinity,
                          padding: .all(20),
                          child: Column(
                            crossAxisAlignment: .center,
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 250,
                              ),
                              SizedBox(height: 30),
                              Text(
                                "Congratulations!".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontSize: 25,
                                  fontWeight: .bold,
                                  color: AppTheme.titleText(context),
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                "Your tour has been booked! You will".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontSize: 17,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "get your tickets on your mail or".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontSize: 17,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "chek your profile".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontSize: 17,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 40),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => HomePage(),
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
                                        "Go Back Home".tr(),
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
                              SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      color: Colors.blue.withOpacity(0.1),
                                      borderRadius: .circular(50),
                                    ),
                                    child: Container(
                                      alignment: .center,
                                      child: Text(
                                        "View E-Receipt".tr(),
                                        style: GoogleFonts.ubuntu(
                                          fontSize: 20,
                                          fontWeight: .bold,
                                          color: Colors.blue,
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
                        ),
                      );
                    },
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
                      "Confirm".tr(),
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
