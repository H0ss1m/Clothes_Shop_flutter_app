import 'package:flutter/material.dart';
import 'package:shop/model/product_model.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:shop/controller/data/data.dart';

Widget mainButton({
  required String text,
  required VoidCallback onPressed,
  Color backgroundColor = primaryColor,
  Color borderColor = primaryColor,
  Color textColor = Colors.white,
  double fontSize = 18,
  // TODO: Add isLoading flag and disabled state support with spinner indicator
}) {
  return Row(
    children: [
      Expanded(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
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
    child: Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            clipBehavior: .antiAlias,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            // TODO: Use Image.network instead of Image.asset
            child: Image.asset(
              image,
              height: 196,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                // Name
                Text(
                  name,
                  maxLines: 3,
                  overflow: .ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                //Description
                Text(
                  description,
                  style: TextStyle(fontSize: 10),
                  maxLines: 2,
                  overflow: .ellipsis,
                ),
                //Price
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                //Rating Stars
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(Icons.star, color: Colors.yellow, size: 16);
                      }),
                    ),

                    // ========= Commented because overflow =========
                    /*
                       You can uncomment these if you want.
                       but you will find overflow error.
                       you can fix it by customizing based on size of the screen.
                    */
                    // ========= Commented because overflow =========
                    // Number of rates
                    // TODO: Make reviews count responsive / flexible to prevent render overflow on smaller screens
                    // Text(
                    //   "(49 Reviews)",
                    //   style: TextStyle(fontSize: 10, color: Colors.grey),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// TODO: Accept onCategorySelected callback parameter to handle filtering
Widget categorie() {
  return SizedBox(
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: categoriesList.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(categoriesList[index]["icon"]),
                radius: 35,
              ),
              Text(
                categoriesList[index]["title"],
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget products({
  required List<ProductModel> productsList,
  required Function(int) onTaped,
}) {
  // TODO: Add pagination, dynamic grid childAspectRatio based on device screen size, and empty list state
  return GridView.builder(
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 5,
      crossAxisSpacing: 5,
      childAspectRatio: 0.49,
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
}
