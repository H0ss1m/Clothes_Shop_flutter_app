import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:shop/controller/data/data.dart';
import 'package:shop/view/cart.dart';
import 'package:shop/view/items.dart';
import 'package:shop/view/product_detail.dart';
import 'package:shop/view/profile.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:shop/view/utils/widgets.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _selectedIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      _selectedIndex,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutQuad,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context: context),
      floatingActionButton: _floatingActionButton(),
      bottomNavigationBar: _bottomNavigationBar(
        onItemSelected: _onItemSelected,
        pageController: _pageController,
        selectedIndex: _selectedIndex,
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _homePage(controller: _controller, context: context),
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
    title: Image.asset("assets/images/logo.png", height: 50),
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
Widget _bannerContent() {
  return Stack(
    children: [
      Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        clipBehavior: .antiAlias,
        child: Image.asset(
          // TODO: Change to dynamic image fetched from backend / CMS
          "assets/images/banner.jpg",
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
      _bannerDetails(),
    ],
  );
}

// Here you can change the banner details like discount percentage, product name, colors
// and also the button text
Widget _bannerDetails() {
  // TODO: Pass promotional model / dynamic discount data as parameters
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
      mainAxisAlignment: .center,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              "50-40% OFF",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Now in (product)",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            Text(
              "All colours",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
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

Widget _banner({required CarouselSliderController controller}) {
  // TODO: Load dynamic list of banners from API
  return Column(
    children: [
      CarouselSlider(
        controller: controller,
        options: CarouselOptions(
          height: 200.0,
          autoPlay: true,
          aspectRatio: 16 / 9,
          viewportFraction: 1,
          enlargeCenterPage: true,
        ),
        items: [_bannerContent(), _bannerContent(), _bannerContent()],
      ),
    ],
  );
}

Widget _bottomNavigationBar({
  required int selectedIndex,
  required PageController pageController,
  required Function(int) onItemSelected,
}) {
  // TODO: Add badge count to shopping cart item for active cart quantity
  return WaterDropNavBar(
    backgroundColor: Colors.white,
    onItemSelected: (index) {
      onItemSelected(index);
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutQuad,
      );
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

Widget _floatingActionButton() {
  return FloatingActionButton(
    onPressed: () {
      // TODO: Navigate to Cart screen with current cart state
    },
    backgroundColor: primaryColor,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(200)),
    child: Icon(IconsaxPlusBold.shopping_bag, color: Colors.white),
  );
}

Widget _homePage({
  required CarouselSliderController controller,
  required BuildContext context,
}) {
  // TODO: Wrap with RefreshIndicator for pull-to-refresh data reloading
  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        spacing: 10,
        children: [
          //Search Field
          _searchBar(),
          //Categories
          categorie(),
          //Banner
          _banner(controller: controller),
          // TODO: Add 'Flash Sale / Deal of the Day' countdown section
          //Featured Products
          products(
            onTaped: (index) {
              // TODO: Navigate to ProductDetail page passing complete product model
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
            productsList: productsList,
          ),
          // TODO: Add 'Recently Viewed' or 'Trending Items' horizontal list
        ],
      ),
    ),
  );
}
