import 'package:flutter/material.dart';
import 'package:shop/pages/product_detail.dart';
import 'package:shop/utils/data.dart';
import 'package:shop/utils/widgets.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              categorie(),
              products(
                productsList: productsList,
                onTaped: (index) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetail(
                        image: productsList[index]["image"],
                        name: productsList[index]["name"],
                        description: productsList[index]["description"],
                        price: productsList[index]["price"],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
