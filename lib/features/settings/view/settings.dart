import 'package:flutter/material.dart';
import 'package:graduation/features/settings/widget/text_filed.dart';
import 'package:graduation/home/view/home_screen.dart';
import 'package:graduation/shared/apptheme.dart';
import 'package:graduation/shared/custom_text_form_field.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String name = "patient name";
  String password = "old password";
  String phone = "+20 old phone";

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text("Account Settings", style: textTheme.titleLarge),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFEF5A3C),
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF1565C0),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text("Patient Name", style: textTheme.titleLarge),
                SizedBox(height: 8),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Click To Change Photo",
                    style: textTheme.bodyMedium,
                  ),
                ),
                SizedBox(height: 8),
                CustomTextField(
                  title: "Full Name",
                  value: name,
                  onChanged: (val) {
                    setState(() {
                      name = val;
                    });
                  },
                ),

                CustomTextField(
                  title: "Password",
                  value: password,
                  onChanged: (val) {
                    setState(() {
                      password = val;
                    });
                  },
                ),

                CustomTextField(
                  title: "Phone",
                  value: phone,
                  onChanged: (val) {
                    setState(() {
                      phone = val;
                    });
                  },
                ),

                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Apptheme.primary,
                    ),
                    onPressed: () {},
                    child: Text(
                      "Save Changes",
                      style: TextStyle(
                        color: Apptheme.background,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 9),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Account Configration",
                        style: textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreen()),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Apptheme.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.logout_outlined, color: Apptheme.error),
                        SizedBox(width: 8),
                        Text(
                          "Log out",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Apptheme.error,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15,
                          color: Apptheme.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
