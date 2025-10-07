
import 'dart:developer';

import 'package:get/get.dart';

class ProductController extends GetxController {
  var allProducts=<Map<String,dynamic>>[].obs;
  var filteredProducts = <Map<String, dynamic>>[].obs;
  // Declare the productList as an observable list
  var productList = <Map<String, dynamic>>[
    {
      'id':1,
      "title":"Furniture",
      "image": "assets/images/furniture2.png",
      "name": "Furniture for sale",
      "price": "Rs 10,000",
      'description': "Material: Synthetic\nSole Material: Rubber\nPattern: Printed\nFastening & Back Detail: Lace-Up\nNet Quantity (N): 1\nUpper Material: Mesh fabric\n",
      "rating": 3.0,
      "location":"Warje,Pune",
    },
    {
      'id':2,
      "title":"Shoes",
      "image": "assets/images/shoes.png",
      "name": "Men's Sport Shoes",
      'description': "Material: Synthetic\nSole Material: Rubber\nPattern: Printed\nFastening & Back Detail: Lace-Up\n",
      "price": "Rs 2000",
      "location":"Deccan,Pune",
      "rating": 4.5,
    },
    {
      'id':3,
      "title":"Sports",
      "image": "assets/images/tennis.png",
      "name": "Tennis Kit",
      'description': "Material: Synthetic\nSole Material: Rubber\nPattern: Printed\nFastening & Back Detail: Lace-Up\nNet Quantity (N): 1\nUpper Material: Mesh fabric\n",
      "price": "Rs 4000",
      "location":"Narhe,Pune",
      "rating": 4.0,
    },
    {
      'id':4,
      "title":"Sports",
      "image": "assets/images/cricket_kit.png",
      "name": "Cricket kit",
      'description': "Material: Synthetic\nSole Material: Rubber\nPattern: Printed\nFastening & Back Detail: Lace-Up\nNet Quantity (N): 1\nUpper Material: Mesh fabric\n",
      "price": "Rs 4000",
      "location":"Katraj,Pune",
      "rating": 4.0,
    }
  ].obs;
  var mobileList = <Map<String,dynamic>>[
    {
      "id":1,
      'image':"assets/mobiles/iphone.png",
      "price":"Rs 30,000",
      "name":"iphone 13 pro",
      "location":"Swargate,Pune",
      "rating": 4.0,
      'description':"Brand: XYZ Mobile\nModel: XYZ Pro 5G\nDisplay: 6.7-inch AMOLED, 120Hz refresh rate\nProcessor: Qualcomm Snapdragon 8 Gen 2\nRAM & Storage: 8GB RAM, 256GB Internal Storage\nBattery: 5000mAh, 65W Fast Charging\nOperating System: Android 14 with XYZ UI\n\nCamera System:\n- Rear Cameras: 108MP (Primary) + 12MP (Ultra-Wide) + 8MP (Telephoto)\n- Front Camera: 32MP for selfies & video calls\n- 4K video recording, Night mode, AI enhancements\n\nFeatures:\n- In-display fingerprint sensor\n- Dual stereo speakers with Dolby Atmos\n- 5G connectivity with Wi-Fi 6E\n- IP68 water and dust resistance\n- Gorilla Glass Victus protection\n\nBox Contents:\n- XYZ Pro 5G Smartphone\n- 65W Fast Charger\n- USB Type-C Cable\n- SIM Ejector Tool\n- Quick Start Guide"

    },
    {
      "id":2,
      'image':"assets/mobiles/redmi.png",
      "price":"Rs 8000",
      "name":"redmi 9 pro",
      "location":"Narhe,Pune",
      "rating": 3.0,
      'description': "Brand: XYZ Mobile\nModel: XYZ Pro 5G\nDisplay: 6.7-inch AMOLED, 120Hz refresh rate\nProcessor: Qualcomm Snapdragon 8 Gen 2\nRAM & Storage: 8GB RAM, 256GB Internal Storage\nBattery: 5000mAh, 65W Fast Charging\nOperating System: Android 14 with XYZ UI\n\nCamera System:\n- Rear Cameras: 108MP (Primary) + 12MP (Ultra-Wide) + 8MP (Telephoto)\n- Front Camera: 32MP for selfies & video calls\n- 4K video recording, Night mode, AI enhancements\n\nFeatures:\n- In-display fingerprint sensor\n- Dual stereo speakers with Dolby Atmos\n- 5G connectivity with Wi-Fi 6E\n- IP68 water and dust resistance\n- Gorilla Glass Victus protection\n\nBox Contents:\n- XYZ Pro 5G Smartphone\n- 65W Fast Charger\n- USB Type-C Cable\n- SIM Ejector Tool\n- Quick Start Guide"

    },
    {
      "id":3,
      'image':"assets/mobiles/sam23.png",
      "price":"Rs 40,000",
      "name":"Samsung S23",
      "location":"Katraj,Pune",
      "rating": 3.5,
      'description': "Brand: XYZ Mobile\nModel: XYZ Pro 5G\nDisplay: 6.7-inch AMOLED, 120Hz refresh rate\nProcessor: Qualcomm Snapdragon 8 Gen 2\nRAM & Storage: 8GB RAM, 256GB Internal Storage\nBattery: 5000mAh, 65W Fast Charging\nOperating System: Android 14 with XYZ UI\n\nCamera System:\n- Rear Cameras: 108MP (Primary) + 12MP (Ultra-Wide) + 8MP (Telephoto)\n- Front Camera: 32MP for selfies & video calls\n- 4K video recording, Night mode, AI enhancements\n\nFeatures:\n- In-display fingerprint sensor\n- Dual stereo speakers with Dolby Atmos\n- 5G connectivity with Wi-Fi 6E\n- IP68 water and dust resistance\n- Gorilla Glass Victus protection\n\nBox Contents:\n- XYZ Pro 5G Smartphone\n- 65W Fast Charger\n- USB Type-C Cable\n- SIM Ejector Tool\n- Quick Start Guide"
    },
    {
      "id":4,
      'image':"assets/mobiles/vivo2.png",
      "price":"Rs 10,000",
      "name":"Samsung S23",
      "location":"Pimpri,Pune",
      "rating": 4.0,
      'description': "Brand: XYZ Mobile\nModel: XYZ Pro 5G\nDisplay: 6.7-inch AMOLED, 120Hz refresh rate\nProcessor: Qualcomm Snapdragon 8 Gen 2\nRAM & Storage: 8GB RAM, 256GB Internal Storage\nBattery: 5000mAh, 65W Fast Charging\nOperating System: Android 14 with XYZ UI\n\nCamera System:\n- Rear Cameras: 108MP (Primary) + 12MP (Ultra-Wide) + 8MP (Telephoto)\n- Front Camera: 32MP for selfies & video calls\n- 4K video recording, Night mode, AI enhancements\n\nFeatures:\n- In-display fingerprint sensor\n- Dual stereo speakers with Dolby Atmos\n- 5G connectivity with Wi-Fi 6E\n- IP68 water and dust resistance\n- Gorilla Glass Victus protection\n\nBox Contents:\n- XYZ Pro 5G Smartphone\n- 65W Fast Charger\n- USB Type-C Cable\n- SIM Ejector Tool\n- Quick Start Guide"
    },
    {
      "id":5,
      'image':"assets/mobiles/iphone2.png",
      "price":"Rs 15,000",
      "name":"iphone 11",
      "location":"Warje,Pune",
      "rating": 2.0,
      'description': "Brand: XYZ Mobile\nModel: XYZ Pro 5G\nDisplay: 6.7-inch AMOLED, 120Hz refresh rate\nProcessor: Qualcomm Snapdragon 8 Gen 2\nRAM & Storage: 8GB RAM, 256GB Internal Storage\nBattery: 5000mAh, 65W Fast Charging\nOperating System: Android 14 with XYZ UI\n\nCamera System:\n- Rear Cameras: 108MP (Primary) + 12MP (Ultra-Wide) + 8MP (Telephoto)\n- Front Camera: 32MP for selfies & video calls\n- 4K video recording, Night mode, AI enhancements\n\nFeatures:\n- In-display fingerprint sensor\n- Dual stereo speakers with Dolby Atmos\n- 5G connectivity with Wi-Fi 6E\n- IP68 water and dust resistance\n- Gorilla Glass Victus protection\n\nBox Contents:\n- XYZ Pro 5G Smartphone\n- 65W Fast Charger\n- USB Type-C Cable\n- SIM Ejector Tool\n- Quick Start Guide"

    }
  ].obs;
  var furnitureList = <Map<String,dynamic>>[
    {
      "id":1,
      'image':"assets/furnitures/furniture1.png",
      "price":"Rs 15,000",
      "name":"Furniture for sale",
      "location":"Akurdi,Pune",
      "rating": 4.0,
     'description': "Brand: HomeStyle\nProduct Type: Wooden Sofa Set\nMaterial: Solid Sheesham Wood\nSeating Capacity: 3+1+1\nCushion Material: High-Density Foam with Cotton Fabric Cover\nFinish: Walnut Finish\n\nFeatures:\n- Ergonomic design for maximum comfort\n- Durable and termite-resistant solid wood construction\n- Handcrafted with a premium glossy finish\n- Removable and washable cushion covers\n- Sturdy backrest and armrest for enhanced support\n\nDimensions:\n- 3-Seater: 72\" x 30\" x 34\" (L x W x H)\n- Single-Seater: 28\" x 30\" x 34\"\n- Cushion Thickness: 4 inches\n\nCare Instructions:\n- Clean with a dry cloth to remove dust\n- Avoid direct exposure to sunlight and moisture\n- Use a mild wood polish occasionally to maintain shine\n\nBox Contents:\n- 1 Three-Seater Sofa\n- 2 Single-Seater Chairs\n- 5 Cushions\n- Assembly Manual"
    },
    {
      "id":2,
      'image':"assets/furnitures/furniture2.png",
      "price":"Rs 10,000",
      "name":"Furniture for sale",
      "location":"Ambegaon,Pune",
      "rating": 3.0,
      'description': "Brand: HomeStyle\nProduct Type: Wooden Sofa Set\nMaterial: Solid Sheesham Wood\nSeating Capacity: 3+1+1\nCushion Material: High-Density Foam with Cotton Fabric Cover\nFinish: Walnut Finish\n\nFeatures:\n- Ergonomic design for maximum comfort\n- Durable and termite-resistant solid wood construction\n- Handcrafted with a premium glossy finish\n- Removable and washable cushion covers\n- Sturdy backrest and armrest for enhanced support\n\nDimensions:\n- 3-Seater: 72\" x 30\" x 34\" (L x W x H)\n- Single-Seater: 28\" x 30\" x 34\"\n- Cushion Thickness: 4 inches\n\nCare Instructions:\n- Clean with a dry cloth to remove dust\n- Avoid direct exposure to sunlight and moisture\n- Use a mild wood polish occasionally to maintain shine\n\nBox Contents:\n- 1 Three-Seater Sofa\n- 2 Single-Seater Chairs\n- 5 Cushions\n- Assembly Manual"
    },
    {
      "id":3,
      'image':"assets/furnitures/furniture4.png",
      "price":"Rs 20,000",
      "name":"Furniture for sale",
      "location":"Katraj,Pune",
      "rating": 3.5,
      'description': "Brand: HomeStyle\nProduct Type: Wooden Sofa Set\nMaterial: Solid Sheesham Wood\nSeating Capacity: 3+1+1\nCushion Material: High-Density Foam with Cotton Fabric Cover\nFinish: Walnut Finish\n\nFeatures:\n- Ergonomic design for maximum comfort\n- Durable and termite-resistant solid wood construction\n- Handcrafted with a premium glossy finish\n- Removable and washable cushion covers\n- Sturdy backrest and armrest for enhanced support\n\nDimensions:\n- 3-Seater: 72\" x 30\" x 34\" (L x W x H)\n- Single-Seater: 28\" x 30\" x 34\"\n- Cushion Thickness: 4 inches\n\nCare Instructions:\n- Clean with a dry cloth to remove dust\n- Avoid direct exposure to sunlight and moisture\n- Use a mild wood polish occasionally to maintain shine\n\nBox Contents:\n- 1 Three-Seater Sofa\n- 2 Single-Seater Chairs\n- 5 Cushions\n- Assembly Manual"
    },
    {
      "id":4,
      'image':"assets/furnitures/furniture3.png",
      "price":"Rs 10,000",
      "name":"Furniture for sale",
      "location":"kothrud,Pune",
      "rating": 4.0,
      'description': "Brand: HomeStyle\nProduct Type: Wooden Sofa Set\nMaterial: Solid Sheesham Wood\nSeating Capacity: 3+1+1\nCushion Material: High-Density Foam with Cotton Fabric Cover\nFinish: Walnut Finish\n\nFeatures:\n- Ergonomic design for maximum comfort\n- Durable and termite-resistant solid wood construction\n- Handcrafted with a premium glossy finish\n- Removable and washable cushion covers\n- Sturdy backrest and armrest for enhanced support\n\nDimensions:\n- 3-Seater: 72\" x 30\" x 34\" (L x W x H)\n- Single-Seater: 28\" x 30\" x 34\"\n- Cushion Thickness: 4 inches\n\nCare Instructions:\n- Clean with a dry cloth to remove dust\n- Avoid direct exposure to sunlight and moisture\n- Use a mild wood polish occasionally to maintain shine\n\nBox Contents:\n- 1 Three-Seater Sofa\n- 2 Single-Seater Chairs\n- 5 Cushions\n- Assembly Manual"

    },
    {
      "id":5,
      'image':"assets/furnitures/furniture5.png",
      "price":"Rs 9000",
      "name":"Furniture for sale",
      "location":"KarveNagar,Pune",
      "rating": 2.0,
      'description': "Brand: HomeStyle\nProduct Type: Wooden Sofa Set\nMaterial: Solid Sheesham Wood\nSeating Capacity: 3+1+1\nCushion Material: High-Density Foam with Cotton Fabric Cover\nFinish: Walnut Finish\n\nFeatures:\n- Ergonomic design for maximum comfort\n- Durable and termite-resistant solid wood construction\n- Handcrafted with a premium glossy finish\n- Removable and washable cushion covers\n- Sturdy backrest and armrest for enhanced support\n\nDimensions:\n- 3-Seater: 72\" x 30\" x 34\" (L x W x H)\n- Single-Seater: 28\" x 30\" x 34\"\n- Cushion Thickness: 4 inches\n\nCare Instructions:\n- Clean with a dry cloth to remove dust\n- Avoid direct exposure to sunlight and moisture\n- Use a mild wood polish occasionally to maintain shine\n\nBox Contents:\n- 1 Three-Seater Sofa\n- 2 Single-Seater Chairs\n- 5 Cushions\n- Assembly Manual"
    }
  ].obs;
  var booksList = <Map<String,dynamic>>[
    {
      "id":1,
      'image':"assets/books/book1.png",
      "price":"Rs 200",
      "name":"Milk and Money",
      "location":"Akurdi,Pune",
      "rating": 4.0,
     'description': "Title: The Art of Thinking Clearly\nAuthor: Rolf Dobelli\nGenre: Psychology, Self-Improvement\nLanguage: English\nPages: 384\nPublisher: HarperCollins\nPublication Date: April 2013\nISBN: 978-0062219695\n\nSummary:\n- A practical guide that explains 99 cognitive biases and logical fallacies that influence decision-making.\n- Helps readers recognize and avoid common thinking errors.\n- Based on psychological research, real-life examples, and behavioral economics.\n\nKey Features:\n- Easy-to-read, short chapters for quick understanding.\n- Ideal for students, professionals, and decision-makers.\n- International bestseller translated into 40+ languages.\n\nWhy Read This Book?\n- Improves critical thinking and problem-solving skills.\n- Helps in making better financial, business, and personal decisions.\n- Engaging storytelling with real-life examples.\n\nBox Contents:\n- 1 Paperback Book\n- Bookmark (Limited Edition)\n- Author's Note (Exclusive to First Edition)"
    },
    {
      "id":2,
      'image':"assets/books/book2.png",
      "price":"Rs 400",
      "name":"Sculpture",
      "location":"Ambegaon,Pune",
      "rating": 3.0,
     'description': "Title: The Art of Thinking Clearly\nAuthor: Rolf Dobelli\nGenre: Psychology, Self-Improvement\nLanguage: English\nPages: 384\nPublisher: HarperCollins\nPublication Date: April 2013\nISBN: 978-0062219695\n\nSummary:\n- A practical guide that explains 99 cognitive biases and logical fallacies that influence decision-making.\n- Helps readers recognize and avoid common thinking errors.\n- Based on psychological research, real-life examples, and behavioral economics.\n\nKey Features:\n- Easy-to-read, short chapters for quick understanding.\n- Ideal for students, professionals, and decision-makers.\n- International bestseller translated into 40+ languages.\n\nWhy Read This Book?\n- Improves critical thinking and problem-solving skills.\n- Helps in making better financial, business, and personal decisions.\n- Engaging storytelling with real-life examples.\n\nBox Contents:\n- 1 Paperback Book\n- Bookmark (Limited Edition)\n- Author's Note (Exclusive to First Edition)"
    },
    {
      "id":3,
      'image':"assets/books/book3.png",
      "price":"Rs 500",
      "name":"How to Stop Worring and Start Living",
      "location":"Katraj,Pune",
      "rating": 3.5,
      'description': "Title: The Art of Thinking Clearly\nAuthor: Rolf Dobelli\nGenre: Psychology, Self-Improvement\nLanguage: English\nPages: 384\nPublisher: HarperCollins\nPublication Date: April 2013\nISBN: 978-0062219695\n\nSummary:\n- A practical guide that explains 99 cognitive biases and logical fallacies that influence decision-making.\n- Helps readers recognize and avoid common thinking errors.\n- Based on psychological research, real-life examples, and behavioral economics.\n\nKey Features:\n- Easy-to-read, short chapters for quick understanding.\n- Ideal for students, professionals, and decision-makers.\n- International bestseller translated into 40+ languages.\n\nWhy Read This Book?\n- Improves critical thinking and problem-solving skills.\n- Helps in making better financial, business, and personal decisions.\n- Engaging storytelling with real-life examples.\n\nBox Contents:\n- 1 Paperback Book\n- Bookmark (Limited Edition)\n- Author's Note (Exclusive to First Edition)"
    },
    {
      "id":4,
      'image':"assets/books/book4.png",
      "price":"Rs 1000",
      "name":"The Two Towers",
      "location":"kothrud,Pune",
      "rating": 4.0,
      'description': "Title: The Art of Thinking Clearly\nAuthor: Rolf Dobelli\nGenre: Psychology, Self-Improvement\nLanguage: English\nPages: 384\nPublisher: HarperCollins\nPublication Date: April 2013\nISBN: 978-0062219695\n\nSummary:\n- A practical guide that explains 99 cognitive biases and logical fallacies that influence decision-making.\n- Helps readers recognize and avoid common thinking errors.\n- Based on psychological research, real-life examples, and behavioral economics.\n\nKey Features:\n- Easy-to-read, short chapters for quick understanding.\n- Ideal for students, professionals, and decision-makers.\n- International bestseller translated into 40+ languages.\n\nWhy Read This Book?\n- Improves critical thinking and problem-solving skills.\n- Helps in making better financial, business, and personal decisions.\n- Engaging storytelling with real-life examples.\n\nBox Contents:\n- 1 Paperback Book\n- Bookmark (Limited Edition)\n- Author's Note (Exclusive to First Edition)"
    },
    {
      "id":5,
      'image':"assets/books/book5.png",
      "price":"Rs 350",
      "name":"Change the Way You Thinking",
      "location":"KarveNagar,Pune",
      "rating": 2.0,
      'description': "Title: The Art of Thinking Clearly\nAuthor: Rolf Dobelli\nGenre: Psychology, Self-Improvement\nLanguage: English\nPages: 384\nPublisher: HarperCollins\nPublication Date: April 2013\nISBN: 978-0062219695\n\nSummary:\n- A practical guide that explains 99 cognitive biases and logical fallacies that influence decision-making.\n- Helps readers recognize and avoid common thinking errors.\n- Based on psychological research, real-life examples, and behavioral economics.\n\nKey Features:\n- Easy-to-read, short chapters for quick understanding.\n- Ideal for students, professionals, and decision-makers.\n- International bestseller translated into 40+ languages.\n\nWhy Read This Book?\n- Improves critical thinking and problem-solving skills.\n- Helps in making better financial, business, and personal decisions.\n- Engaging storytelling with real-life examples.\n\nBox Contents:\n- 1 Paperback Book\n- Bookmark (Limited Edition)\n- Author's Note (Exclusive to First Edition)"
    }
  ].obs;

  @override
  void onInit() {
    super.onInit();
    mergeAllProducts();
    filteredProducts.assignAll(allProducts);
    log("product lenght: ${allProducts.length}"); // Initially show all products
  }
  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.assignAll(allProducts); // Reset to all products if search is empty
    } else {
      filteredProducts.assignAll(
        allProducts.where(
          (product) => product["name"].toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
  void mergeAllProducts(){
    allProducts.clear();
    allProducts.addAll(mobileList);
    allProducts.addAll(furnitureList);
    allProducts.addAll(booksList);
  }
  // Add a new product to the list
  void addProduct(Map<String, dynamic> product) {
    productList.add(product);
    mobileList.add(product);
  }

  // Remove a product from the list
  void removeProduct(int index) {
    productList.removeAt(index);
  }

  // Update a product in the list
  void updateProduct(int index, Map<String, dynamic> updatedProduct) {
    productList[index] = updatedProduct;
  }
}