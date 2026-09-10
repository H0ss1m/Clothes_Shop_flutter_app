import 'package:shop/model/product_model.dart';

// TODO: Replace static mock data with API service / repository calls
// TODO: Define dedicated model classes (e.g., Product, Category) with fromJson/toJson serialization
// TODO: Include additional product fields such as rating, review count, available sizes/colors, and discount price
List<ProductModel> productsList = [
  ProductModel(
    id: 1,
    name: "Mens Starry Sky Printed Shirt 100% Cotton Fabric",
    description: "Mens Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    image: "assets/images/clothes.png",
    category: "Fashion",
    color: "Black",
    size: "M",
  ),
  ProductModel(
    id: 2,
    name: "Womens Starry Sky Printed Shirt 100% Cotton Fabric",
    description: "Womens Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    image: "assets/images/clothes.png",
    category: "Fashion",
    color: "Black",
    size: "M",
  ),
  ProductModel(
    id: 3,
    name: "Womens Starry Sky Printed Shirt 100% Cotton Fabric",
    description: "Womens Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    image: "assets/images/clothes.png",
    category: "Fashion",
    color: "Black",
    size: "M",
  ),
  ProductModel(
    id: 4,
    name: "Kids Starry Sky Printed Shirt 100% Cotton Fabric",
    description: "Kids Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    image: "assets/images/clothes.png",
    category: "Fashion",
    color: "Black",
    size: "M",
  ),
  ProductModel(
    id: 5,
    name: "Beauty Starry Sky Printed Shirt 100% Cotton Fabric",
    description: "Beauty Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    image: "assets/images/clothes.png",
    category: "Fashion",
    color: "Black",
    size: "M",
  ),
];

// TODO: Fetch category items dynamically from remote database or backend API
List<Map<String, dynamic>> categoriesList = [
  {"title": "Beauty", "icon": "assets/images/beauty.jpg"},
  {"title": "Fashion", "icon": "assets/images/fashion.jpg"},
  {"title": "Kids", "icon": "assets/images/kids.jpg"},
  {"title": "Mens", "icon": "assets/images/mens.jpg"},
  {"title": "Womens", "icon": "assets/images/womens.jpg"},
];