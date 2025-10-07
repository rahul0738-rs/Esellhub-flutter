import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coll_proj/firebaseNotification/notification_service.dart';
import 'package:coll_proj/firebaseNotification/send_notification.dart';
import 'package:coll_proj/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

class ConfirmationPage extends StatefulWidget {
  final String orderNumber;
  final String productId; // Pass product ID instead of full map

  const ConfirmationPage({
    super.key,
    required this.orderNumber,
    required this.productId,
  });

  @override
  State<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage> {
  late DateTime estimatedDelivery;
  bool _isLoading = true;
  Map<String, dynamic>? productData;
  
  NotificationService notificationService=NotificationService();
  
  @override
  void initState() {
    super.initState();
    estimatedDelivery = DateTime.now().add(const Duration(days: 10));
    _fetchProductData();
    notificationService.requestNotificationPermission();
    notificationService.getDeviceToken();
    notificationService.firebaseInit(context);
    notificationService.initLocalNotification(context);
    notificationService.setUpInteractMessage(context);
  }

  Future<void> _fetchProductData() async {
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('products')
          .doc(widget.productId)
          .get();

      if (doc.exists) {
        setState(() {
          productData = doc.data() as Map<String, dynamic>;
          _isLoading = false;
        });
      } else {
        throw Exception("Product not found");
      }
    } catch (e) {
      debugPrint("Error fetching product: $e");
      setState(() => _isLoading = false);
    }
  }

  String _formatDate(DateTime date) {
    return DateFormat('EEEE, MMMM d').format(date);
  }

  double _parsePrice(dynamic price) {
  if (price is double) {
    return price;
  } else if (price is String) {
    return double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
  } else {
    return 0.0;
  }
}

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (productData == null) {
      return const Scaffold(
        body: Center(child: Text("Product not found")),
      );
    }

    final double price = _parsePrice(productData!['price']);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle, color: Colors.green, size: 80),
            ),
            const SizedBox(height: 20),
            Column(
              children: [
                Text(
                  'Thank you for your purchase!',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your order #${widget.orderNumber} has been has been under verification.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.shopping_cart, size: 20),
                        SizedBox(width: 8),
                        Text('Order Details:',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _OrderItem(
                      name: productData!['name'] ?? 'Product',
                      price: price,
                    ),
                    const Divider(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TOTAL:',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Rs ${price.toStringAsFixed(2)}',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Estimated Delivery: ${_formatDate(estimatedDelivery)}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Track order logic
                    },
                    child: const Text('Track Your Order'),
                  ),
                ),
                const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () async {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Validation"),
                                  content: Text("Order sent to agent for verification"),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the dialog
                                      },
                                      child: Text("Cancel"),
                                    ),
                                    ElevatedButton(
                                      onPressed: () async {
                                        EasyLoading.show(status: "Sending...");

                                        try {
                                          // ✅ Fetch pro from Firebase
                                          DocumentSnapshot productSnapshot = await FirebaseFirestore.instance
                                              .collection('products') // Change collection name if needed
                                              .doc(widget.productId) // Assuming 'id' is Firestore document id
                                              .get();

                                          if (productSnapshot.exists) {
                                            Map<String, dynamic> productData = productSnapshot.data() as Map<String, dynamic>;

                                            // ✅ Send Notification
                                            await SendNotification.sendNotificationUsingApi(
                                              token: "eAJLkpz-SHePcxFWeLA2o7:APA91bEHpYVeCRpcoBggkJSnPAh9Mb6hSTd-SdB2MYoYjEHcYcUhaoyY7S7BsjwkdUqrCflXVK-3A5bfmoSpCGL69O8NE-jkbNgdIh8RU58GXPfs6Xzpbzg",
                                              title: "ESell-Hub",
                                              body: "You clicked on product ID: ${productData['id']}",
                                              data: {
                                                "screen": "order",
                                                "productId": productData['id'].toString(),
                                                "productName": productData['title'],
                                                "productImage": productData['image'], // Use consistent key naming
                                              },
                                            );

                                            EasyLoading.dismiss();

                                            // ✅ Navigate to HomeScreen
                                            Navigator.of(context).pop();
                                          } else {
                                            EasyLoading.dismiss();
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text("Product not found")),
                                            );
                                          }
                                        } catch (e) {
                                          EasyLoading.dismiss();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text("Error: $e")),
                                          );
                                        }
                                      },
                                      child: Text("Confirm"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: const Text('Buy Confirm'),
                        ),
                      ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String name;
  final double price;

  const _OrderItem({required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Text('Rs ${price.toStringAsFixed(2)}'),
        ],
      ),
    );
  }
}
