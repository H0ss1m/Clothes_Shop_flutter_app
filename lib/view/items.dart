import 'package:flutter/material.dart';
import 'package:shop/controller/data/data.dart';
import 'package:shop/view/product_detail.dart';
import 'package:shop/view/utils/widgets.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  // TODO: Add state variable for selectedCategory and filteredProductsList

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: Add search and filter/sort bar (price range, ratings, latest)
      // TODO: Wrap with RefreshIndicator for pull-to-refresh
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // TODO: Wire category selection to filter the displayed products list
              categorie(),
              // TODO: Display empty state widget when filtered products list is empty
              // TODO: Implement pagination / lazy-loading for large product catalogs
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
