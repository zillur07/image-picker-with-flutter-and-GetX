import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImageController extends GetxController {
  var selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  // Gallery থেকে ছবি নির্বাচন করার ফাংশন
  Future<void> pickImageFromGallery() async {
    final PickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      selectedImage.value = File(PickedFile.path);
    }
  }

  // ক্যামেরা থেকে ছবি তোলার ফাংশন
  Future<void> pickImageFromCamera() async {
    final PickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (PickedFile != null) {
      selectedImage.value = File(PickedFile.path);
    }
  }
}
