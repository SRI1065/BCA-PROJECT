import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProductInfoPage extends StatefulWidget {
  const ProductInfoPage({super.key});

  @override
  State<ProductInfoPage> createState() => _ProductInfoPageState();
}

class _ProductInfoPageState extends State<ProductInfoPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController skuController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController stockController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController dimensionsController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();

  String? category;
  String currency = "₹ INR";
  String? availability;
  String? condition;

  List<String> selectedColors = [];
  List<String> selectedSizes = [];
  List<String> selectedFeatures = [];

  List<Map<String, dynamic>> uploadedImages = [];
  int mainImageIndex = 0;

  bool showSuccess = false;

  // Colors & Sizes
  final List<String> colors = [
    "Red", "Blue", "Green", "Black", "White",
    "Yellow", "Pink", "Purple", "Orange", "Brown"
  ];

  final List<String> sizes = [
    "XS", "S", "M", "L", "XL", "XXL", "One Size", "Custom"
  ];

  // Pick images
  Future<void> pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? files = await picker.pickMultiImage();

    if (files != null) {
      for (var file in files) {
        File img = File(file.path);
        if (await img.length() > 5 * 1024 * 1024) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${file.name} is too large (max 5MB)"))
            );
          }
          continue;
        }
        setState(() {
          uploadedImages.add({
            "file": img,
            "isMain": uploadedImages.isEmpty, // first image is main
          });
        });
      }
    }
  }

  void removeImage(int index) {
    bool wasMain = uploadedImages[index]["isMain"];
    setState(() {
      uploadedImages.removeAt(index);
      if (wasMain && uploadedImages.isNotEmpty) {
        uploadedImages[0]["isMain"] = true;
        mainImageIndex = 0;
      }
    });
  }

  void setMainImage(int index) {
    setState(() {
      for (int i = 0; i < uploadedImages.length; i++) {
        uploadedImages[i]["isMain"] = i == index;
      }
      mainImageIndex = index;
    });
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      final productData = {
        "name": productNameController.text.trim(),
        "description": descriptionController.text,
        "brand": brandController.text,
        "category": category,
        "price": priceController.text,
        "currency": currency,
        "sku": skuController.text,
        "stock": stockController.text,
        "availability": availability,
        "condition": condition,
        "weight": weightController.text,
        "dimensions": dimensionsController.text,
        "tags": tagsController.text,
        "colors": selectedColors,
        "sizes": selectedSizes,
        "features": selectedFeatures,
        "images": uploadedImages,
        "mainImageIndex": mainImageIndex,
        "dateAdded": DateTime.now().toIso8601String(),
      };

      debugPrint("Product Data: $productData");

      setState(() => showSuccess = true);

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            showSuccess = false;
            _formKey.currentState!.reset();
            selectedColors.clear();
            selectedSizes.clear();
            selectedFeatures.clear();
            uploadedImages.clear();
            mainImageIndex = 0;
          });
        }
      });
    }
  }

  Widget buildChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(right: 8, bottom: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: selected ? const Color(0xFFE26119) : const Color(0xFF28373b),
          border: Border.all(color: selected ? const Color(0xFFE26119) : const Color(0xFF4395a3)),
        ),
        child: Text(
          label,
          style: TextStyle(color: selected ? Colors.white : Colors.white70),
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text,
          style: const TextStyle(
              color: Color(0xFFE26119),
              fontSize: 18,
              fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add Product",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF4395a3),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF28373b),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE26119), Color(0xFFF7CE8E)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: const Column(
                    children: [
                      Text("Add Product Details",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),
                      Text("Create a new product listing",
                          style: TextStyle(color: Colors.white70))
                    ],
                  ),
                ),
                if (showSuccess)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE26119),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text("Product added successfully! 🎉",
                        style: TextStyle(color: Colors.white)),
                  ),

                // Basic Information
                const SizedBox(height: 20),
                sectionTitle("📋 Basic Information"),
                TextFormField(
                  controller: productNameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Product Name *",
                    labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                    fillColor: Color(0xFF28373b),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty ? "Enter product name" : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: descriptionController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Product Description",
                    labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                    fillColor: Color(0xFF28373b),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: brandController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Brand",
                    labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                    fillColor: Color(0xFF28373b),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  dropdownColor: const Color(0xFF28373b),
                  value: category,
                  items: [
                    "Electronics",
                    "Clothing & Fashion",
                    "Home & Garden",
                    "Sports & Outdoors",
                    "Health & Beauty",
                    "Books & Media",
                    "Toys & Games",
                    "Automotive",
                    "Food & Beverages",
                    "Other"
                  ]
                      .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(e, style: const TextStyle(color: Colors.white))))
                      .toList(),
                  onChanged: (val) => setState(() => category = val),
                  decoration: const InputDecoration(
                    labelText: "Product Category *",
                    labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                    fillColor: Color(0xFF28373b),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty ? "Select a category" : null,
                  style: const TextStyle(color: Colors.white),
                ),

                // Pricing
                const SizedBox(height: 20),
                sectionTitle("💰 Pricing & Inventory"),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        dropdownColor: const Color(0xFF28373b),
                        value: currency,
                        items: ["₹ INR", "\$ USD", "€ EUR"]
                            .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white))))
                            .toList(),
                        onChanged: (val) => setState(() => currency = val ?? "₹ INR"),
                        decoration: const InputDecoration(
                          labelText: "Currency",
                          labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                          fillColor: Color(0xFF28373b),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                          ),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: "Price *",
                          labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                          fillColor: Color(0xFF28373b),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? "Enter price" : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Stock
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: stockController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: "Stock Quantity",
                          labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                          fillColor: Color(0xFF28373b),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: skuController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: "SKU/Code",
                          labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                          fillColor: Color(0xFF28373b),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Features
                const SizedBox(height: 20),
                sectionTitle("⭐ Product Features"),
                Column(
                  children: [
                    "Featured Product",
                    "On Sale",
                    "Free Shipping",
                    "Warranty Included"
                  ].map((f) {
                    bool selected = selectedFeatures.contains(f);
                    return CheckboxListTile(
                      value: selected,
                      title: Text(f, style: const TextStyle(color: Color(0xFFFEFEFE))),
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            selectedFeatures.add(f);
                          } else {
                            selectedFeatures.remove(f);
                          }
                        });
                      },
                      checkColor: Colors.white,
                      activeColor: const Color(0xFFE26119),
                      tileColor: const Color(0xFF28373b),
                    );
                  }).toList(),
                ),

                // Colors
                const SizedBox(height: 20),
                sectionTitle("🎨 Available Colors"),
                Wrap(
                  children: colors.map((c) {
                    bool selected = selectedColors.contains(c);
                    return buildChip(c, selected, () {
                      setState(() {
                        if (selected) {
                          selectedColors.remove(c);
                        } else {
                          selectedColors.add(c);
                        }
                      });
                    });
                  }).toList(),
                ),

                // Sizes
                const SizedBox(height: 20),
                sectionTitle("📏 Available Sizes"),
                Wrap(
                  children: sizes.map((s) {
                    bool selected = selectedSizes.contains(s);
                    return buildChip(s, selected, () {
                      setState(() {
                        if (selected) {
                          selectedSizes.remove(s);
                        } else {
                          selectedSizes.add(s);
                        }
                      });
                    });
                  }).toList(),
                ),

                // Images
                const SizedBox(height: 20),
                sectionTitle("📷 Product Images"),
                ElevatedButton.icon(
                  onPressed: pickImages,
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text("Upload Images"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE26119),
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: uploadedImages.asMap().entries.map((entry) {
                    int i = entry.key;
                    var img = entry.value;
                    return Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.all(4),
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: img["isMain"]
                                  ? const Color(0xFFE26119)
                                  : const Color(0xFF96775f),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: FileImage(img["file"]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 2,
                          right: 2,
                          child: GestureDetector(
                            onTap: () => removeImage(i),
                            child: const CircleAvatar(
                              radius: 12,
                              backgroundColor: Color(0xFF872e0a),
                              child: Icon(Icons.close, size: 14, color: Colors.white),
                            ),
                          ),
                        ),
                        if (img["isMain"])
                          Positioned(
                            bottom: 2,
                            left: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE26119),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text("MAIN",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold)),
                            ),
                          )
                        else
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: () => setMainImage(i),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text("Set Main",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 10)),
                              ),
                            ),
                          ),
                      ],
                    );
                  }).toList(),
                ),

                // Tags
                const SizedBox(height: 20),
                sectionTitle("🏷️ Product Tags"),
                TextFormField(
                  controller: tagsController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Tags (comma separated)",
                    labelStyle: TextStyle(color: Color(0xFF93cbd5)),
                    hintText: "e.g., electronics, smartphone, wireless",
                    hintStyle: TextStyle(color: Color(0xFF93cbd5)),
                    fillColor: Color(0xFF28373b),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF4395a3), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE26119), width: 2.0),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE26119),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        )),
                    onPressed: submitForm,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Add Product", style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}