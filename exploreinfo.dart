// exploreinfo.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dotted_border/dotted_border.dart';

// Define the color palette based on the new theme
class AppColors {
  static const Color background = Color(0xFF28373B); // Outer Space
  static const Color primary = Color(0xFFE26119); // Hot Cinnamon
  static const Color cardBackground = Color(0xFF4395A3); // Steel Blue
  static const Color cardBorder = Color(0x4De26119); // Hot Cinnamon with opacity
  static const Color header = Color(0xFFE26119); // Hot Cinnamon
  static const Color text = Color(0xFFFEFEFE); // White
  static const Color textSecondary = Color(0xFF93CBD5); // Sinbad
  static const Color badge = Color(0xFFF7CE8E); // Manhattan
  static const Color darkText = Color(0xFF28373B); // Outer Space for dark text on light backgrounds
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Share Your Product',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: GoogleFonts.roboto().fontFamily,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.header,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.cardBackground, // Changed to cardBackground
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.cardBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.cardBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
          hintStyle: const TextStyle(color: AppColors.textSecondary),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.text, // Changed foreground color
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: const ProductFormScreen(),
    );
  }
}

// A simple data model to hold the form data after submission
class ProductData {
  final String companyName;
  final String contactPerson;
  final String email;
  final String phone;
  final String productName;
  final String category;
  final String description;
  final String offerType;
  final String price;
  final String? website;
  final List<String> tags;
  final File image;

  ProductData({
    required this.companyName,
    required this.contactPerson,
    required this.email,
    required this.phone,
    required this.productName,
    required this.category,
    required this.description,
    required this.offerType,
    required this.price,
    this.website,
    required this.tags,
    required this.image,
  });
}

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // Controllers for text fields
  final _companyNameController = TextEditingController();
  final _contactPersonController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _productNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _websiteController = TextEditingController();
  final _tagsController = TextEditingController();

  // State variables for dropdowns, tags, and image
  String _liveCompanyName = 'Your Business';
  String? _selectedCategory;
  String? _selectedOfferType;
  final List<String> _tags = [];
  XFile? _imageFile;

  // State variables for UI changes
  int _descriptionCharCount = 0;
  bool _isSuccess = false;
  ProductData? _submittedData;

  @override
  void initState() {
    super.initState();
    // Listeners for live updates
    _companyNameController.addListener(() {
      setState(() {
        _liveCompanyName = _companyNameController.text.isEmpty
            ? 'Your Business'
            : _companyNameController.text;
      });
    });
    _descriptionController.addListener(() {
      setState(() {
        _descriptionCharCount = _descriptionController.text.length;
      });
    });
  }

  @override
  void dispose() {
    // Dispose controllers to free up resources
    _companyNameController.dispose();
    _contactPersonController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _productNameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _websiteController.dispose();
    _tagsController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Method to pick an image from the gallery
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final sizeInMb = (await image.length()) / (1024 * 1024);
      if (sizeInMb > 5) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('File size should be less than 5MB')),
          );
        }
        return;
      }
      setState(() {
        _imageFile = image;
      });
    }
  }

  // Method to add a tag
  void _addTag() {
    final tag = _tagsController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag) && _tags.length < 5) {
      setState(() {
        _tags.add(tag);
        _tagsController.clear();
      });
    }
  }

  // Method to remove a tag
  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
  }

  // Method for form submission
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_imageFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please upload a product image.')),
        );
        return;
      }

      final formData = ProductData(
        companyName: _companyNameController.text,
        contactPerson: _contactPersonController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        productName: _productNameController.text,
        category: _selectedCategory!,
        description: _descriptionController.text,
        offerType: _selectedOfferType!,
        price: _priceController.text,
        website: _websiteController.text,
        tags: _tags,
        image: File(_imageFile!.path),
      );

      // Simulate submission delay
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _isSuccess = true;
          _submittedData = formData;
        });
        // Scroll to the success message
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share Your Product'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 20),
            onPressed: () {
              // Edit functionality can be added here
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfilePreview(),
              const SizedBox(height: 20),
              _buildSectionTitle('Contact Information'),
              _buildInfoCard([
                _buildFormField(
                    label: 'Company/Brand Name *',
                    controller: _companyNameController),
                _buildIconRow(
                    icon: Icons.email,
                    label: 'Email',
                    child: _buildTextFormField(
                        controller: _emailController,
                        hint: 'your@email.com',
                        keyboardType: TextInputType.emailAddress)),
                _buildIconRow(
                    icon: Icons.phone_iphone,
                    label: 'Phone',
                    child: _buildTextFormField(
                        controller: _phoneController,
                        hint: '+91 98765 43210',
                        keyboardType: TextInputType.phone)),
                _buildIconRow(
                    icon: Icons.person,
                    label: 'Contact Person',
                    child: _buildTextFormField(
                        controller: _contactPersonController)),
              ]),
              _buildSectionTitle('Business Information'),
              _buildInfoCard([
                _buildIconRow(
                  icon: Icons.business,
                  label: 'Business Type',
                  child: _buildDropdown(
                    value: _selectedCategory,
                    hint: 'Select',
                    items: [
                      'Retail', 'Electronics', 'Fashion', 'Food & Beverages',
                      'Health & Beauty', 'Home & Garden', 'Automotive', 'Services',
                      'Software', 'Education', 'Other'
                    ],
                    onChanged: (value) => setState(() => _selectedCategory = value),
                  ),
                ),
                _buildIconRow(
                  icon: Icons.calendar_today,
                  label: 'Post Type',
                  child: _buildDropdown(
                    value: _selectedOfferType,
                    hint: 'Select',
                    items: [
                      'New Product', 'Special Offer', 'Achievement',
                      'Event', 'Success Story', 'Tips & Advice'
                    ],
                    onChanged: (value) => setState(() => _selectedOfferType = value),
                  ),
                ),
                _buildIconRow(
                    icon: Icons.attach_money,
                    label: 'Price Range',
                    child: _buildTextFormField(
                        controller: _priceController,
                        hint: '₹5,00,000 - 10,00,000',
                        required: false
                    )),
              ]),
              const SizedBox(height: 10),
              _buildFormField(
                  label: 'Product/Service Name *',
                  controller: _productNameController),
              _buildFormField(
                  label: 'Product Description *',
                  controller: _descriptionController,
                  maxLines: 4,
                  maxLength: 500,
                  counter: _buildCharCounter()),
              _buildFormField(
                  label: 'Website/Link (Optional)',
                  controller: _websiteController,
                  required: false,
                  keyboardType: TextInputType.url),
              _buildTagInput(),
              const SizedBox(height: 20),
              _buildImageUploader(),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Text('🚀'),
                  label: const Text('Share My Product'),
                  onPressed: _submitForm,
                ),
              ),
              if (_isSuccess) _buildSuccessMessage(),
              if (_submittedData != null) _buildPreviewSection(_submittedData!),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // Builder methods for different UI components

  Widget _buildProfilePreview() {
    String avatarChar = _liveCompanyName.isNotEmpty
        ? _liveCompanyName[0].toUpperCase()
        : '📦';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary,
            child: Text(
              avatarChar,
              style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            _liveCompanyName,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Chip(
            label: Text(_selectedCategory ?? 'Select Category'),
            backgroundColor: AppColors.badge,
            labelStyle: const TextStyle(fontSize: 12, color: AppColors.darkText), // Changed label color
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildIconRow({required IconData icon, required String label, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 24, height: 24,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6)
            ),
            child: Icon(icon, size: 14, color: AppColors.text),
          ),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(child: Align(alignment: Alignment.centerRight, child: child)),
        ],
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    bool required = true,
  }) {
    return SizedBox(
      height: 40,
      child: TextFormField(
        controller: controller,
        textAlign: TextAlign.end,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14, color: AppColors.text),
        decoration: InputDecoration(
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        ),
        validator: required ? (value) {
          if (value == null || value.isEmpty) {
            return 'Required';
          }
          return null;
        } : null,
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return SizedBox(
      height: 40,
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        hint: Align(alignment: Alignment.centerRight, child: Text(hint, style: const TextStyle(color: AppColors.textSecondary))),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        ),
        dropdownColor: AppColors.cardBackground,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Align(alignment: Alignment.centerRight, child: Text(item)),
          );
        }).toList(),
        onChanged: onChanged,
        validator: (value) => value == null ? 'Required' : null,
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    int? maxLines = 1,
    int? maxLength,
    Widget? counter,
    bool required = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            maxLength: maxLength,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              counter: counter,
            ),
            validator: required ? (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              return null;
            } : null,
          ),
        ],
      ),
    );
  }

  Widget _buildCharCounter() {
    Color color;
    if (_descriptionCharCount > 450) {
      color = Colors.redAccent;
    } else if (_descriptionCharCount > 350) {
      color = Colors.orangeAccent;
    } else {
      color = AppColors.textSecondary;
    }

    return Text(
      '$_descriptionCharCount/500 characters',
      style: TextStyle(fontSize: 12, color: color),
    );
  }

  Widget _buildTagInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tags (Press Enter to add)',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _tagsController,
          decoration: const InputDecoration(
            hintText: 'e.g., premium, organic, handmade',
          ),
          onFieldSubmitted: (value) => _addTag(),
        ),
        if (_tags.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: _tags.map((tag) => Chip(
                label: Text(tag, style: const TextStyle(color: AppColors.darkText)), // Changed text color
                backgroundColor: AppColors.badge, // Changed background color
                deleteIcon: const Icon(Icons.close, size: 14, color: AppColors.darkText), // Changed icon color
                onDeleted: () => _removeTag(tag),
              )).toList(),
            ),
          ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildImageUploader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Upload Product Image/Poster *', style: TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _pickImage,
          child: DottedBorder(
            color: AppColors.primary,
            strokeWidth: 2,
            dashPattern: const [6, 6],
            radius: const Radius.circular(12),
            borderType: BorderType.RRect,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _imageFile == null
                  ? const Column(
                children: [
                  Icon(Icons.camera_alt, size: 32, color: AppColors.primary),
                  SizedBox(height: 10),
                  Text('Tap to upload image', style: TextStyle(fontWeight: FontWeight.w500)),
                  SizedBox(height: 5),
                  Text('Max 5MB', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(_imageFile!.path),
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessMessage() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        children: [
          Text('🎉 Success!', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.text)),
          SizedBox(height: 5),
          Text('Your product has been submitted successfully!', style: TextStyle(fontSize: 14, color: AppColors.text)),
        ],
      ),
    );
  }

  Widget _buildPreviewSection(ProductData data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('📱 Preview', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(data.companyName.isNotEmpty ? data.companyName[0].toUpperCase() : '', style: const TextStyle(color: AppColors.text, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data.companyName, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                      Text(data.contactPerson, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 15),
              Text(data.productName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: AppColors.text)),
              const SizedBox(height: 8),
              Text(data.description, style: const TextStyle(fontSize: 14, color: AppColors.text, height: 1.4)),
              const SizedBox(height: 15),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: [
                  Chip(label: Text(data.category, style: const TextStyle(color: AppColors.darkText)), backgroundColor: AppColors.badge), // Changed chip color
                  Chip(label: Text(data.offerType, style: const TextStyle(color: AppColors.darkText)), backgroundColor: AppColors.badge), // Changed chip color
                  if (data.price.isNotEmpty) Chip(
                    label: Text(data.price, style: const TextStyle(color: AppColors.darkText)), // Changed text color
                    backgroundColor: AppColors.cardBackground,
                    shape: StadiumBorder(side: BorderSide(color: AppColors.primary.withOpacity(0.7))),
                  ),
                ],
              ),
              const Divider(height: 30, color: AppColors.cardBorder),
              _buildPreviewContactRow(Icons.email, data.email),
              _buildPreviewContactRow(Icons.phone, data.phone),
              if (data.website != null && data.website!.isNotEmpty) _buildPreviewContactRow(Icons.language, data.website!, isLink: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewContactRow(IconData icon, String text, {bool isLink = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: isLink ? AppColors.primary : AppColors.textSecondary,
                fontSize: 13,
                decoration: isLink ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
          )
        ],
      ),
    );
  }
}