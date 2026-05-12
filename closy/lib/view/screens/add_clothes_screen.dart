import 'dart:io';

import 'package:closy/services/clothes_service.dart';
import 'package:closy/view/widgets/image_picker_bottom_sheet.dart';
import 'package:closy/view/widgets/image_picker_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class AddClothesScreen extends StatefulWidget {
  const AddClothesScreen({super.key});

  @override
  State<AddClothesScreen> createState() => _AddClothesScreenState();
}

class _AddClothesScreenState extends State<AddClothesScreen> {
  File? selectedImage;

  final ImagePicker picker = ImagePicker();

  final ClothesService clothesService = ClothesService();

  bool isLoading = false;

  final TextEditingController itemNameController =
      TextEditingController();

  String? selectedCategory;
  String? selectedColor;

  final List<String> categories = [
    "Top",
    "Bottom",
    "Dress",
    "Shoes",
    "Bag",
    "Accessory",
    "Outerwear",
  ];

  final List<String> colors = [
    "Black",
    "White",
    "Beige",
    "Blue",
    "Brown",
    "Gray",
    "Red",
    "Green",
  ];

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await picker.pickImage(
      source: source,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  Future<void> saveClothes() async {
    if (selectedImage == null ||
        itemNameController.text.trim().isEmpty ||
        selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please add photo, name and category",
          ),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await clothesService.addClothes(
        //image: selectedImage!,
        itemName: itemNameController.text.trim(),
        category: selectedCategory!,
        color: selectedColor ?? "",
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  void dispose() {
    itemNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F3EE),
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: const Color(0xffF7F3EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        title:  Text(
          "Add Clothes",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              ImagePickerBoxWidget(
                      image: selectedImage,
                      onTap: () {
                        showImagePickerBottomSheet(
                          context: context,
                          onPick: pickImage,
                        );
                      },
                      text: "Add item photo",
                    ),

              const SizedBox(height: 24),

              TextField(
                controller: itemNameController,
                decoration: InputDecoration(
                  hintText:
                      "Item name e.g. White Shirt",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: InputDecoration(
                  hintText: "Category",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedColor,
                decoration: InputDecoration(
                  hintText: "Color optional",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: colors.map((color) {
                  return DropdownMenuItem(
                    value: color,
                    child: Text(color),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedColor = value;
                  });
                },
              ),

              const SizedBox(height: 200),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed:
                      isLoading ? null : saveClothes,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Save item",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}