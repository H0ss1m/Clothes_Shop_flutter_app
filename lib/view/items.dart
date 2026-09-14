import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop/controller/controller.dart';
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
    final Controller controller = Get.find<Controller>();
    return Scaffold(
      // TODO: Add search and filter/sort bar (price range, ratings, latest)
      // TODO: Wrap with RefreshIndicator for pull-to-refresh
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // TODO: Wire category selection to filter the displayed products list
                categorie(categoryLoading: controller.categoryLoading.value, categoriesList: controller.categoriesList),
                // TODO: Display empty state widget when filtered products list is empty
                // TODO: Implement pagination / lazy-loading for large product catalogs
                products(
                  productsList: controller.productsList,
                  onTaped: (index) {
                    Get.to(
                      ProductDetail(
                        image: controller.productsList[index].image,
                        name: controller.productsList[index].name,
                        description: controller.productsList[index].description,
                        price: controller.productsList[index].price.toString(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
