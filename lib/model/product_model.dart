class ProductModel {
  final int id;
  final String name;
  final String image;
  final List<String> images;
  final double price;
  final String description;
  final String category;
  final String color;
  final List<String> colors;
  final String size;
  final List<String> sizes;
  final String storeName;
  final int amount;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    this.images = const [],
    required this.price,
    required this.description,
    required this.category,
    required this.color,
    this.colors = const [],
    required this.size,
    this.sizes = const [],
    required this.storeName,
    this.amount = 0,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    String extractedImage = '';
    List<String> extractedImages = [];

    if (json['images'] is Map) {
      final map = json['images'] as Map;
      for (var val in map.values) {
        if (val != null && val.toString().isNotEmpty) {
          extractedImages.add(val.toString());
        }
      }
      if (extractedImages.isNotEmpty) {
        extractedImage = extractedImages.first;
      }
    } else if (json['images'] is List) {
      final list = json['images'] as List;
      for (var val in list) {
        if (val != null && val.toString().isNotEmpty) {
          extractedImages.add(val.toString());
        }
      }
      if (extractedImages.isNotEmpty) {
        extractedImage = extractedImages.first;
      }
    } else if (json['images'] is String && (json['images'] as String).isNotEmpty) {
      extractedImage = json['images'];
      extractedImages.add(extractedImage);
    }

    if (extractedImage.isEmpty && json['image'] != null && json['image'].toString().isNotEmpty) {
      extractedImage = json['image'].toString();
      if (extractedImages.isEmpty) {
        extractedImages.add(extractedImage);
      }
    }

    List<String> parsedColors = [];
    if (json['colors'] is List) {
      parsedColors = (json['colors'] as List).map((e) => e.toString()).toList();
    }
    String parsedColor = json['color']?.toString() ?? (parsedColors.isNotEmpty ? parsedColors.first : '');

    List<String> parsedSizes = [];
    if (json['sizes'] is List) {
      parsedSizes = (json['sizes'] as List).map((e) => e.toString()).toList();
    }
    String parsedSize = json['size']?.toString() ?? (parsedSizes.isNotEmpty ? parsedSizes.first : '');

    return ProductModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '',
      image: extractedImage,
      images: extractedImages,
      price: (json['price'] as num?)?.toDouble() ?? double.tryParse(json['price']?.toString() ?? '0.0') ?? 0.0,
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      color: parsedColor,
      colors: parsedColors,
      size: parsedSize,
      sizes: parsedSizes,
      storeName: json['storeName']?.toString() ?? json['store_name']?.toString() ?? '',
      amount: json['ammount'] is int
          ? json['ammount']
          : (json['amount'] is int
              ? json['amount']
              : int.tryParse(json['ammount']?.toString() ?? json['amount']?.toString() ?? '0') ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'images': images,
      'price': price,
      'description': description,
      'category': category,
      'color': color,
      'colors': colors,
      'size': size,
      'sizes': sizes,
      'storeName': storeName,
      'ammount': amount,
    };
  }
}