// ignore_for_file: use_key_in_widget_constructors, avoid_print, library_private_types_in_public_api

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  File? _profileImage;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  String? _downloadUrl;
  String userId = 'user_123'; // Replace with FirebaseAuth UID if using authentication.

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        _nameController.text = data['name'] ?? '';
        _phoneController.text = data['phone'] ?? '';
        _pincodeController.text = data['pincode'] ?? '';
        _addressController.text = data['address'] ?? '';
        _cityController.text = data['city'] ?? '';
        _stateController.text = data['state'] ?? '';
        _countryController.text = data['country'] ?? '';
        _downloadUrl = data['imageUrl'];
        setState(() {});
      }
    } catch (e) {
      print("Error fetching user data: $e");
    }
  }

  Future<void> _pickImage() async {
    final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        _profileImage = File(pickedImage.path);
      });
    }
  }

  Future<String?> _uploadImage(File image) async {
    try {
      final ref = _storage.ref().child('user_profiles').child('$userId.jpg');
      await ref.putFile(image);
      String url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      print("Error uploading image: $e");
      return null;
    }
  }

  Future<void> _saveProfile() async {
    try {
      String? imageUrl = _downloadUrl;

      if (_profileImage != null) {
        imageUrl = await _uploadImage(_profileImage!);
      }

      await _firestore.collection('users').doc(userId).set({
        'name': _nameController.text,
        'phone': _phoneController.text,
        'pincode': _pincodeController.text,
        'address': _addressController.text,
        'city': _cityController.text,
        'state': _stateController.text,
        'country': _countryController.text,
        'imageUrl': imageUrl,
      });
      _nameController.clear();
    _phoneController.clear();
    _pincodeController.clear();
    _addressController.clear();
    _cityController.clear();
    _stateController.clear();
    _countryController.clear();
    setState(() {
      _profileImage = null;
      _downloadUrl = null;
    });

      Get.snackbar("Success", "Profile updated successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      print("Error saving profile: $e");
      Get.snackbar("Error", "Failed to update profile",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Widget _buildTextField(String hint, TextEditingController controller, {bool obscure = false}) {
    return Container(
      height: 48,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color.fromRGBO(200, 200, 200, 1), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(fontSize: 13),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: GoogleFonts.montserrat(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: const Color.fromRGBO(0, 0, 0, 1),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        title: Text(
          "Profile",
          style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color.fromRGBO(0, 0, 0, 1),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(100),
                    image: _profileImage != null
                        ? DecorationImage(image: FileImage(_profileImage!), fit: BoxFit.cover)
                        : _downloadUrl != null
                            ? DecorationImage(image: NetworkImage(_downloadUrl!), fit: BoxFit.cover)
                            : null,
                  ),
                  child: (_profileImage == null && _downloadUrl == null)
                      ? const Icon(Icons.camera_alt, color: Colors.white, size: 30)
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              _buildSectionTitle("Personal Details"),
              const SizedBox(height: 20),
              _buildLabel("Name"),
              const SizedBox(height: 10),
              _buildTextField("Enter your Name", _nameController),
              const SizedBox(height: 20),
              _buildLabel("Phone Number"),
              const SizedBox(height: 10),
              _buildTextField("Enter your Phone Number", _phoneController),
              const SizedBox(height: 40),
              Divider(color: const Color.fromRGBO(196, 196, 196, 1)),
              const SizedBox(height: 20),
              _buildSectionTitle("Business Address Details"),
              const SizedBox(height: 20),
              _buildLabel("Pincode"),
              const SizedBox(height: 10),
              _buildTextField("Enter Pincode", _pincodeController),
              const SizedBox(height: 20),
              _buildLabel("Address"),
              const SizedBox(height: 10),
              _buildTextField("Enter Address", _addressController),
              const SizedBox(height: 20),
              _buildLabel("City"),
              const SizedBox(height: 10),
              _buildTextField("Enter City", _cityController),
              const SizedBox(height: 20),
              _buildLabel("State"),
              const SizedBox(height: 10),
              _buildTextField("Enter State", _stateController),
              const SizedBox(height: 20),
              _buildLabel("Country"),
              const SizedBox(height: 10),
              _buildTextField("Enter Country", _countryController),
              const SizedBox(height: 30),
              Divider(color: const Color.fromRGBO(196, 196, 196, 1)),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: _saveProfile,
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(248, 55, 88, 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Save",
                    style: GoogleFonts.montserrat(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Text(
        title,
        style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w600, color: const Color.fromRGBO(0, 0, 0, 1)),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Text(
        label,
        style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w500, color: const Color.fromRGBO(0, 0, 0, 1)),
      ),
    );
  }
}
