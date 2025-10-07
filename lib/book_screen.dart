
import 'package:coll_proj/book_details.dart';
import 'package:coll_proj/getx_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final ProductController productController = Get.put(ProductController());
   void _navigateToProductDetail(int productId) {
    final product = productController.booksList.firstWhere((prod) => prod['id'] == productId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BooksDetailsScreen(product: product),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text("Books",
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w600,
          color: Colors.blue
        ),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: productController.booksList.length,
              itemBuilder: (context, index){
                final product1=productController.booksList[index];
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: GestureDetector(
                    onTap: () =>  _navigateToProductDetail(productController.booksList[index]['id']),
                    child: Container(
                      padding:const EdgeInsets.only(left: 10,bottom: 5,top: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black.withOpacity(0.1)),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      height: 160,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(product1['image'],width: 130,height: 150,fit: BoxFit.cover,)),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product1['name'],
                                    style:const TextStyle(
                                       fontSize: 18,
                                      fontWeight: FontWeight.w600
                                    ),
                                  ),
                                  Text(product1['price'],
                                    style:const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400
                                    ),
                                  ),
                                 //const SizedBox(height: 30,),
                                 Spacer(),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_rounded),
                                      Text(product1['location'],style:const  TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400
                                      ),)
                                    ],
                                  )
                                ],
                                 ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}