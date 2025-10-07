import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coll_proj/prod_infobysearch.dart'; // Make sure this file exists
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SearchList extends StatefulWidget {
  const SearchList({super.key});

  @override
  State createState() => _SearchListState();
}

class _SearchListState extends State<SearchList> {
  final TextEditingController searchController = TextEditingController();
  List<Product> products = [];
  List<Product> filteredProducts = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('products')
          .orderBy('timestamp', descending: true)
          .get();

      List<Product> tempProducts = [];

      for (var doc in querySnapshot.docs) {
        tempProducts.add(Product.fromFirestore(doc));
      }


      setState(() {
        products = tempProducts;
        filteredProducts = tempProducts;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load products. Please try again.';
        isLoading = false;
      });
      debugPrint('Error fetching products: $e');
    }
  }

  void _searchProducts(String query) {
    setState(() {
      filteredProducts = products.where((product) {
        final title = product.title.toLowerCase();
        final description = product.description.toLowerCase();
        final searchLower = query.toLowerCase();
        return title.contains(searchLower) || description.contains(searchLower);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Products")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: _searchProducts,
              decoration: const InputDecoration(
                hintText: 'Search...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (errorMessage.isNotEmpty)
              Expanded(child: Center(child: Text(errorMessage)))
            else if (filteredProducts.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    searchController.text.isEmpty
                        ? "No products available"
                        : "No matching products found",
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return _buildProductCard(product);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(Product product) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context){
            return ProductDetailBySearch(product: product);
          }));
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
              ),
              child: product.images.isNotEmpty
                  ? SizedBox(
                    height: 120,
                    width: 100,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: product.images.first,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: (context, url, error) => const Icon(Icons.error),
                        ),
                      ),
                  )
                  : const Center(child: Icon(Icons.image, size: 40)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 7,),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.red),
                      const SizedBox(width: 4),
                      Text(
                        product.location,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }
}

class Product {
  final String id;
  final String title;
  final double price;
  final String description;
  final String location;
  final List<String> images;
  final DateTime? timestamp;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.location,
    required this.images,
    this.timestamp,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      title: data['title'] ?? 'No Title',
      price: (data['price'] ?? 0).toDouble(),
      location: data['location']??"Maharashtra",
      description: data['description'] ?? 'No Description',
      images: List<String>.from(data['images'] ?? []),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate(),
    );
  }
}
