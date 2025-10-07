
import 'package:coll_proj/getx_controller.dart';
import 'package:coll_proj/mobile_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MobileScreens extends StatefulWidget {
  const MobileScreens({super.key});

  @override
  State<MobileScreens> createState() => _MobileScreensState();
}

class _MobileScreensState extends State<MobileScreens> {
  final ProductController productController = Get.put(ProductController());
  void _navigateToProductDetail(int productId) {
    final product = productController.mobileList.firstWhere((prod) => prod['id'] == productId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MobileDetailScreen(product: product),
      ),
    );
  }
  @override
 Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text("Mobiles",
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
              itemCount: productController.mobileList.length,
              itemBuilder: (context, index){
                final product1=productController.mobileList[index];
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: GestureDetector(
                    onTap: () =>  _navigateToProductDetail(productController.mobileList[index]['id']),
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