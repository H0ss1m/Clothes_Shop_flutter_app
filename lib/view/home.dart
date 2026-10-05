import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:shop/controller/controller.dart';
import 'package:shop/view/cart.dart';
import 'package:shop/view/items.dart';
import 'package:shop/view/product_detail.dart';
import 'package:shop/view/profile.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:shop/view/utils/widgets.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final Controller controller = Get.put(Controller());
    return Scaffold(
      appBar: appBar(context: context),
      // floatingActionButton: _floatingActionButton(),
      bottomNavigationBar: Obx(() {
        return _bottomNavigationBar(
          onItemSelected: controller.onItemSelected,
          selectedIndex: controller.selectedIndex.value,
        );
      }),
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _homePage(controller: controller, context: context),
          Items(),
          Cart(),
          Profile(),
        ],
      ),
    );
  }
}

// AppBar with logo
PreferredSizeWidget appBar({required BuildContext context}) {
  // TODO: Add actions to AppBar (e.g., Notification bell icon with unread badge, drawer toggle)
  return AppBar(
    leading: const SizedBox(),
    centerTitle: true,
    // title: Image.asset("assets/images/logo.png", height: 50,),
    title: Text(
      'RUI',
      style: TextStyle(
        fontSize: 32,
        color: primaryColor,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget _searchBar() {
  // TODO: Attach TextEditingController, add onSubmitted search handler, and add voice search/filter suffix icon
  return TextField(
    scrollPadding: EdgeInsets.all(10),
    decoration: InputDecoration(
      contentPadding: EdgeInsets.all(5),
      hintText: "Search any Product",
      hintStyle: TextStyle(color: Colors.grey),
      prefixIcon: Icon(Icons.search, color: Colors.grey),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
    ),
  );
}

// Here you can change the banner content like background photo
Widget _bannerContent({
  required String image,
  required String title,
  required String subTitle,
}) {
  return Stack(
    children: [
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: primaryColor.withValues(alpha: 0.5),
        ),
        clipBehavior: .antiAlias,
        // TODO: change image to Image.network
        child: Image.asset(
          image,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
      _bannerDetails(image: image, title: title, subTitle: subTitle),
    ],
  );
}

// Here you can change the banner details like discount percentage, product name, colors
// and also the button text
Widget _bannerDetails({
  required String image,
  required String title,
  required String subTitle,
}) {
  // TODO: Pass promotional model / dynamic discount data as parameters
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .start,
      children: [
        SizedBox(
          width: Get.width * 0.5,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subTitle,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  overflow: .ellipsis,
                ),
                maxLines: 2,
              ),
              // Text(
              //   "",
              //   style: TextStyle(fontSize: 18, color: Colors.white, overflow: .fade),
              // ),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {
            // TODO: Navigate to featured promotional products page or specific deal campaign
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            side: BorderSide(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Shop Now",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _banner() {
  // TODO: Load dynamic list of banners from API
  return Column(
    children: [
      CarouselSlider(
        // controller: controller,
        options: CarouselOptions(
          height: 200.0,
          autoPlay: true,
          aspectRatio: 16 / 9,
          viewportFraction: 1,
          enlargeCenterPage: true,
        ),
        items: [
          // TODO: Change this data to dynamic data from backend
          _bannerContent(
            image: "assets/images/banner.jpg",
            title: "50-40% OFF",
            subTitle: "Now in (product) \n All colours",
          ),
          _bannerContent(
            image: "assets/images/banner.jpg",
            title: "50-40% OFF",
            subTitle: "Now in (product) \n All colours",
          ),
          _bannerContent(
            image: "assets/images/banner.jpg",
            title: "50-40% OFF",
            subTitle: "Now in (product) \n All colours",
          ),
        ],
      ),
    ],
  );
}

Widget _bottomNavigationBar({
  required int selectedIndex,
  required Function(int) onItemSelected,
}) {
  // TODO: Add badge count to shopping cart item for active cart quantity
  return WaterDropNavBar(
    backgroundColor: Colors.white,
    onItemSelected: (index) {
      onItemSelected(index);
    },
    selectedIndex: selectedIndex,
    waterDropColor: primaryColor,
    inactiveIconColor: Colors.grey,
    bottomPadding: 10,
    barItems: [
      BarItem(
        filledIcon: IconsaxPlusBold.home_1,
        outlinedIcon: Icons.home_outlined,
      ),
      BarItem(
        filledIcon: IconsaxPlusBold.bag_happy,
        outlinedIcon: IconsaxPlusBold.bag_2,
      ),
      BarItem(
        filledIcon: IconsaxPlusBold.shopping_cart,
        outlinedIcon: Icons.shopping_cart_outlined,
      ),
      BarItem(
        filledIcon: IconsaxPlusBold.user,
        outlinedIcon: Icons.person_outline,
      ),
    ],
  );
}

// Widget _floatingActionButton() {
//   return FloatingActionButton(
//     onPressed: () {
//       // TODO: Navigate to Cart screen with current cart state
//     },
//     backgroundColor: primaryColor,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(200)),
//     child: Icon(IconsaxPlusBold.shopping_bag, color: Colors.white),
//   );
// }

Widget _homePage({
  required Controller controller,
  required BuildContext context,
}) {
  return RefreshIndicator(
    onRefresh: () async {
      controller.productsList.clear();
      controller.categoriesList.clear();
      controller.onLoad.value = true;
      await controller.getProductsList();
      controller.categoryLoading.value = true;
      await controller.getCategoriesList();
    },
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10,
          children: [
            //Search Field
            _searchBar(),
            //Categories
            Obx(
              () => Skeletonizer(
                enabled: controller.categoryLoading.value,
                effect: ShimmerEffect(),
                child: categorie(
                  categoryLoading: controller.categoryLoading.value,
                  categoriesList: controller.categoriesList,
                ),
              ),
            ),
            //Banner
            _banner(),
            //Featured Products
            Obx(
              () => Skeletonizer(
                enabled: controller.onLoad.value,
                child: products(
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
                  productsList: controller.productsList,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
