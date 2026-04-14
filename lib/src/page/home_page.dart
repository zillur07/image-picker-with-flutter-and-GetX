import 'package:flutter/material.dart';
import 'package:flutter_imge_pick/src/controllers/image_controller.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final ImageController controller = Get.put(ImageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Picker with GetX")),

      // body: Center(
      //   child: Obx(() {
      //     return Column(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         controller.selectedImage.value != null
      //             ? Image.file(
      //                 controller.selectedImage.value!,
      //                 width: 150,
      //                 height: 150,
      //                 fit: BoxFit.cover,
      //               )
      //             : Container(
      //                 width: 150,
      //                 height: 150,
      //                 color: Colors.grey[300],
      //                 child: Icon(Icons.image, size: 50),
      //               ),

      //         SizedBox(height: 20),

      //         ElevatedButton(
      //           onPressed: controller.pickImageFromGallery,
      //           child: Text("Pick from Gallery"),
      //         ),

      //         SizedBox(height: 10),

      //         ElevatedButton(
      //           onPressed: controller.pickImageFromCamera,
      //           child: Text("Pick from Camera"),
      //         ),
      //       ],
      //     );
      //   }),
      // ),
      body: Container(
        child: Obx(
          () => Center(
            child: Column(
              children: [
                controller.selectedImage.value != null
                    ? Image.file(
                        controller.selectedImage.value!,
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: 150,
                        height: 150,
                        color: Colors.grey[300],
                        child: Icon(Icons.image, size: 50),
                      ),

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: controller.pickImageFromGallery,
                  child: Text("Pick from Gallery"),
                ),
                ElevatedButton(
                  onPressed: controller.pickImageFromCamera,
                  child: Text("Pick from Camera"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
