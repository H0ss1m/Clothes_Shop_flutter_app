# Shop Flutter Project

Welcome to the **Shop** project! This is a modern, beautifully designed Flutter application featuring onboarding screens, user authentication (Login & Register), and a responsive shopping home screen with categories, banner promotions, a product grid, and a product details screen.

---

## 🛠️ Project Setup & Getting Started

### Prerequisites
Before running this project, make sure you have:
* **Flutter SDK**: Installed and configured (recommended version: `^3.11.5`).
* **Android SDK / Xcode**: For running on simulators or physical devices.
* **IDE**: VS Code or Android Studio with Flutter/Dart extensions installed.

### How to Run the Project
1. Clone the repository to your local machine.
2. Open the project folder in your terminal.
3. Run the following command to download and install all dependencies:
   ```bash
   flutter pub get
   ```
4. Start your emulator/simulator or connect your physical device.
5. Run the project in development mode:
   ```bash
   flutter run
   ```

---

## 📦 Dependencies & Packages

This project utilizes several pub packages to provide modern styling, fluid animations, and custom UI components. Below is the list of dependencies along with their descriptions and official documentation links:

| Dependency | Description | Documentation Link |
| :--- | :--- | :--- |
| **smooth_page_indicator** | Used to draw beautiful, animated page indicators for the Onboarding slides. | [pub.dev/packages/smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator) |
| **flutter_svg** | Enables parsing and rendering of SVG vector illustrations (used in onboarding graphics). | [pub.dev/packages/flutter_svg](https://pub.dev/packages/flutter_svg) |
| **get** | A powerful utility offering state management, routing, and dependency injection. | [pub.dev/packages/get](https://pub.dev/packages/get) |
| **google_fonts** | Dynamically loads and styles Google fonts. This app uses the *Montserrat* font. | [pub.dev/packages/google_fonts](https://pub.dev/packages/google_fonts) |
| **carousel_slider_plus** | Used on the Home screen to render a horizontal scrolling promo banner slider with autoplay. | [pub.dev/packages/carousel_slider_plus](https://pub.dev/packages/carousel_slider_plus) |
| **iconsax_plus** | Provides access to clean, modern vector icons used throughout the bottom bar and FAB. | [pub.dev/packages/iconsax_plus](https://pub.dev/packages/iconsax_plus) |
| **water_drop_nav_bar** | A gorgeous bottom navigation bar that features a water-droplet splash animation when transitioning tabs. | [pub.dev/packages/water_drop_nav_bar](https://pub.dev/packages/water_drop_nav_bar) |
| **cupertino_icons** | Standard iOS-style icon assets for Flutter. | [pub.dev/packages/cupertino_icons](https://pub.dev/packages/cupertino_icons) |

---

## 📁 Folder Structure

```text
lib/
│
├── main.dart            # Application Entry Point & Route Definitions
│
├── pages/               # Application Screens
│   ├── onboard.dart     # 3-Step Onboarding Slides
│   ├── get_start.dart   # "Get Started" Welcome / Welcome Screen
│   ├── login.dart       # User Login Screen
│   ├── register.dart    # User Registration Screen
│   ├── home.dart        # Main Dashboard Page (Search, Banner, Categories & Featured Products)
│   ├── items.dart       # Items Listing Page
│   ├── product_detail.dart # Product Details & Quantity Selector Page
│   └── profile.dart     # User Profile Page
│
└── utils/               # App Utilities, Configuration & Shared Code
    ├── colors.dart      # Application Color Palette Configuration
    ├── data.dart        # Static Mock Data (Products, Categories)
    └── widgets.dart     # Custom Global Widgets
```

---

## 🎨 Custom Widgets

All global reusable custom widgets are located in [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart). Here is a detailed breakdown of each widget, how to use it, and how to edit it.

---

### 1. `mainButton`
A custom, screen-wide button styled with rounded corners and configurable colors. Perfect for Call-To-Action operations like logins, registration, and adding items to the cart.

#### Parameters:
* `text` (String): The text displayed on the button.
* `onPressed` (VoidCallback): Action to execute when the button is clicked.
* `backgroundColor` (Color): Fill color of the button (defaults to `primaryColor`).
* `borderColor` (Color): Border outline color (defaults to `primaryColor`).
* `textColor` (Color): Button text color (defaults to `Colors.white`).
* `fontSize` (double): Text size (defaults to `18`).

#### Code Example:
```dart
mainButton(
  text: "Add To Cart",
  onPressed: () {
    print("Item added to cart!");
  },
)
```

#### How to Edit:
Open [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart) and look for `Widget mainButton(...)`. Here you can adjust internal layout, such as modifying the padding:
```dart
padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
```
Or changing the corner radius:
```dart
borderRadius: BorderRadius.circular(10),
```

---

### 2. `inputField`
A styled form input wrapper around Flutter's `TextFormField`. It supports error validation, keyboard configuration, and password visibility toggling.

#### Parameters:
* `controller` (TextEditingController): Form controller to read the user's input.
* `label` (String): Title label of the input.
* `hint` (String): Inline placeholder hint.
* `keyboardType` (TextInputType): Defaults to standard text input.
* `prefixIcon` (IconData): Leading icon (defaults to `Icons.email`).
* `suffixIcon` (IconData?): Trailing icon for password field visibility toggling.
* `isPassword` (bool): Obscures text if set to `true`.
* `validator` (String? Function(String?)?): Function for validating text input.
* `onIconPressed` (VoidCallback?): Callback when clicking the suffix icon.

#### Code Example:
```dart
inputField(
  controller: _passwordController,
  label: "Password",
  hint: "Enter your password",
  keyboardType: TextInputType.visiblePassword,
  isPassword: true,
  prefixIcon: Icons.lock,
  validator: (value) {
    if (value == null || value.isEmpty) return "Please enter your password";
    return null;
  },
)
```

#### How to Edit:
Open [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart) and search for `inputField(...)`. Inside, you can modify the decorative borders or colors in the `InputDecoration`:
```dart
border: OutlineInputBorder(), // Swap this with custom styling, e.g. UnderlineInputBorder()
```

---

### 3. `product`
A beautiful grid card showing a product's image, name, description, price, and star rating. It fits into a grid view and navigates to details when tapped.

#### Parameters:
* `onTap` (VoidCallback): Event listener when user taps on the card.
* `image` (String): Product image path.
* `name` (String): Product title.
* `description` (String): Brief description text.
* `price` (String): Price representation (e.g. `"399 EGP"`).

#### Code Example:
```dart
product(
  image: "assets/images/clothes.png",
  name: "Cotton T-Shirt",
  description: "High quality 100% cotton",
  price: "250 EGP",
  onTap: () {
    // Action to view details
  },
)
```

#### How to Edit:
Open [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart) and edit `Widget product(...)`.
> [!NOTE]
> There is a commented section at the bottom of the card content:
> ```dart
> // Text(
> //   "(49 Reviews)",
> //   style: TextStyle(fontSize: 10, color: Colors.grey),
> // ),
> ```
> Un-commenting this might cause layout overflow on smaller screens. You can customize the styling or put elements in flexible containers like `Expanded` or `Flexible` to prevent errors.

---

### 4. `categorie`
A horizontal scrolling widget that renders circular category icons using a list of category models. It automatically fetches data from `categoriesList`.

#### Code Example:
```dart
categorie()
```

#### How to Edit:
Find the `categorie()` widget in [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart). You can edit:
* Height of the scrolling row (currently `120`).
* Radius size of the `CircleAvatar` (currently `35`).
* Style of the text label beneath the circles.

---

### 5. `products`
A custom GridView manager that lays out up to 5 products in a 2-column format. It utilizes the individual `product` card widget internally.

#### Parameters:
* `productsList` (List<Map<String, dynamic>>): Array of maps representing product objects.
* `onTaped` (Function(int)): Triggers when a product index is clicked.

#### Code Example:
```dart
products(
  productsList: productsList,
  onTaped: (index) {
    print("Selected index: $index");
  },
)
```

#### How to Edit:
Locate `products(...)` in [lib/utils/widgets.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/widgets.dart). You can edit the layout parameters in the grid delegate:
* `crossAxisCount` (currently `2` columns).
* `childAspectRatio` (currently `0.5`).
* Change the number of items displayed by adjusting: `productsList.length > 5 ? 5 : productsList.length`.

---

## 🛠️ Main Functions in the Codebase

Here is a summary of the core functions defined in the project:

| Function / Method | File Location | Purpose |
| :--- | :--- | :--- |
| `main()` | [lib/main.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/main.dart) | Entry point of the Flutter application; boots up the application widget. |
| `_onItemSelected(int index)` | [lib/pages/home.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/pages/home.dart) | Triggers bottom navigation tab changes, updating the selected index and animating the main `PageView`. |
| `_incrementQuantity()` | [lib/pages/product_detail.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/pages/product_detail.dart) | Increments the local quantity state on the product details page. |
| `_decrementQuantity()` | [lib/pages/product_detail.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/pages/product_detail.dart) | Decrements the local quantity state on the product details page (keeps minimum of 1). |
| `appBar({required context})` | [lib/pages/login.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/pages/login.dart) & [lib/pages/home.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/pages/home.dart) | Shared helper methods generating standardized app bars (Login back-button or Home logo app bar). |

---

## 🧑‍💻 How to Customize & Develop (Beginners Guide)

If you are new to Flutter or this project, here is how you can perform common modifications:

### 1. Modifying the App's Primary Color
All themes reference `primaryColor`. To change it:
* Open [lib/utils/colors.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/colors.dart).
* Change `const Color primaryColor = Color(0xffF83758);` to your preferred hex value.

### 2. Updating Mock Data (Products and Categories)
To add new mock products or categories:
* Open [lib/utils/data.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/utils/data.dart).
* Add a new map entry inside `productsList` or `categoriesList`:
  ```dart
  {
    "name": "New Awesome Shoes",
    "description": "Very comfortable running shoes.",
    "price": "599 EGP",
    "image": "assets/images/new_shoe.png",
  }
  ```
* Make sure your asset images are stored in `assets/images/` and updated in `pubspec.yaml` if they are new.

### 3. Adding a New Screen
To add a new page (e.g., `CartPage` or `SettingsPage`):
1. Create a new Dart file in `lib/pages/`, e.g., `cart_page.dart`.
2. Define a basic StatelessWidget or StatefulWidget:
   ```dart
   import 'package:flutter/material.dart';

   class CartPage extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return Scaffold(body: Center(child: Text("Cart")));
     }
   }
   ```
3. Import the file and register the screen in [lib/main.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/main.dart) inside the `routes` property:
   ```dart
   routes: {
     '/getStart': (context) => GetStart(),
     '/login': (context) => Login(),
     '/register': (context) => Register(),
     '/home': (context) => Home(),
     '/cart': (context) => CartPage(), // <-- Register new page here
   }
   ```
4. Navigate from any event handler (like a button click) using:
   ```dart
   Navigator.pushNamed(context, '/cart');
   ```

---

## 🔄 Adding State Management

As your shop project grows, managing state (like adding products to a shopping cart, keeping items saved in a wishlist, or managing user sessions) locally inside widgets with `setState` can become complex.

Fortunately, **GetX** is already added to this project's dependencies (`get: ^4.7.3` in `pubspec.yaml`). Here is how you can use GetX or other state management solutions:

### Option A: Using GetX (Recommended & Pre-configured)

#### Step 1: Change MaterialApp to GetMaterialApp
Open [lib/main.dart](file:///e:/Working/Programing/Learning/Flutter/4/shop/lib/main.dart) and change `MaterialApp` to `GetMaterialApp`:
```dart
import 'package:get/get.dart'; // Import GetX

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( // Changed from MaterialApp
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: GoogleFonts.montserrat().fontFamily,
      ),
      home: Home(),
      // Use GetPage routing system if desired, or stay with routes map
      routes: { ... }, 
    );
  }
}
```

#### Step 2: Define a Controller
Create a state controller (e.g. `lib/controllers/cart_controller.dart`) to store your reactive variables:
```dart
import 'package:get/get.dart';

class CartController extends GetxController {
  // Reactive list using .obs
  var cartItems = <Map<String, dynamic>>[].obs;

  // Compute total price
  double get totalPrice {
    return cartItems.fold(0.0, (sum, item) {
      // Parse EGP price string to double for computation
      final cleanPrice = double.tryParse(item['price'].replaceAll(RegExp(r'[^0-9]'), '')) ?? 0.0;
      return sum + (cleanPrice * item['quantity']);
    });
  }

  void addToCart(Map<String, dynamic> product, int quantity) {
    // Add product along with chosen quantity
    cartItems.add({...product, 'quantity': quantity});
  }
}
```

#### Step 3: Implement Controller in UI
Use `Get.put` to initialize the controller and `Obx` to listen for real-time changes in the view:
```dart
import 'package:get/get.dart';
import 'package:shop/controllers/cart_controller.dart';

class ProductDetail extends StatelessWidget {
  // Instantiate/Retrieve Controller
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    // inside build, update "Add To Cart" button to add item
    return mainButton(
      text: "Add To Cart", 
      onPressed: () {
        cartController.addToCart({
          "name": widget.name,
          "price": widget.price,
          "image": widget.image,
        }, _quantity);
        Get.snackbar("Success", "Item added to cart!");
      }
    );
  }
}
```

---

### Option B: Using Provider
If you want to use the standard Provider architecture:
1. Add `provider` to dependencies in `pubspec.yaml`:
   ```yaml
   dependencies:
     provider: ^6.1.1
   ```
2. Create a model class extending `ChangeNotifier`:
   ```dart
   class CartProvider extends ChangeNotifier {
     final List<Map<String, dynamic>> _cartItems = [];
     List<Map<String, dynamic>> get cartItems => _cartItems;

     void addItem(Map<String, dynamic> item) {
       _cartItems.add(item);
       notifyListeners();
     }
   }
   ```
3. Wrap `MyApp` in `main.dart` with a `ChangeNotifierProvider`:
   ```dart
   runApp(
     ChangeNotifierProvider(
       create: (context) => CartProvider(),
       child: const MyApp(),
     ),
   );
   ```
4. Access values in screen files using:
   * Read-only: `Provider.of<CartProvider>(context, listen: false).addItem(item);`
   * Reactive read: `final cart = context.watch<CartProvider>().cartItems;`

---

## 👨‍💻 Author

Created and Maintained by: **Hossam Hassan**
