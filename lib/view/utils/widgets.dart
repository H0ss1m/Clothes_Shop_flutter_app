import 'package:flutter/material.dart';
import 'package:shop/model/categories.dart';
import 'package:shop/model/product_model.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

Widget mainButton({
  required String text,
  required VoidCallback onPressed,
  Color backgroundColor = primaryColor,
  Color borderColor = primaryColor,
  Color textColor = Colors.white,
  double fontSize = 18,
  double maxHeight = 50,
  double maxWidth = double.infinity,
  // TODO: Add isLoading flag and disabled state support with spinner indicator
}) {
  return Row(
    children: [
      Expanded(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(maxWidth, maxHeight),
            backgroundColor: backgroundColor,
            side: BorderSide(color: borderColor, width: 2),
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  );
}

// TODO: Refactor inputField to StatefulWidget if internal password visibility toggle state is needed
Widget inputField({
  required TextEditingController controller,
  required String label,
  required String hint,
  TextInputType keyboardType = TextInputType.text,
  IconData prefixIcon = Icons.email,
  IconData? suffixIcon = Icons.visibility,
  bool isPassword = false,
  String? Function(String?)? validator,
  VoidCallback? onIconPressed,
}) {
  return TextFormField(
    controller: controller,
    validator: validator,
    keyboardType: keyboardType,
    obscureText: isPassword,
    decoration: InputDecoration(
      prefixIcon: Icon(prefixIcon),
      suffixIcon: isPassword == true
          ? IconButton(icon: Icon(suffixIcon), onPressed: onIconPressed)
          : null,
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(),
    ),
  );
}

Widget product({
  required VoidCallback onTap,
  required String image,
  required String name,
  required String description,
  required String price,
  // TODO: Add favorite toggle callback and isFavorite boolean parameter
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              color: Colors.grey.shade50,
              child: _buildImage(image),
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Name
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Description
                  Text(
                    description,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Price and rating row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price.startsWith('\$') ? price : '\$$price',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 2),
                          const Text(
                            "4.9",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildImage(String image, {double? height}) {
  if (image.isEmpty) {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.grey.shade100,
      child: const Icon(
        Icons.image_not_supported_outlined,
        size: 36,
        color: Colors.grey,
      ),
    );
  }
  if (image.startsWith('http://') || image.startsWith('https://')) {
    return Image.network(
      image,
      height: height,
      width: double.infinity,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          height: height,
          width: double.infinity,
          color: Colors.grey.shade100,
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          width: double.infinity,
          color: Colors.grey.shade100,
          child: const Icon(
            Icons.broken_image_outlined,
            size: 36,
            color: Colors.grey,
          ),
        );
      },
    );
  }
  return Image.asset(
    image,
    height: height,
    width: double.infinity,
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        height: height,
        width: double.infinity,
        color: Colors.grey.shade100,
        child: const Icon(
          Icons.broken_image_outlined,
          size: 36,
          color: Colors.grey,
        ),
      );
    },
  );
}

// TODO: Accept onCategorySelected callback parameter to handle filtering
Widget categorie({
  required bool categoryLoading,
  required List<Categories> categoriesList,
}) {
  return Skeletonizer(
    enabled: categoryLoading,
    child: SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemCount: categoriesList.length,
        itemBuilder: (context, index) {
          final catImage = categoriesList[index].image;
          final ImageProvider? provider = catImage.isEmpty
              ? null
              : (catImage.startsWith('http://') ||
                        catImage.startsWith('https://')
                    ? NetworkImage(catImage)
                    : AssetImage(catImage) as ImageProvider);

          return Container(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                CircleAvatar(
                  backgroundImage: provider,
                  radius: 35,
                  child: provider == null
                      ? const Icon(
                          Icons.category_outlined,
                          size: 30,
                          color: Colors.grey,
                        )
                      : null,
                ),
                Text(
                  categoriesList[index].title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

Widget products({
  required List<ProductModel> productsList,
  required Function(int) onTaped,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      int crossAxisCount = 2;
      double childAspectRatio = 0.72;

      if (constraints.maxWidth > 1000) {
        crossAxisCount = 4;
        childAspectRatio = 0.75;
      } else if (constraints.maxWidth > 650) {
        crossAxisCount = 3;
        childAspectRatio = 0.74;
      }

      return GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: childAspectRatio,
        ),
        itemCount: productsList.length > 5 ? 5 : productsList.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return product(
            image: productsList[index].image,
            name: productsList[index].name,
            description: productsList[index].description,
            price: productsList[index].price.toString(),
            onTap: () => onTaped(index),
          );
        },
      );
    },
  );
}
