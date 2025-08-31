import 'package:flutter/material.dart';

class BusinessListing {
  final String title;
  final String description;
  final String imageUrl;
  final String phoneNumber;

  BusinessListing({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.phoneNumber,
  });
}

class BusinessCategory {
  final String name;
  final IconData icon;

  BusinessCategory({required this.name, required this.icon});
}

class BizzConnectData extends ChangeNotifier {
  final List<BusinessListing> listings = [
    BusinessListing(
      title: 'Rajesh Electronics',
      description: 'Best electronics shop in Chennai',
      imageUrl: 'https://via.placeholder.com/150',
      phoneNumber: '9876543210',
    ),
    BusinessListing(
      title: 'Lakshmi Textiles',
      description: 'Premium sarees and fabrics',
      imageUrl: 'https://via.placeholder.com/150',
      phoneNumber: '9876501234',
    ),
  ];

  final List<BusinessCategory> categories = [
    BusinessCategory(name: 'Electronics', icon: Icons.devices),
    BusinessCategory(name: 'Textiles', icon: Icons.checkroom),
    BusinessCategory(name: 'Groceries', icon: Icons.shopping_basket),
    BusinessCategory(name: 'Restaurants', icon: Icons.restaurant),
  ];
}
