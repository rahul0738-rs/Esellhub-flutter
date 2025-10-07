import 'package:coll_proj/buy_product.dart';
import 'package:coll_proj/chatting.dart';
import 'package:coll_proj/map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  double _currentRating = 0.0;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.product["rating"] ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.product['title'],
          style: const TextStyle(
              fontSize: 25, fontWeight: FontWeight.w600, color: Colors.blue),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 300,
                width: 500,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black.withOpacity(0.1)),
                  image: DecorationImage(
                    image: AssetImage(widget.product['image']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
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
                initialRating: _currentRating,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 16,
                itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                itemBuilder: (context, _) =>
                    const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (value) {
                  setState(() {
                    _currentRating = value;
                  });
                },
              ),
              const SizedBox(height: 15),
              const Text(
                "Product Details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Text(
                widget.product['description'],
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                child: Row(
                  children: [
                    const Icon(Icons.location_on_rounded),
                    Text(
                      widget.product['location'],
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                    ),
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
              const SizedBox(height: 15),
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
                    },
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
