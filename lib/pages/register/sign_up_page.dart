import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/register/sign_in_page.dart';
import 'package:travel_app/pages/register/vertification_page.dart';

import '../../components/build_signin_button.dart';
import '../../components/build_text_feild.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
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
      body: SingleChildScrollView(
        child: Padding(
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
                style: GoogleFonts.ubuntu(color: Colors.grey),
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
                        "Full Name".tr(),
                        style: GoogleFonts.ubuntu(
                          color: AppTheme.titleText(context),
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    BuildTextFeild(
                      type: "fullname".tr(),
                      hintText: "Type your fullname".tr(),
                      prefixIcons: Icons.person_2_outlined,
                    ),
                    SizedBox(height: 10),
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
                      controller: emailController,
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
                    SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          if (globalKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignInPage(),
                              ),
                            );
                          }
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
                              text: "Already have an account?".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.grey),
                            ),
                            TextSpan(
                              text: "Sign In".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.orange),
                              recognizer: TapGestureRecognizer()..onTap = () {},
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
      ),
    );
  }
}
