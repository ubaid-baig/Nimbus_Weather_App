import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/view/log_in_screen.dart';
import '../Controller/api_controller.dart';
import '../Controller/auth_controller.dart';
import '../constants/api_constants.dart';
import '../constants/app_colors.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  AuthController controller = Get.find<AuthController>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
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
                  "Create your account",
                  style: TextStyle(
                    fontSize: (sw * 0.075).clamp(24.0, 32.0),
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),

                SizedBox(height: sh * 0.01),

                Text(
                  "Save cities and notes, and sync them on every device.",
                  style: TextStyle(
                    fontSize: (sw * 0.042).clamp(14.0, 18.0),
                    color: AppColors.blueGrey,
                  ),
                ),

                SizedBox(height: sh * 0.035),

                Text(
                  "Full name",
                  style: TextStyle(
                    color: AppColors.blueGrey,
                    fontSize: (sw * 0.04).clamp(14.0, 17.0),
                  ),
                ),

                SizedBox(height: sh * 0.01),

                TextField(
                  textInputAction: TextInputAction.next,
                  controller: nameController,
                  keyboardType: TextInputType.name,

                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: (sw * 0.045).clamp(16.0, 19.0),
                  ),

                  decoration: InputDecoration(
                    fillColor: AppColors.white,
                    filled: true,
                    hintText: 'Sara Ahmed',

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

                Obx(()=>TextField(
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
                    hintText: 'At least 8 characters',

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
                ),),

                SizedBox(height: sh * 0.035),

                SizedBox(
                  width: double.infinity,
                  height: (sh * 0.07).clamp(48.0, 60.0),

                  child: Obx(()=> ElevatedButton(
                    onPressed: controller.isLoading.value ? null : (){
                      if (nameController.text.isEmpty || emailController.text.isEmpty || passController.text.isEmpty) {
                        Get.snackbar('Error', 'Please fill all fields');
                      } else {
                        controller.signUp(
                          name: nameController.text,
                          email: emailController.text,
                          password: passController.text,
                        );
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
                      "Create account",
                      style: TextStyle(
                        fontSize: (sw * 0.045).clamp(16.0, 19.0),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )),
                ),

                SizedBox(height: sh * 0.035),

                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Text(
                        "Already have an account? ",
                        style: TextStyle(
                          fontSize: (sw * 0.04).clamp(14.0, 17.0),
                          color: AppColors.blueGrey,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Get.off(()=> LogInScreen());
                        },

                        child: Text(
                          "Log In",
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: (sw * 0.04).clamp(14.0, 17.0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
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
