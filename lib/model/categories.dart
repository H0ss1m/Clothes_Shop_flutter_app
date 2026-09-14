class Categories {
  final String title;
  final String image;

  Categories({required this.title, required this.image});

  factory Categories.fromJson(Map<String, dynamic> json) {
    return Categories(
      title: json['title']?.toString() ?? json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? json['image_url']?.toString() ?? json['icon']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'image': image,
    };
  }
}