import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:graduation/features/auth/view/signup.dart';
import 'package:graduation/features/dashboard/view/patient_dashboard.dart';
import 'package:graduation/home/view/main_layout.dart';
import 'package:graduation/shared/apptheme.dart';
import 'package:graduation/shared/custom_outlined_buttom.dart';
import 'package:graduation/shared/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 32),
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "assets/svg/Container.svg",
                    width: 42,
                    height: 42,
                  ),
                  SizedBox(height: 16),
                  Text("Welcome Back", style: textTheme.titleLarge),
                  SizedBox(height: 8),
                  Text(
                    "Signs in to manage your appointemts",
                    style: textTheme.titleSmall,
                  ),
                  SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Phone Number or Email Address",
                        style: textTheme.titleMedium,
                      ),

                      CutomTextFormField(
                        hintText: "Enter your Credentals",
                        icon: "Icon",
                      ),

                      SizedBox(height: 8),
                      Text("Password", style: textTheme.titleMedium),

                      CutomTextFormField(
                        hintText: "************",
                        icon: "password",
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Text(
                          "Forgot Password ?",
                          style: TextStyle(
                            color: Apptheme.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => MainLayout()),
                        );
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
                        "Sign in",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: Divider(color: Apptheme.border)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "OR CONTINUE WITH",
                          style: textTheme.titleSmall,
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
                      Text("Dont have account?", style: textTheme.bodyMedium),
                      SizedBox(width: 8),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SignUpScreen()),
                          );
                        },
                        child: Text(
                          "Create Account",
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
