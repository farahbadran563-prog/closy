import 'package:closy/view/screens/outfit_preview_screen.dart';
import 'package:closy/view/widgets/outfit_piece_box_widget.dart';
import 'package:flutter/material.dart';
import 'select_clothes_screen.dart';

class CreateOutfitScreen extends StatefulWidget {
  const CreateOutfitScreen({super.key});

  @override
  State<CreateOutfitScreen> createState() => _CreateOutfitScreenState();
}

class _CreateOutfitScreenState extends State<CreateOutfitScreen> {
  Map<String, dynamic>? selectedTop;
  Map<String, dynamic>? selectedBottom;
  Map<String, dynamic>? selectedShoes;

  Future<void> chooseItem(String category) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SelectClothesScreen(category: category),
      ),
    );

    if (result != null) {
      setState(() {
        if (category == "Top") selectedTop = result;
        if (category == "Bottom") selectedBottom = result;
        if (category == "Shoes") selectedShoes = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F3EE),
      appBar: AppBar(
        backgroundColor: const Color(0xffF7F3EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Create Outfit",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Build your look",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Choose pieces from your wardrobe.",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 28),

            OutfitPieceBoxWidget(
              title: "Top",
              selectedItem: selectedTop,
              onTap: () => chooseItem("Top"),
            ),
            const SizedBox(height: 16),

            OutfitPieceBoxWidget(
              title: "Bottom",
              selectedItem: selectedBottom,
              onTap: () => chooseItem("Bottom"),
            ),
            const SizedBox(height: 16),

            OutfitPieceBoxWidget(
              title: "Shoes",
              selectedItem: selectedShoes,
              onTap: () => chooseItem("Shoes"),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => OutfitPreviewScreen(
        top: selectedTop,
        bottom: selectedBottom,
        shoes: selectedShoes,
      ),
    ),
  );
},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                
                child: const Text(
                  "Generate Outfit",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
