import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/payment_page.dart';

class SelectConfirmationPage extends StatefulWidget {
  const SelectConfirmationPage({super.key});

  @override
  State<SelectConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<SelectConfirmationPage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        centerTitle: true,
        title: Text(
          "Confirmation".tr(),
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
              "Your Flight".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 24,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Date :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Edit".tr(),
                    style: GoogleFonts.ubuntu(color: Colors.red, fontSize: 17),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "07 June, 19 : 00 GST".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "From :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Edit".tr(),
                    style: GoogleFonts.ubuntu(color: Colors.red, fontSize: 17),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "New York, UA".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "To :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Edit".tr(),
                    style: GoogleFonts.ubuntu(color: Colors.red, fontSize: 17),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "Singapore".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Flight :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Edit".tr(),
                    style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.red),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "American Airlines".tr(),
              style: GoogleFonts.ubuntu(
                fontSize: 25,
                fontWeight: .bold,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Person :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            count--;
                          });
                        },
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        iconSize: 14,
                        icon: Icon(Icons.remove),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "$count",
                      style: GoogleFonts.ubuntu(
                        fontWeight: .bold,
                        fontSize: 17,
                        color: AppTheme.titleText(context),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                        },
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        iconSize: 14,
                        icon: Icon(Icons.add),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "$count Persons".tr(),
              style: GoogleFonts.ubuntu(
                fontWeight: .bold,
                fontSize: 25,
                color: AppTheme.titleText(context),
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.info, size: 17, color: Colors.grey),
                SizedBox(width: 15),
                Text(
                  "Every person you add it will be \$160".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Total :".tr(),
                  style: GoogleFonts.ubuntu(fontSize: 17, color: Colors.grey),
                ),
                Text(
                  "\$ ${count * 160}",
                  style: GoogleFonts.ubuntu(
                    fontSize: 25,
                    fontWeight: .bold,
                    color: AppTheme.titleText(context),
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentPage()),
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
