import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_kit/flutter_otp_kit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/register/set_new_password_page.dart';
import 'package:travel_app/pages/splash/main_page.dart';

class VertificationPage extends StatefulWidget {
  String type;
  String email;

  VertificationPage({super.key, required this.email, required this.type});

  @override
  State<VertificationPage> createState() => _VertificationPageState();
}

class _VertificationPageState extends State<VertificationPage> {
  String otpCode = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        title: Text(
          "Verification".tr(),
          style: GoogleFonts.ubuntu(
            fontWeight: FontWeight.bold,
            color: AppTheme.titleText(context),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Image.asset("assets/logo/img.png", width: 22),
                SizedBox(width: 10),
                Text(
                  "TRALTO",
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
              "We've send you the verification code on".tr(),
              style: GoogleFonts.ubuntu(color: Colors.grey),
            ),
            Text(
              "*****${widget.email.substring(6)}",
              style: GoogleFonts.ubuntu(color: AppTheme.titleText(context)),
            ),
            SizedBox(height: 30),
            OtpKit(
              fieldCount: 6,
              buttonBorderRadius: 30,
              buttonText: "Confirm".tr(),
              fieldConfig: OtpFieldConfig(
                fieldWidth: 60,
                fieldHeight: 60,
                borderRadius: 30,
                borderWidth: 2,
                fieldShape: OtpFieldShape.circle,
                fieldFontSize: 24,
                fieldFontWeight: FontWeight.bold,
              ),
              onVerify: (otp) async {
                if (widget.type == "signup") {} else
                if (widget.type == "reset") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SetNewPasswordPage(),
                    ),
                  );
                }
                return true;
              },
              onResend: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MainPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
