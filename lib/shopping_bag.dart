 import 'package:flutter/material.dart';

class ShoppingBag extends StatefulWidget {
  const ShoppingBag({super.key});

  @override
  State<ShoppingBag> createState() => _ShoppingBagState();
}

class _ShoppingBagState extends State<ShoppingBag> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Bag",
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w600,
          color: Colors.blue
        ),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 200,
                  height: 160,
                  decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  //border: Border.all(color: Colors.black.withOpacity(0.2)),
                  image:const DecorationImage(image: AssetImage("assets/images/shoes.png"),
                  fit: BoxFit.cover)
                  ), 
                ),
                const Expanded(
                  child:Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Men's Sport Shoes",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400
                      ),),
                      SizedBox(height: 10,),
                      Text("most iconic sneaker of all-time, this original Chicago",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400
                      ),),
                      SizedBox(height: 10,),
                      Text("Delivery by 10 april 2025",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600
                      ),)
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40,),
            Container(
              height: 1,
              width: 400,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black.withOpacity(0.4))
              ),
            ),
            const SizedBox(height: 15,),
            const Text("Order Payments Details",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600
              )
            ),
            const SizedBox(height: 20,),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Order Amounts",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400
                )),
                //Spacer(),
                Text("Rs 2000",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600
                )),
              ],
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Convenience",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400
                )),
                //Spacer(),
                Text("Apply Coupon",
                  style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 252, 154, 147)
                )),
              ],
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery Charge",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400
                )),
                //Spacer(),
                Text("Free",
                  style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 252, 154, 147)
                )),
              ],
            ),
            const SizedBox(height: 30,),
            Container(
              height: 1,
              width: 400,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black.withOpacity(0.4))
              ),
            ),
            const SizedBox(height: 30,),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Order total",
                  style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600
                )),
                //Spacer(),
                Text("Rs 2000",
                  style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                )),
              ],
            ),
            const Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("EMI Available",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400
                )),
                SizedBox(width: 10,),
                Text("Details",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 252, 154, 147)
                )),
              ],
            ),
            const SizedBox(height: 30,),
            Container(
              height: 1,
              width: 400,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black.withOpacity(0.4))
              ),
            ),
            const SizedBox(height: 20,),
            Center(
              child: ElevatedButton(
                onPressed: (){}, 
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  minimumSize:const Size(200, 50),
                  backgroundColor: Colors.white
                ),
                child: const Text("Proceed Payment",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                 ),)
              ),
            )
          ],
        ),
      ),
    );
  }
}