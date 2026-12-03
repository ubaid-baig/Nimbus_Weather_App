import 'package:flutter/material.dart';
import 'package:weather_app/Controller/auth_controller.dart';
import 'package:weather_app/view/dashboard_screen.dart';
import 'package:weather_app/view/log_in_screen.dart';
import 'package:weather_app/view/splash_screen.dart';
import 'package:get/get.dart';

void main(){
  Get.put(AuthController());
  runApp(Main());
}

 class Main extends StatelessWidget {
   const Main({super.key});

   @override
   Widget build(BuildContext context) {
     return GetMaterialApp(
       home: SplashScreen(),
       debugShowCheckedModeBanner: false,
     );
   }
 }
