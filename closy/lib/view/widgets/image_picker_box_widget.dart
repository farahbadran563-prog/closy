import 'dart:io';
import 'package:flutter/material.dart';

class ImagePickerBoxWidget extends StatelessWidget {
  final File? image;
  final VoidCallback onTap;
  final bool isCircle;
  final double height;
  final double width;
  final IconData icon;
  final String text;

  const ImagePickerBoxWidget({
    super.key,
    required this.image,
    required this.onTap,
    this.isCircle = false,
    this.height = 180,
    this.width = double.infinity,
    this.icon = Icons.add_a_photo_outlined,
    this.text = "Add photo",
  });

  @override
  Widget build(BuildContext context) {
    if (isCircle) {
      return GestureDetector(
        onTap: onTap,
        child: CircleAvatar(
          radius: width / 2,
          backgroundColor: Colors.white,
          backgroundImage: image != null ? FileImage(image!) : null,
          child: image == null
              ? Icon(icon, size: 55, color: Colors.black38)
              : null,
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.file(image!, fit: BoxFit.cover),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 42),
                  const SizedBox(height: 12),
                  Text(text),
                ],
              ),
      ),
    );
  }
}