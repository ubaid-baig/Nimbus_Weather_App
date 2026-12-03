import 'dart:convert';

import 'package:get/get.dart';
import 'package:weather_app/view/log_in_screen.dart';
import 'package:weather_app/view/nav_bar_widget.dart';

import '../constants/api_constants.dart';
import 'api_controller.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isObscure = true.obs;

  void iconButtonFunction() {
    isObscure.value = !isObscure.value;
  }

  @override
  void onReady() {
    authMe();
    super.onReady();
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;

    try {
      var myBody = {'name': name, 'email': email, 'password': password};

      var response = await ApiController().post(
        url: ApiConstants.registerApi,
        body: myBody,
      );

      await Future.delayed(Duration(seconds: 2));

      if (response.$1 == 201 || response.$1 == 200) {
        Get.snackbar("Welcome", "Your Account Is Registered");
        Get.off(() => LogInScreen());
      } else {
        var signUpResponse = jsonDecode(response.$2);
        Get.snackbar("Error", '${signUpResponse['message'] ?? 'Sign up failed'}');
      }
    } catch (e) {
      Get.snackbar('Something went wrong.', 'Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logIn({required String email, required String pass}) async {
    isLoading.value = true;

    try {
      var myBody = {'email': email, 'password': pass};

      var response = await ApiController().post(
        url: ApiConstants.logInApi,
        body: myBody,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        var logInResponse = jsonDecode(response.$2);
        String token = logInResponse['token'];
        await ApiController().saveToken(token: token);

        Get.snackbar('Welcome', '${logInResponse['user']['name']}');
        Get.offAll(()=> NavBarWidget());
      } else {
        var logInResponse = jsonDecode(response.$2);
        Get.snackbar('Error', '${logInResponse['message'] ?? "Login failed"}');
      }
    } catch (e) {
      Get.snackbar('Something went wrong.', 'Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> authMe() async {
    var response = await ApiController().get(
        url: ApiConstants.rememberMeApi, isToken: true);
    if (response.$1 == 200 || response.$1 == 201) {
      Get.off(()=> NavBarWidget());
    }
    else {
      Get.off(()=> LogInScreen());
    }
  }

}
