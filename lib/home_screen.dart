
import 'package:coll_proj/book_screen.dart';
import 'package:coll_proj/furniture_screen.dart';
import 'package:coll_proj/image_picker.dart';
import 'package:coll_proj/mobile.dart';
import 'package:coll_proj/profile.dart';
import 'package:coll_proj/search_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import 'getx_controller.dart';
import 'prod_info.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final ProductController productController = Get.put(ProductController());
  
  void _navigateToProductDetail(int productId) {
    final product = productController.productList.firstWhere((prod) => prod['id'] == productId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }
  @override
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: ListView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      children: [
        const SizedBox(height: 50),
        Row(
          children: [
            // const Icon(Icons.menu, size: 30),
            const Spacer(),
            const Text(
              "esell-hub",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500, color: Colors.blue),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const SearchList();
                }));
              },
              child: const Icon(Icons.search, size: 30),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.settings, size: 30),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          "All Featured",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.black),
        ),
        const SizedBox(height: 25),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              buildCategory(context, "Furnitures", "assets/furniture.png", FurnitureScreen()),
              const SizedBox(width: 10),
              buildCategory(context, "Books", "assets/books.png", BooksScreen()),
              const SizedBox(width: 10),
              buildCategory(context, "Mobiles", "assets/moto.png", MobileScreens()),
              const SizedBox(width: 10),
              // buildCategory(context, "Cars", "assets/cars.png", null),
              // const SizedBox(width: 10),
              // buildCategory(context, "Sports", "assets/sport.png", null),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Recommendations",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
        ),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 300,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5,
          ),
          itemCount: productController.productList.length,
          itemBuilder: (context, index) {
            final product = productController.productList[index];
            return GestureDetector(
              onTap: () => _navigateToProductDetail(productController.productList[index]['id']),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      product["image"],
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(
                    product["name"]!,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product["price"]!,
                    style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 40, 38, 38)),
                  ),
                  const SizedBox(height: 5),
                  RatingBar.builder(
                    initialRating: product["rating"],
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemSize: 15,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                    itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                    onRatingUpdate: (value) {},
                  ),
                  const Divider(),
                ],
              ),
            );
          },
        ),
      ],
    ),
    bottomNavigationBar: BottomNavigationBar(
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
          icon: GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return const MultiImagePicker();
              }));
            },
          ),
          label: "Add",
        ),
        BottomNavigationBarItem(
          icon: GestureDetector(
            child: const Icon(Icons.account_circle_rounded),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const Profile();
              }));
            },
          ),
          label: "Account",
        )
      ],
    ),
  );
}

Widget buildCategory(BuildContext context, String title, String imagePath, Widget? screen) {
  return GestureDetector(
    onTap: () {
      if (screen != null) {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => screen));
      }
    },
    child: Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
            image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
          ),
        ),
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        )
      ],
    ),
  );
}

}