import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/Controller/api_controller.dart';
import 'package:weather_app/Controller/auth_controller.dart';
import 'package:weather_app/view/sign_up_screen.dart';

import '../constants/api_constants.dart';
import '../constants/app_colors.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  AuthController controller = Get.find<AuthController>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    var sh = MediaQuery.of(context).size.height;
    var sw = MediaQuery.of(context).size.width;

    double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    bool isKeyboardOpen = keyboardHeight > 0;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: isKeyboardOpen
              ? const BouncingScrollPhysics()
              : const ClampingScrollPhysics(),

          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: sw * 0.05,
              vertical: sh * 0.025,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: isKeyboardOpen ? sh * 0.01 : sh * 0.025),

                Container(
                  padding: EdgeInsets.all(sw * 0.025),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(sw * 0.04),
                  ),
                  child: Icon(
                    Icons.wb_sunny_outlined,
                    color: AppColors.white,
                    size: sw * 0.09,
                  ),
                ),

                SizedBox(height: sh * 0.025),

                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: (sw * 0.075).clamp(24.0, 32.0),
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),

                SizedBox(height: sh * 0.01),

                Text(
                  "Log in to see weather for the cities you care about.",
                  style: TextStyle(
                    fontSize: (sw * 0.042).clamp(14.0, 18.0),
                    color: AppColors.blueGrey,
                  ),
                ),

                SizedBox(height: sh * 0.035),

                Text(
                  "Email",
                  style: TextStyle(
                    color: AppColors.blueGrey,
                    fontSize: (sw * 0.04).clamp(14.0, 17.0),
                  ),
                ),

                SizedBox(height: sh * 0.01),

                TextField(
                  textInputAction: TextInputAction.next,
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,

                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: (sw * 0.045).clamp(16.0, 19.0),
                  ),

                  decoration: InputDecoration(
                    fillColor: AppColors.white,
                    filled: true,
                    hintText: 'you@example.com',

                    hintStyle: TextStyle(
                      color: AppColors.blueGrey,
                      fontSize: (sw * 0.04).clamp(14.0, 17.0),
                    ),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: sw * 0.04,
                      vertical: sh * 0.018,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(sw * 0.025),
                    ),
                  ),
                ),

                SizedBox(height: sh * 0.025),

                Text(
                  "Password",
                  style: TextStyle(
                    color: AppColors.blueGrey,
                    fontSize: (sw * 0.04).clamp(14.0, 17.0),
                  ),
                ),

                SizedBox(height: sh * 0.01),

                Obx(()=> TextField(
                  textInputAction: TextInputAction.done,
                  obscureText: controller.isObscure.value,
                  controller: passController,

                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: (sw * 0.045).clamp(16.0, 19.0),
                  ),

                  decoration: InputDecoration(
                    fillColor: AppColors.white,
                    filled: true,
                    hintText: 'Enter your password',

                    hintStyle: TextStyle(
                      color: AppColors.blueGrey,
                      fontSize: (sw * 0.04).clamp(14.0, 17.0),
                    ),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: sw * 0.04,
                      vertical: sh * 0.018,
                    ),

                    suffixIcon: IconButton(
                      onPressed: controller.iconButtonFunction,
                      icon: Icon(
                        controller.isObscure.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.black54,
                        size: sw * 0.06,
                      ),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(sw * 0.025),
                    ),
                  ),
                )),

                SizedBox(height: sh * 0.035),

                SizedBox(
                  width: double.infinity,
                  height: (sh * 0.07).clamp(48.0, 60.0),

                  child: Obx(()=> ElevatedButton(
                    onPressed: controller.isLoading.value ? null : (){
                      if (emailController.text.isEmpty || passController.text.isEmpty) {
                        Get.snackbar('Error', 'Please enter email and password');
                      } else {
                        controller.logIn(email: emailController.text, pass: passController.text);
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(sw * 0.025),
                      ),
                    ),

                    child: controller.isLoading.value
                        ? SizedBox(
                      height: sw * 0.055,
                      width: sw * 0.055,
                      child: const CircularProgressIndicator(
                        color: AppColors.white,
                        strokeWidth: 3,
                      ),
                    )
                        : Text(
                      "Log In",
                      style: TextStyle(
                        fontSize: (sw * 0.045).clamp(16.0, 19.0),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )),
                ),

                SizedBox(height: sh * 0.025),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "New to Nimbus? ",
                      style: TextStyle(
                        color: AppColors.black54,
                        fontSize: (sw * 0.04).clamp(14.0, 17.0),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Get.off(()=> SignUpScreen());
                      },

                      child: Text(
                        "Create account",
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontSize: (sw * 0.04).clamp(14.0, 17.0),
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
    );
  }
}
