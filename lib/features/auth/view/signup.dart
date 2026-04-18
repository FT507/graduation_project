import 'dart:io';

import 'package:flutter/material.dart';
import 'package:graduation/features/auth/view/login.dart';
import 'package:graduation/shared/apptheme.dart';
import 'package:graduation/shared/custom_outlined_buttom.dart';
import 'package:graduation/shared/custom_text_form_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  static const String routeName = "/signup";

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Create Account", style: textTheme.titleLarge),
                  SizedBox(height: 8),
                  Text(
                    "Join our healthcare community",
                    style: textTheme.labelMedium,
                  ),
                  SizedBox(height: 24),
                  Text("Full Name", style: textTheme.titleMedium),
                  CutomTextFormField(
                    hintText: "Enter your full name",
                    icon: "Icon",
                  ),
                  SizedBox(height: 16),
                  Text("Mobile Number", style: textTheme.titleMedium),
                  CutomTextFormField(hintText: "01X XXXX XXXX", icon: "phone"),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Email Address", style: textTheme.titleMedium),
                      Text("(Optional)", style: textTheme.titleSmall),
                    ],
                  ),
                  CutomTextFormField(
                    hintText: "example@mail.com",
                    icon: "email",
                  ),
                  SizedBox(height: 16),
                  Text("Password", style: textTheme.titleMedium),
                  CutomTextFormField(
                    hintText: "*************",
                    icon: "password",
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Account created"),
                            backgroundColor: Colors.green,
                          ),
                        );
                        sleep(Duration(seconds: 2));
                        Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Apptheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 8,
                        shadowColor: Apptheme.primaryLight,
                      ),
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: Divider(color: Apptheme.border)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "Or sign up with",
                          style: textTheme.bodyMedium,
                        ),
                      ),
                      Expanded(child: Divider(color: Apptheme.border)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        CustomOutlinedButtom(icon: "google", text: "Google"),
                        SizedBox(width: 8),
                        CustomOutlinedButtom(
                          icon: "facebook",
                          text: 'Facebook',
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have account?",
                        style: textTheme.titleSmall,
                      ),
                      SizedBox(width: 8),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                          );
                        },
                        child: Text(
                          "Sign in",
                          style: TextStyle(
                            color: Apptheme.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
