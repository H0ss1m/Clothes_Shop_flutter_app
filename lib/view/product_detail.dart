import 'package:flutter/material.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:shop/view/utils/widgets.dart';

class ProductDetail extends StatefulWidget {
  // TODO: Refactor to accept a complete Product model containing ID, gallery images, rating, stock, and variations
  const ProductDetail({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });
  final String image;
  final String name;
  final String description;
  final String price;

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int _quantity = 1;
  // TODO: Add state variables for selected size, color, and wishlist status

  void _incrementQuantity() {
    // TODO: Verify against maximum available stock before incrementing
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    setState(() {
      if (_quantity > 1) {
        _quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        // TODO: Add actions: Favorite toggle button and Share button
        centerTitle: true,
        title: const Text(
          "Product",
          style: TextStyle(fontSize: 20, fontWeight: .bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            spacing: 10,
            children: [
              // Product Image with fallback
              _buildDetailImage(widget.image),
              Text(
                widget.name,
                style: TextStyle(fontSize: 20, fontWeight: .bold),
              ),
              Text(
                widget.description,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              // TODO: Add Size selector widget (e.g. S, M, L, XL, XXL)
              // TODO: Add Color swatch selection options
              _productCuantity(
                quantity: _quantity,
                price:widget.price.toString(),
                incrementQuantity: _incrementQuantity,
                decrementQuantity: _decrementQuantity,
              ),
              mainButton(
                text: "Add To Cart",
                onPressed: () {
                  // TODO: Add product with chosen quantity and variants to cart provider/database and show SnackBar feedback
                },
              ),
              // TODO: Add 'Buy Now' instant checkout button
              // TODO: Add product rating summary, customer reviews section, and related products carousel
            ],
          ),
        ),
      ),
    );
  }
}

Widget _productCuantity({
  required int quantity,
  required String price,
  required Function() incrementQuantity,
  required Function() decrementQuantity,
}) {
  return Row(
    mainAxisAlignment: .spaceBetween,
    children: [
      Text(
        price,
        style: TextStyle(fontSize: 20, color: primaryColor, fontWeight: .bold),
      ),
      Row(
        spacing: 20,
        children: [
          MaterialButton(
            onPressed: decrementQuantity,
            color: quantity > 1 ? primaryColor : Colors.grey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            minWidth: 50,
            child: Icon(Icons.remove, size: 20, color: Colors.white),
          ),
          Text(
            quantity.toString(),
            style: TextStyle(fontSize: 20, fontWeight: .bold),
          ),
          MaterialButton(
            onPressed: incrementQuantity,
            color: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            minWidth: 50,
            child: Icon(Icons.add, size: 20, color: Colors.white),
          ),
        ],
      ),
    ],
  );
}

Widget _buildDetailImage(String image) {
  if (image.isEmpty) {
    return Container(
      height: 308,
      width: double.infinity,
      color: Colors.grey.shade100,
      child: const Icon(Icons.image_not_supported_outlined, size: 64, color: Colors.grey),
    );
  }
  if (image.startsWith('http://') || image.startsWith('https://')) {
    return Image.network(
      image,
      height: 308,
      width: double.infinity,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          height: 308,
          width: double.infinity,
          color: Colors.grey.shade100,
          child: const Center(
            child: SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 308,
          width: double.infinity,
          color: Colors.grey.shade100,
          child: const Icon(Icons.broken_image_outlined, size: 64, color: Colors.grey),
        );
      },
    );
  }
  return Image.asset(
    image,
    height: 308,
    width: double.infinity,
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        height: 308,
        width: double.infinity,
        color: Colors.grey.shade100,
        child: const Icon(Icons.broken_image_outlined, size: 64, color: Colors.grey),
      );
    },
  );
}
