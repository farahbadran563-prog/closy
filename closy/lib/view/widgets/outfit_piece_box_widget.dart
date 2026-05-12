import 'package:flutter/material.dart';

class OutfitPieceBoxWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Map<String, dynamic>? selectedItem;

  const OutfitPieceBoxWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: const Color(0xffECE4DB),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.checkroom,
                color: Colors.black45,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Text(
                selectedItem?["itemName"] ?? title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}