import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class ReceiptScreen extends StatelessWidget {
  final List<MenuItem> items;
  final double subtotal;
  final double tax;
  final double total;

  const ReceiptScreen({
    super.key,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
  });

  // Helper widget for dashed divider line
  Widget _buildDashedLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: List.generate(
          35,
          (index) => Expanded(
            child: Container(
              height: 1.2,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: Colors.grey[400],
            ),
          ),
        ),
      ),
    );
  }

  // Simple visual barcode using black vertical bars
  Widget _buildBarcode() {
    const widths = [
      2.0, 4.0, 1.5, 3.0, 2.0, 1.5, 4.5, 2.0, 1.5, 3.5,
      2.0, 1.5, 2.5, 4.0, 1.5, 3.0, 2.0, 1.5, 4.0, 2.0,
      3.0, 1.5, 2.0, 4.0, 1.5, 2.5, 3.5, 1.5, 2.0, 3.0,
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: widths
          .map(
            (w) => Container(
              width: w,
              height: 55,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              color: Colors.black87,
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            children: [
              // Scrollable Receipt Paper Content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.coffee,
                        size: 38,
                        color: Color(0xFF4B2E1E),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Daily Grind Cafe",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "24 Oct 2023, 14:35",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        "Receipt #8842",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Ordered Items List
                      ...items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${item.name} x ${item.quantity}",
                                style: const TextStyle(fontSize: 15),
                              ),
                              Text(
                                "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                                style: const TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),

                      _buildDashedLine(),

                      // Subtotal & Tax
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Subtotal:", style: TextStyle(fontSize: 15)),
                          Text(
                            "\$${subtotal.toStringAsFixed(2)}",
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Tax:", style: TextStyle(fontSize: 15)),
                          Text(
                            "\$${tax.toStringAsFixed(2)}",
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),

                      _buildDashedLine(),

                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total:",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "\$${total.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Paid & Change
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Paid:", style: TextStyle(fontSize: 15)),
                          Text(
                            "\$${total.toStringAsFixed(2)}",
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Change:", style: TextStyle(fontSize: 15)),
                          Text("\$0.00", style: TextStyle(fontSize: 15)),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Barcode + Number + Thank You
                      _buildBarcode(),
                      const SizedBox(height: 6),
                      const Text(
                        "9876543210987",
                        style: TextStyle(fontSize: 12, letterSpacing: 1.5),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "THANK YOU!",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // Bottom Buttons: Print & New Order
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3B77BC),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Receipt sent to printer!"),
                            ),
                          );
                        },
                        child: const Text(
                          "Print",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEDF0F5),
                          foregroundColor: Colors.black87,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text(
                          "New Order",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
