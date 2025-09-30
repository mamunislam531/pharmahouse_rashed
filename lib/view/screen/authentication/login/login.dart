// import 'package:pharmahouse/controller/ui/authentication/login.dart';
// import 'package:pharmahouse/view/screen/authentication/forgot_password/forgot_password/forgot_password.dart';
// import 'package:pharmahouse/view/screen/authentication/registration/personal_info.dart';
// import 'package:pharmahouse/view/widgets/common_text_field.dart';
// import 'package:pharmahouse/view/widgets/custom_button.dart';
// import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
// import 'package:pharmahouse/view/widgets/custom_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:get/get.dart';
//
// class LogInView extends StatelessWidget {
//   LogInView({super.key});
//   final LogInController controller = Get.put(LogInController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Form(
//             key: controller.formKey,
//             child: Column(
//               spacing: 16,
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 10),
//                 Image.asset(
//                   "assets/images/login.png",
//                   height: 250,
//                   width: MediaQuery.of(context).size.width,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CustomTextWidget(
//                         text: "Login".tr,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         fontColor: Theme.of(context).textTheme.titleLarge?.color,
//                       ),
//                       CustomTextWidget(
//                         text: "Please Sign in to continue".tr,
//                         fontWeight: FontWeight.normal,
//                         fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
//                       ),
//                     ],
//                   ),
//                 ),
//                 CustomTextField(
//                   controller: controller.phoneController,
//                   prefixIcon: Icon(
//                     Icons.phone,
//                     color: Theme.of(context).textTheme.titleSmall!.color,
//                   ),
//                   hintText: "Phone Number".tr,
//                   isBorder: true,
//                   isFilled: true,
//                   borderRadius: 30,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "This field cannot be empty".tr;
//                     }
//
//                     if (value.length != 11) {
//                       return "Enter Valid Phone Number".tr;
//                     }
//                     return null;
//                   },
//                   keyboardType: const TextInputType.numberWithOptions(
//                     decimal: true,
//                   ),
//                   inputFormatters: [
//                     FilteringTextInputFormatter.digitsOnly,
//                   ],
//                 ),
//                 Obx(
//                   () => CustomTextField(
//                     controller: controller.passwordController,
//                     prefixIcon: Icon(Icons.lock, color: Theme.of(context).textTheme.titleSmall!.color),
//                     hintText: "Password".tr,
//                     isBorder: true,
//                     isFilled: true,
//                     borderRadius: 30,
//                     maxLines: 1,
//                     obscureText: controller.passwordValidator.value,
//                     textInputAction: TextInputAction.done,
//                     suffixIcon: IconButton(
//                       onPressed: () => controller.setPasswordValidator(),
//                       icon: Icon(
//                         // ignore: unrelated_type_equality_checks
//                         controller.passwordValidator == true ? Icons.visibility_off_outlined : Icons.visibility_outlined,
//                         color: Theme.of(context).primaryColor,
//                       ),
//                     ),
//                     validator: (p0) {
//                       if (p0!.isEmpty) {
//                         return "This field cannot be empty".tr;
//                       }
//                       return null;
//                     },
//                   ),
//                 ),
//                 // Padding(
//                 //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 //   child: Row(
//                 //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 //     crossAxisAlignment: CrossAxisAlignment.start,
//                 //     children: [
//                 //       CustomTextWidget(
//                 //         text: "Remember me next time".tr,
//                 //         fontWeight: FontWeight.normal,
//                 //         fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
//                 //       ),
//                 //       Obx(() => FlutterSwitch(
//                 //             height: 15.0,
//                 //             width: 30.0,
//                 //             padding: 4.0,
//                 //             toggleSize: 10.0,
//                 //             borderRadius: 10.0,
//                 //             activeColor: Theme.of(context).primaryColor,
//                 //             value: controller.isSwitchToggled.value,
//                 //             onToggle: (value) {
//                 //               controller.isSwitchToggled.value = value;
//                 //             },
//                 //           )),
//                 //     ],
//                 //   ),
//                 // ),
//                 Column(
//                   children: [
//                     Obx(() => controller.isLoading.isTrue
//                         ? CustomLoadingButtonWidget(
//                             borderRadius: 30,
//                           )
//                         : CustomButtonWidget(
//                             buttonName: "Sign In".tr,
//                             onTap: () {
//                               FocusScope.of(context).unfocus();
//                               controller.signInService();
//                             },
//                             borderRadius: 30,
//                             textColor: Theme.of(context).cardTheme.color,
//                           )),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         InkWell(
//                           onTap: () {
//                             Get.to(() => ForgotPasswordSetView());
//                           },
//                           child: CustomTextWidget(
//                             text: "Forgot Password?".tr,
//                             fontWeight: FontWeight.bold,
//                             fontColor: Theme.of(context).primaryColor,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 Row(
//                   spacing: 5,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CustomTextWidget(
//                       text: "Don't have account?".tr,
//                       fontWeight: FontWeight.normal,
//                       fontColor: Theme.of(context).textTheme.titleSmall!.color,
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(() => RegistrationPersonalInfoView());
//                       },
//                       child: CustomTextWidget(
//                         text: "Sign Up".tr,
//                         fontWeight: FontWeight.bold,
//                         fontColor: Theme.of(context).primaryColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
