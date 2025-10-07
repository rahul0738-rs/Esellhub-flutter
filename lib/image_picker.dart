import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class MultiImagePicker extends StatefulWidget {
  const MultiImagePicker({super.key});

  @override
  State createState() => _MultiImagePickerState();
}

class _MultiImagePickerState extends State<MultiImagePicker> {
  final List<File> _imageFiles = [];
  final TextEditingController prodDescriptionTextController = TextEditingController();
  final TextEditingController prodNameTextController = TextEditingController();
  final TextEditingController priceTextController = TextEditingController();
  final TextEditingController locationTextController = TextEditingController();

  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  void dispose() {
    prodNameTextController.dispose();
    prodDescriptionTextController.dispose();
    priceTextController.dispose();
    locationTextController.dispose();
    super.dispose();
  }

  Future<void> _pickImagesFromGallery() async {
    final List<XFile> pickedFiles = await ImagePicker().pickMultiImage();
    setState(() {
      _imageFiles.addAll(pickedFiles.map((file) => File(file.path)));
    });
  }

  Future<void> _pickImageFromCamera() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _imageFiles.add(File(pickedFile.path));
      });
    }
  }

  Future<List<String>> _uploadImages(List<File> files) async {
    List<String> downloadUrls = [];
    for (File file in files) {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'product_$timestamp.jpg';
      final ref = _storage.ref('images/$fileName');
      await ref.putFile(file);
      final downloadUrl = await ref.getDownloadURL();
      downloadUrls.add(downloadUrl);
    }
    return downloadUrls;
  }

  Future<void> uploadProductWithImages({
    required String title,
    required String description,
    required double price,
    required String location,
    required List<File> imageFiles,
  }) async {
    try {
      List<String> imageUrls = await _uploadImages(imageFiles);

      await _firestore.collection('products').add({
        'title': title,
        'description': description,
        'price': price,
        'location': location,
        'images': imageUrls,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to upload product: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Post Product")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              const SizedBox(height: 10),
              _buildTextField("Product Name", prodNameTextController),
              const SizedBox(height: 15),
              _buildTextField("Product Details", prodDescriptionTextController),
              const SizedBox(height: 15),
              _buildTextField("Price", priceTextController, keyboardType: TextInputType.number),
              const SizedBox(height: 15),
              _buildTextField("Location", locationTextController),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildImageButton(Icons.camera, "Camera", _pickImageFromCamera),
                    _buildImageButton(Icons.photo_library, "Gallery", _pickImagesFromGallery),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 300, // Fixed height for GridView
                child: _imageFiles.isNotEmpty
                    ? GridView.builder(
                        padding: const EdgeInsets.all(10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: _imageFiles.length,
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  _imageFiles[index],
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 5,
                                top: 5,
                                child: IconButton(
                                  icon: const Icon(Icons.cancel, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      _imageFiles.removeAt(index);
                                    });
                                  },
                                ),
                              ),
                            ],
                          );
                        },
                      )
                    : const Center(child: Text("No Images Selected", style: TextStyle(fontSize: 16))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        if (_imageFiles.isEmpty ||
                            prodNameTextController.text.trim().isEmpty ||
                            prodDescriptionTextController.text.trim().isEmpty ||
                            priceTextController.text.trim().isEmpty ||
                            locationTextController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please fill all fields and select images")),
                          );
                          return;
                        }

                        try {
                          await uploadProductWithImages(
                            title: prodNameTextController.text.trim(),
                            description: prodDescriptionTextController.text.trim(),
                            price: double.tryParse(priceTextController.text.trim()) ?? 0.0,
                            location: locationTextController.text.trim(),
                            imageFiles: _imageFiles,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Product uploaded successfully!')),
                          );

                          // Clear fields after successful upload
                          prodNameTextController.clear();
                          prodDescriptionTextController.clear();
                          priceTextController.clear();
                          locationTextController.clear();
                          setState(() {
                            _imageFiles.clear();
                          });
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: ${e.toString()}')),
                          );
                        }
                      },
                      child: Container(
                        height: 60,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Post",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w600,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller, {TextInputType? keyboardType}) {
    return Container(
      height: 60,
      width: 350,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(243, 243, 243, 1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color.fromRGBO(168, 168, 168, 1), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildImageButton(IconData icon, String label, Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color.fromRGBO(0, 0, 0, 1), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color.fromRGBO(248, 55, 88, 1)),
            const SizedBox(width: 5),
            Text(
              label,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w500,
                fontSize: 20,
                color: const Color.fromRGBO(248, 55, 88, 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
