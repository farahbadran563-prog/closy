import 'dart:io';
import 'package:closy/services/user_service.dart';
import 'package:closy/view/screens/main_screen.dart';
import 'package:closy/view/widgets/image_picker_bottom_sheet.dart';
import 'package:closy/view/widgets/image_picker_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CompleteProfileScreen extends StatefulWidget {
  final String name;

  const CompleteProfileScreen({super.key ,required this.name});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final UserService userService = UserService();
  bool isLoading = false;


  File? profileImage;
  final picker = ImagePicker();

  final nameController = TextEditingController();
  final birthDateController = TextEditingController();

  String? selectedGender;

  final genders = ["Female", "Male", "Prefer not to say"];

  Future<void> pickProfileImage(ImageSource source) async {
    final image = await picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }


   void initState() {
    super.initState();

    nameController.text = widget.name;
  }
  @override
  void dispose() {
    nameController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: Colors.black45),
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide.none,
      ),
    );
  }

  Future<void> saveProfile() async {
  if (nameController.text.trim().isEmpty ||
      birthDateController.text.trim().isEmpty ||
      selectedGender == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please complete all fields"),
      ),
    );
    return;
  }

  setState(() => isLoading = true);

  try {
    await userService.saveUserProfile(
      name: nameController.text.trim(),
      birthDate: birthDateController.text.trim(),
      gender: selectedGender!,
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const MainScreen(),
      ),
      (route) => false,
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.toString())),
    );
  }

  setState(() => isLoading = false);
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F3EE),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Complete your profile",
                  style: TextStyle(
                    fontSize: 30,
                    height: 1.1,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 13),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Add your details to personalize your wardrobe.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 34),

              GestureDetector(
//                 onTap: () {
//   showImagePickerBottomSheet(
//     context: context,
//     onPick: pickProfileImage,
//   );
// },
                child: Stack(
                children: [
                  ImagePickerBoxWidget(
                    image: profileImage,
                  onTap: () {
                showImagePickerBottomSheet(
                  context: context,
                  onPick: pickProfileImage,
                );
              },
                    isCircle: true,
                    width: 124,
                    icon: Icons.person_outline,
                  ),
                  Positioned(
                    right: 2,
                    bottom: 4,
                    child: Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xffF7F3EE),
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 19,
                      ),
                    ),
                  ),
                ],
              ),
              ),

              const SizedBox(height: 34),

              TextField(
                controller: nameController,
                decoration: inputDecoration("Full name", Icons.person_outline),
              ),

              const SizedBox(height: 16),

              TextField(
                    controller: birthDateController,
                    readOnly: true,
                    decoration: inputDecoration(
                      "Birth date",
                      Icons.calendar_today_outlined,
                    ),
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime(2005),
                        firstDate: DateTime(1950),
                        lastDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        birthDateController.text =
                            "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                      }
                    },
                  ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedGender,
                decoration: inputDecoration("Gender", Icons.wc_outlined),
                items: genders.map((gender) {
                  return DropdownMenuItem(
                    value: gender,
                    child: Text(gender),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),

              const SizedBox(height: 38),

              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: isLoading ? null : saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: isLoading
              ? const CircularProgressIndicator(
                  color: Colors.white,
                )
              : const Text(
                  "Continue",
                  style: TextStyle(
                    fontSize: 16,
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