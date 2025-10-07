import 'dart:developer';

import 'package:coll_proj/firebaseNotification/get_api_key.dart';
import 'package:coll_proj/firebaseNotification/notification_service.dart';
import 'package:coll_proj/firebaseNotification/send_notification.dart';
import 'package:coll_proj/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

class ConfirmationPage extends StatefulWidget {
  final String orderNumber;
  final Map<String, dynamic> selectedProduct;

  const ConfirmationPage({
    super.key,
    required this.orderNumber,
    required this.selectedProduct,
  });

  @override
  State<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage> {
  late DateTime estimatedDelivery;
  bool _isLoading = false;

  NotificationService notificationService=NotificationService();

  @override
  void initState() {
    super.initState();
    estimatedDelivery = DateTime.now().add(const Duration(days: 10));
    _loadData();
    notificationService.requestNotificationPermission();
    notificationService.getDeviceToken();
    notificationService.firebaseInit(context);
    notificationService.initLocalNotification(context);
    notificationService.setUpInteractMessage(context);
  }
  

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Simulate loading
    setState(() => _isLoading = false);
  }

  String _formatDate(DateTime date) {
    return DateFormat('EEEE, MMMM d').format(date);
  }

  double _parsePrice(String priceString) {
    return double.tryParse(priceString.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.selectedProduct;
    final double price = _parsePrice(product['price']);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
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
                    child: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 80,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    children: [
                      Text(
                        'Thank you for your purchase,',
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your order #${widget.orderNumber} has been goes under verification.',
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
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          _OrderItem(
                              name: product['name'], price: price),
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
                          onPressed: () async{
                            // Order tracking logic
                            // GetServerKey getServerkey=GetServerKey();
                            //   String accessToken= await getServerkey.getServerKeyToken();
                            //   log(accessToken);

                          },
                          child: const Text('Track Your Order'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () async{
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

                                          await SendNotification.sendNotificationUsingApi(
                                            token: "foNIy6sTQAuNxBTTXOrZID:APA91bEbBQlenH5U5T7RDl64_v2DgFxb60LbaVBSZ4vdZV21d_6oRByhGTOf7DUG7R-YSBezuHR_JSiO94klj0uIK3mbgqc--veLpHvng6McNJ0b8oIKMtM", 
                                            title: "ESell-Hub", 
                                            body: "product ID: ${product['id']}",
                                            data: {
                                              "screen": "order",
                                              "productId": product['id'].toString(),
                                              "productName": product['title'],
                                              "product image":product['image']
                                            }
                                          );

                                          EasyLoading.dismiss();

                                          // Navigate after dismissing the loader
                                          Navigator.of(context).pushAndRemoveUntil(
                                            MaterialPageRoute(builder: (context) => HomeScreen()), 
                                            (route) => false,
                                          );
                                        },
                                        child: Text("Confirm"),
                                      )
                                      ],
                                    );
                                  },
                                );     
                          },
                          child: const  Text('Buy Confirm'),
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
