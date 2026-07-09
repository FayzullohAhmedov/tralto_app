import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

import '../../components/build_text_feild.dart';

class SetNewPasswordPage extends StatefulWidget {
  const SetNewPasswordPage({super.key});

  @override
  State<SetNewPasswordPage> createState() => _SetNewPasswordPageState();
}

class _SetNewPasswordPageState extends State<SetNewPasswordPage> {
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController emailController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    emailController.dispose();
  }

  final globalKey = GlobalKey<FormState>();
  bool isVisible = false;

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
                  "New Password".tr(),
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
              "Your password must  different from your previous password".tr(),
              style: GoogleFonts.ubuntu(color: Colors.grey),
            ),
            SizedBox(height: 40),
            SizedBox(height: 10),
            Form(
              key: globalKey,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      "Password".tr(),
                      style: GoogleFonts.ubuntu(
                        color: AppTheme.titleText(context),
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  BuildTextFeild(
                    password: confirmPasswordController.text,
                    controller: passwordController,
                    type: "password".tr(),
                    hintText: "Type your password".tr(),
                    prefixIcons: Icons.lock_outline,
                    suffixIcon: isVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    obsureText: isVisible ? false : true,
                    onPressed: () {
                      setState(() {
                        isVisible = (isVisible == false) ? true : false;
                      });
                    },
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13),
                    child: Text(
                      "Confirm Password".tr(),
                      style: GoogleFonts.ubuntu(
                        color: AppTheme.titleText(context),
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  BuildTextFeild(
                    password: passwordController.text,
                    controller: confirmPasswordController,
                    type: "confirmpassword".tr(),
                    hintText: "Re-type your password".tr(),
                    prefixIcons: Icons.lock_outline,
                    suffixIcon: isVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    obsureText: isVisible ? false : true,
                    onPressed: () {
                      setState(() {
                        isVisible = (isVisible == false) ? true : false;
                      });
                    },
                  ),
                ],
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  if (globalKey.currentState!.validate()) {}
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
