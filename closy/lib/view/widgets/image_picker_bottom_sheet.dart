import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void showImagePickerBottomSheet({
  required BuildContext context,
  required Function(ImageSource source) onPick,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(26),
      ),
    ),
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 5,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(
                Icons.camera_alt_outlined,
              ),
              title: const Text("Take a photo"),
              onTap: () {
                Navigator.pop(context);
                onPick(ImageSource.camera);
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
              ),
              title: const Text(
                "Choose from gallery",
              ),
              onTap: () {
                Navigator.pop(context);
                onPick(ImageSource.gallery);
              },
            ),
          ],
        ),
      );
    },
  );
}