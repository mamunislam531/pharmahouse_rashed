import 'dart:developer';
import 'dart:io';

import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../utils/common_function/common_snackbar_message.dart';
import '../../api/profile.dart';
import '../../api/profile_edit.dart';

class ProfileController extends GetxController {
  final Rx<File?> selectedProfileImage = Rx<File?>(null);

  Future<void> pickImage(Rx<File?> imageVariable) async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      imageVariable.value = File(pickedImage.path);
    }
  }

  var isLoading = false.obs;
  Rx<Map<String, dynamic>?> profileData = Rx<Map<String, dynamic>?>(null);


  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    getData();
  }

  Future<void> getData() async {
    isLoading.value = true;
    profileData.value = await ProfileService.service();
 
    id.value = profileData.value?['_id'] ?? '';
    userID.value = profileData.value?['_id'] ?? '';
    name.value = profileData.value?['user_name'] ?? '';
    userName.value = profileData.value?['user_name'] ?? '';
    phone.value = profileData.value?['user_phone'] ?? '';
    address.value = profileData.value?['user_address'] ?? '';
    profileImage.value = profileData.value?['user_image'] ?? '';
    shopName.value = profileData.value?['user_shop'] ?? '';
 
    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    internetCheck();
  }

  var id = "".obs;
  var name = "".obs;
  var phone = "".obs;
  var address = "".obs;
  var profileImage = "".obs;
  var shopName = "".obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImageFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      profileImage.value = pickedFile.path;
    } else {
      Get.snackbar('Error', 'No image selected'.tr);
    }
  }

  Future<void> pickImageFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      profileImage.value = pickedFile.path;
    } else {
      Get.snackbar('Error', 'No image selected'.tr);
    }
  }

  void updateProfile() async {
    var uploadImage;
    String? uploadedImageUrl = "";
    if (profileImage.value != "" ) {
      uploadImage = profileImage.value;
      isLoading.value = true;
      ;
      uploadedImageUrl = await ProfileEditService.imageService(
        image: {'image': uploadImage},
      );
      log("uploadedImageUrl: $uploadedImageUrl");
     
    }
    var success = await ProfileEditService.service(
      data: {
        "_id": id.value,
        "user_name": name.value,
        "user_phone": phone.value,
        "user_shop": shopName.value,
        "user_address": address.value,
        "user_image": uploadedImageUrl ?? profileImage.value.toString(),
      },
    );

    if (success) {
      CommonSnackBarMessage.successMessage(text: "Profile updated successfully".tr);
      internetCheck();
    }

    isLoading.value = false;
  }
}
