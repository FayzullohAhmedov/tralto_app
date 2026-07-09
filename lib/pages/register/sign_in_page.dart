import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/pages/register/reset_password-page.dart';
import 'package:travel_app/pages/register/sign_up_page.dart';
import 'package:travel_app/pages/splash/main_page.dart';

import '../../components/build_signin_button.dart';
import '../../components/build_text_feild.dart';
import '../../models/app_theme.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final globalKey = GlobalKey<FormState>();
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        title: Text(
          "Sign In".tr(),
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
          crossAxisAlignment: CrossAxisAlignment.start,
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
              "Give credentials to sign in your account".tr(),
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 15),
            Form(
              key: globalKey,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13),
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
                    hintText: "Type your email".tr(),
                    prefixIcons: Icons.email_outlined,
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13),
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
                  Row(
                    mainAxisAlignment: .end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ResetPasswordPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Forgot Password?".tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MainPage()),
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
                            "Sign In".tr(),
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
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(child: Divider(endIndent: 10, height: 2)),
                      Text(
                        "or continue with".tr(),
                        style: GoogleFonts.ubuntu(color: Colors.grey),
                      ),
                      Expanded(child: Divider(indent: 10)),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      BuildSignInButton(
                        icon: Icons.facebook,
                        onPressed: () {},
                        color: Colors.blue,
                      ),
                      BuildSignInButton(
                        image: Image.asset(
                          "assets/images/img_1.png",
                          width: 20,
                        ),
                        onPressed: () {},
                        color: Colors.blue,
                      ),
                      BuildSignInButton(
                        icon: Icons.apple,
                        onPressed: () {},
                        color: AppTheme.titleText(context),
                      ),
                    ],
                  ),

                  SizedBox(height: 40),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.elmsSans(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                        children: [
                          TextSpan(
                            text: "Don't have an account?".tr(),
                            style: GoogleFonts.ubuntu(color: Colors.grey),
                          ),
                          TextSpan(
                            text: "Sign Up".tr(),
                            style: TextStyle(color: Colors.orange),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUpPage(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
