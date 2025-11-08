import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/menu_item.dart';
import '../providers/cart_provider.dart';

class DetailPage extends StatelessWidget {
  final MenuItem menu;
  const DetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF1DC),
        title: Text(menu.name,
            style: GoogleFonts.poppins(
                color: Colors.brown.shade800, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.brown),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Gambar menu
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(bottom: Radius.circular(25)),
            child: Image.network(
              menu.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                height: 250,
                color: Colors.brown.shade100,
                child: const Icon(Icons.restaurant_menu,
                    color: Colors.brown, size: 80),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu.name,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF3E2723),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Kategori: ${menu.category}",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Harga: Rp ${menu.price.toStringAsFixed(0).replaceAllMapped(
                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                    (m) => "${m[1]}.",
                  )}",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: const Color(0xFF8B4513),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Deskripsi:",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3E2723),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Nikmati cita rasa terbaik dari ${menu.name}, dibuat dengan bahan pilihan dan disajikan dengan penuh cinta. 🍽️",
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade800,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: Text(
                "Tambahkan ke Keranjang",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: const Color(0xFF8B4513),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                cartProvider.addItem(menu);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                    '${menu.name} ditambahkan ke keranjang!',
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                  backgroundColor: const Color(0xFF8B4513),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ));
              },
            ),
          ),
        ],
      ),
    );
  }
}
