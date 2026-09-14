import 'package:carousel_slider_plus/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop/model/categories.dart';
import 'package:shop/model/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Controller extends GetxController {
  final CarouselSliderController controller = CarouselSliderController();
  RxInt selectedIndex = 0.obs;
  final PageController pageController = PageController(initialPage: 0);
  RxBool onLoad = true.obs;
  RxBool categoryLoading = true.obs;
  var productsList = <ProductModel>[].obs;
  var categoriesList = <Categories>[].obs;

  @override
  void onInit() {
    getProductsList();
    getCategoriesList();
    super.onInit();
  }

  void onItemSelected(int index) {
    selectedIndex.value = index;

    if (pageController.hasClients) {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutQuad,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  Future<List<ProductModel>> getProductsList() async {
    try {
      final response = await Supabase.instance.client.from("product").select();
      productsList.assignAll(
        response.map((e) => ProductModel.fromJson(e)).toList(),
      );
      debugPrint('==================== Product data is = $response');
      onLoad.value = false;
      return productsList;
    } catch (e) {
      debugPrint(e.toString());
      onLoad.value = false;
      return [];
    }
  }

  Future<List<Categories>> getCategoriesList() async {
    try {
      final response = await Supabase.instance.client
          .from("categories")
          .select();
      categoriesList.assignAll(
        response.map((e) => Categories.fromJson(e)).toList(),
      );
      debugPrint('==================== Category data is = $response');
      categoryLoading.value = false;
      return categoriesList;
    } catch (e) {
      debugPrint(e.toString());
      categoryLoading.value = false;
      return [];
    }
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Controller>(() => Controller());
  }
}
