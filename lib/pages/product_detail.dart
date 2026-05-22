import 'package:flutter/material.dart';
import 'package:shop/utils/colors.dart';
import 'package:shop/utils/widgets.dart';

class ProductDetail extends StatefulWidget {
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

  void _incrementQuantity() {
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
              Image.asset(
                widget.image,
                height: 308,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              Text(
                widget.name,
                style: TextStyle(fontSize: 20, fontWeight: .bold),
              ),
              Text(
                widget.description,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              _productCuantity(
                quantity: _quantity,
                price:widget.price.toString(),
                incrementQuantity: _incrementQuantity,
                decrementQuantity: _decrementQuantity,
              ),
              mainButton(text: "Add To Cart", onPressed: () {}),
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
