import 'dart:io';

import 'package:pharmahouse/controller/ui/profile/profile.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/custom_text.dart';

class ProfileEditView extends StatelessWidget {
  ProfileEditView({super.key});
  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Edit Profile'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Container(
          child: Column(
            children: [
              ProfilePic(),
              const Divider(),
              Form(
                child: Column(
                  children: [
                    UserInfoEditField(
                      text: "Name".tr,
                      child: TextFormField(
                        initialValue: controller.name.value,
                        style: const TextStyle(fontSize: 12),
                        onChanged: (val) => controller.name.value = val,
                        keyboardType: TextInputType.name,
                        decoration: inputDecoration(context),
                      ),
                    ),
                    UserInfoEditField(
                      text: "Shop".tr,
                      child: TextFormField(
                        initialValue: controller.shopName.value,
                        style: const TextStyle(fontSize: 12),
                        onChanged: (val) => controller.shopName.value = val,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(context),
                      ),
                    ),
                    UserInfoEditField(
                      text: "Address".tr,
                      child: TextFormField(
                        style: const TextStyle(fontSize: 12),
                        initialValue: controller.address.value,
                        onChanged: (val) => controller.address.value = val,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(context),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              Obx(() => controller.isLoading.value
                  ? const CustomLoadingButtonWidget()
                  : CustomButtonWidget(
                      textColor: Theme.of(context).cardTheme.color,
                      buttonName: 'Save'.tr,
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        controller.updateProfile();
                      },
                    )),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(context) {
    return InputDecoration(
      filled: true,
      fillColor: Theme.of(context).primaryColor.withOpacity(0.50),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0 * 1.5, vertical: 16.0),
      border: const OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.all(Radius.circular(50)),
      ),
    );
  }
}

class ProfilePic extends StatelessWidget {
  ProfilePic({super.key});

  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Obx(() {
            final imagePath = controller.profileImage.value;

            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).primaryColor,
                  width: 3.0,
                ),
              ),
              child: CircleAvatar(
                radius: 60.0,
                backgroundColor: Theme.of(context).primaryColor,
                backgroundImage: _getImageProvider(imagePath),
                child: imagePath.isEmpty
                    ? Text(
                        controller.name.value.length >= 2 ? '${controller.name.value[0]}${controller.name.value[1]}' : '',
                        style: const TextStyle(fontSize: 24, color: Colors.white),
                      )
                    : null, // Show initials only if no image
              ),
            );
          }),
          InkWell(
            onTap: () => _showImageSourceSelection(context),
            child: CircleAvatar(
              radius: 13,
              backgroundColor: Theme.of(context).primaryColor,
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  /// Determines the correct image provider
  ImageProvider? _getImageProvider(String imagePath) {
    if (imagePath.isEmpty) return null;

    if (imagePath.startsWith('assets')) {
      return AssetImage(imagePath);
    } else if (imagePath.startsWith('http')) {
      return NetworkImage(imagePath);
    } else {
      final file = File(imagePath);
      return file.existsSync() ? FileImage(file) : null;
    }
  }

  /// Show the options to pick an image from the camera or gallery
  void _showImageSourceSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Camera'),
            onTap: () {
              controller.pickImageFromCamera();
              Get.back();
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Gallery'),
            onTap: () {
              controller.pickImageFromGallery();
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}

class UserInfoEditField extends StatelessWidget {
  const UserInfoEditField({
    super.key,
    required this.text,
    required this.child,
  });

  final String text;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: child,
          ),
        ],
      ),
    );
  }
}
