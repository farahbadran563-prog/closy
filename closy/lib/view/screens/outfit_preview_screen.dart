import 'package:closy/view/widgets/outfit_piece_card_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class OutfitPreviewScreen extends StatelessWidget {
  final Map<String, dynamic>? top;
  final Map<String, dynamic>? bottom;
  final Map<String, dynamic>? shoes;

  const OutfitPreviewScreen({
    super.key,
    required this.top,
    required this.bottom,
    required this.shoes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F3EE),
      appBar: AppBar(
        backgroundColor: const Color(0xffF7F3EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Outfit Preview",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your outfit",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    OutfitPieceCardWidget(item: top),
                    const SizedBox(height: 16),

                    OutfitPieceCardWidget(item: bottom),
                    const SizedBox(height: 16),

                    OutfitPieceCardWidget(item: shoes),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection("outfits")
                          .add({
                        "top": top,
                        "bottom": bottom,
                        "shoes": shoes,
                        "createdAt": Timestamp.now(),
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Outfit saved ✨"),
                        ),
                      );

                      Navigator.pop(context);
                    },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Save Outfit",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}