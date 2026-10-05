import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shop/view/utils/widgets.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  // TODO: Fetch and manage actual cartItems state from provider/controller/Supabase
  final List<Map<String, dynamic>> cartItems = [
    {
      'productId': 'prod_001',
      'title': 'Sample Product 1',
      'price': 49.99,
      'amount': 2,
      'image':
          'https://msbcqmgomjmnxasjvooy.supabase.co/storage/v1/object/public/items/Screenshot%202026-01-18%20021901.png',
    },
    {
      'productId': 'prod_002',
      'title': 'Sample Product 2',
      'price': 29.99,
      'amount': 1,
      'image':
          'https://msbcqmgomjmnxasjvooy.supabase.co/storage/v1/object/public/items/Screenshot%202026-01-18%20021901.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return CartDesktop(cartItems: cartItems);
          }
          return CartMobile(cartItems: cartItems);
        },
      ),
    );
  }
}

class CartMobile extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartMobile({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      leading: Image.network(
                        item['image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image),
                      ),
                      title: Text(item['title']),
                      subtitle: Text(
                        'Qty: ${item['amount']} - \$${item['price']}',
                      ),
                      trailing: Text(
                        'ID: ${item['productId']}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              child: mainButton(
                text: 'Checkout',
                maxHeight: 60,
                onPressed: () {
                  // TODO: Navigate to checkout page
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Text(
                                  'Order Summary',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartDesktop extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartDesktop({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ----------------- LEFT PART: Order Summary & Shipping -----------------
              Expanded(
                flex: 4,
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(height: 32),

                        // Total Price of Cart Products
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Total Products Price:',
                              style: TextStyle(fontSize: 16),
                            ),
                            // TODO: Calculate total price dynamically from cartItems
                            Text(
                              '\$129.97',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Shipping Fee
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Shipping Fee:',
                              style: TextStyle(fontSize: 16),
                            ),
                            // TODO: Calculate shipping fee based on location or rules
                            Text(
                              '\$10.00',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 32),

                        // Overall Total
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Total:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // TODO: Calculate grand total (products price + shipping fee)
                            Text(
                              '\$139.97',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Checkout Button
                        mainButton(
                          text: 'Proceed to Checkout',
                          maxHeight: 50,
                          onPressed: () {
                            // TODO: Handle checkout action and navigation
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 24),

              // ----------------- RIGHT PART: Cart Items ListView -----------------
              Expanded(
                flex: 6,
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cart Items (${cartItems.length})',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: ListView.builder(
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartItems[index];

                              // Extract item fields
                              final String productId = item['productId'] ?? '';
                              final String title = item['title'] ?? '';
                              final double price =
                                  (item['price'] as num?)?.toDouble() ?? 0.0;
                              final int amount = item['amount'] ?? 1;
                              final String image = item['image'] ?? '';

                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      // Product Image
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          image,
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Container(
                                                    width: 80,
                                                    height: 80,
                                                    color: Colors.grey.shade200,
                                                    child: const Icon(
                                                      Icons.broken_image,
                                                    ),
                                                  ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),

                                      // Product Details (Title, ID, Price)
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'ID: $productId',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              '\$${price.toStringAsFixed(2)}',
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.deepPurple,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Quantity / Amount Display & Actions
                                      Column(
                                        children: [
                                          Text(
                                            'Amount: $amount',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          // TODO: Add quantity increment / decrement handlers
                                          // TODO: Add remove item button & callback
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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
