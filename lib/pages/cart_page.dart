import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/cart_provider.dart';
import '../providers/menu_provider.dart';
import '../models/menu_item.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final menuProvider = Provider.of<MenuProvider>(context);

    final cartItems = cartProvider.cart.entries.map((entry) {
      final item = menuProvider.getById(entry.key) ??
          MenuItem(
            id: 0,
            name: 'Unknown',
            price: 0,
            category: '',
            imageUrl: '',
            description: '',
          );
      return {
        'menu': item,
        'quantity': entry.value,
      };
    }).toList();

    double totalPrice = 0;
    for (var item in cartItems) {
      totalPrice += (item['menu'] as MenuItem).price * (item['quantity'] as int);
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F3),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text('Cart', style: GoogleFonts.poppins(color: const Color(0xFF3E2723))),
      ),
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [
                      BoxShadow(color: Colors.brown.withOpacity(0.08), blurRadius: 20, spreadRadius: 5)
                    ]),
                    child: Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.brown.shade300),
                  ),
                  const SizedBox(height: 24),
                  Text('Keranjang masih kosong', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: const Color(0xFF3E2723))),
                  const SizedBox(height: 8),
                  Text('Yuk, tambahkan menu favoritmu! ☕', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade600)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final menu = cartItems[index]['menu'] as MenuItem;
                      final qty = cartItems[index]['quantity'] as int;
                      final itemTotal = menu.price * qty;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)
                        ]),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  menu.imageUrl.isNotEmpty ? menu.imageUrl : 'https://via.placeholder.com/100',
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.brown.shade50,
                                    child: Icon(Icons.restaurant_menu, color: Colors.brown.shade300),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(menu.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                                  const SizedBox(height: 6),
                                  Text('Rp ${menu.price.toStringAsFixed(0)}', style: GoogleFonts.poppins(color: const Color(0xFF8B4513), fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Text('Total: Rp ${itemTotal.toStringAsFixed(0)}', style: GoogleFonts.poppins(color: Colors.grey.shade700)),
                                ]),
                              ),
                              Column(children: [
                                Container(
                                  decoration: BoxDecoration(color: Colors.brown.shade50, borderRadius: BorderRadius.circular(12)),
                                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                                    IconButton(
                                      onPressed: () => Provider.of<CartProvider>(context, listen: false).removeItem(menu),
                                      icon: Icon(Icons.remove_rounded, color: Colors.brown.shade700),
                                    ),
                                    Text('$qty', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF8B4513))),
                                    IconButton(
                                      onPressed: () => Provider.of<CartProvider>(context, listen: false).addItem(menu),
                                      icon: Icon(Icons.add_rounded, color: Colors.brown.shade700),
                                    ),
                                  ]),
                                ),
                                const SizedBox(height: 8),
                                IconButton(
                                  onPressed: () => Provider.of<CartProvider>(context, listen: false).removeAll(menu),
                                  icon: Icon(Icons.delete_outline, color: Colors.grey.shade600),
                                ),
                              ]),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // checkout area
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)
                  ]),
                  child: Column(
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text('Total Pesanan:', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey.shade700)),
                        Text('Rp ${totalPrice.toStringAsFixed(0)}', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF8B4513))),
                      ]),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pesanan berhasil dikonfirmasi! 🎉'), backgroundColor: const Color(0xFF8B4513)));
                            Provider.of<CartProvider>(context, listen: false).clearCart();
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B4513), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: Text('Konfirmasi Pesanan', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
