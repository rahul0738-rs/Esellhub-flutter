import 'package:coll_proj/buy_product.dart';
import 'package:coll_proj/chatting.dart';
import 'package:coll_proj/map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class BooksDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  const BooksDetailsScreen({required this.product,super.key});

  @override
  State<BooksDetailsScreen> createState() => _BooksDetailsScreenState();
}

class _BooksDetailsScreenState extends State<BooksDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:const Text("Books",style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.w600,
        color: Colors.blue
      ),),
      centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(widget.product['image'],width: 500,height: 300,fit: BoxFit.cover,)),
              const SizedBox(height: 16),
              Text(
                widget.product['name'],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                widget.product['price'],
                style: const TextStyle(fontSize: 25, color: Colors.green),
              ),
              const SizedBox(height: 5),
              RatingBar.builder(
                initialRating: widget.product["rating"],
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 16,
                itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (value) {},
              ),
              const SizedBox(height: 15),
              const Text("Product Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500
              ),),
              const SizedBox(height: 8),
              Text(
                widget.product['description'],
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10,),
              GestureDetector(
                child: Row(
                  children: [
                    const Icon(Icons.location_on_rounded),
                    Text(widget.product['location'],style: 
                    const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MapScreen(destination: widget.product['location']),
                    ),
                  );
                },
              ),
              SizedBox(height: 5,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (context) {
                        return const ChatScreen();
                      }));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(),
                        color: Colors.black.withOpacity(0.08),
                      ),
                      child: const Text(
                        "chat",
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    width: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(),
                      color: Colors.black.withOpacity(0.08),
                    ),
                    child: GestureDetector(
                      child: const Text(
                        "Buy",
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                      ),
                      onTap: () {
                        Get.to(() => ConfirmationPage(
                          orderNumber: 'ORD${widget.product['id']}',
                          selectedProduct:widget.product,
                        ));
                      }
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}