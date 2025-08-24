import 'package:flutter/material.dart';
import '../models/promotion.dart';
import 'payment_page.dart';

class VoucherDetailPage extends StatelessWidget {
  final Promotion promo;

  const VoucherDetailPage({super.key, required this.promo});

  @override
  Widget build(BuildContext context) {
    final double originalPrice = promo.price ?? 0;
    final int discount = promo.discount ?? 50; // default diskon
    final double discountedPrice =
        originalPrice - (originalPrice * discount / 100);

    return Scaffold(
      appBar: AppBar(
        title: Text(promo.title ?? "Voucher Detail"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar
            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: promo.image != null
                      ? Image.asset(
                          promo.image!,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.image, size: 80, color: Colors.grey),
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "$discount% OFF",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Detail
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    promo.title ?? "Voucher",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "Rp${originalPrice.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Rp${discountedPrice.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    promo.description ??
                        "No description available for this voucher.",
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      Icon(Icons.calendar_today, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text(
                        "Redeem from Today until 02 Oct 2025",
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: const [
                      Icon(Icons.star, size: 18, color: Colors.orange),
                      SizedBox(width: 8),
                      Text(
                        "Featured in collection: Makan-makan di Mall",
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "375 people bought this",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Tombol BUY NOW
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              
              Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PaymentPage(promo: promo),
    ),
  );

            },
            child: const Text(
              "BUY NOW",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,  
              ),
            ),
          ),
        ),
      ),
    );
  }
}
