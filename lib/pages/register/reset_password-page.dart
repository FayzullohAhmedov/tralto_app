import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/register/set_new_password_page.dart';
import 'package:travel_app/pages/register/vertification_page.dart';

import '../../components/build_text_feild.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  late TextEditingController emailController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        title: Text(
          "Security".tr(),
          style: GoogleFonts.ubuntu(
            fontWeight: FontWeight.bold,
            color: AppTheme.titleText(context),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Text(
                  "Reset Password".tr(),
                  style: GoogleFonts.ubuntu(
                    fontSize: 22,
                    color: AppTheme.titleText(context),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "Please enter your email address to request a password reset"
                  .tr(),
              style: GoogleFonts.ubuntu(color: Colors.grey),
            ),
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Email".tr(),
                style: GoogleFonts.ubuntu(
                  color: AppTheme.titleText(context),
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),
            SizedBox(height: 10),
            BuildTextFeild(
              controller: emailController,
              hintText: "Type your email".tr(),
              prefixIcons: Icons.email_outlined,
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VertificationPage(
                        email: emailController.text,
                        type: "reset".tr(),
                      ),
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
