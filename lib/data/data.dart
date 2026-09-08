// TODO: Replace static mock data with API service / repository calls
// TODO: Define dedicated model classes (e.g., Product, Category) with fromJson/toJson serialization
// TODO: Include additional product fields such as rating, review count, available sizes/colors, and discount price
List<Map<String, dynamic>> productsList = [
  {
    "name": "Mens Starry Sky Printed Shirt 100% Cotton Fabric",
    "description": "Mens Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    "price": "399 EGP",
    "image": "assets/images/clothes.png",
  },
  {
    "name": "Womens Starry Sky Printed Shirt 100% Cotton Fabric",
    "description": "Womens Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    "price": "399 EGP",
    "image": "assets/images/clothes.png",
  },
  {
    "name": "Kids Starry Sky Printed Shirt 100% Cotton Fabric",
    "description": "Kids Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    "price": "399 EGP",
    "image": "assets/images/clothes.png",
  },
  {
    "name": "Beauty Starry Sky Printed Shirt 100% Cotton Fabric",
    "description": "Beauty Fashion Starry Sky Printed Shirt 100% Cotton Fabric",
    "price": "399 EGP",
    "image": "assets/images/clothes.png",
  },
];

// TODO: Fetch category items dynamically from remote database or backend API
List<Map<String, dynamic>> categoriesList = [
  {"title": "Beauty", "icon": "assets/images/beauty.jpg"},
  {"title": "Fashion", "icon": "assets/images/fashion.jpg"},
  {"title": "Kids", "icon": "assets/images/kids.jpg"},
  {"title": "Mens", "icon": "assets/images/mens.jpg"},
  {"title": "Womens", "icon": "assets/images/womens.jpg"},
];