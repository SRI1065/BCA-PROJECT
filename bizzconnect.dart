import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math'; // For random ID generation
import 'package:url_launcher/url_launcher.dart'; // Allowed package for contact actions.

// DATA_MODEL
class BusinessListing {
  final String id;
  String title; // Business Name
  String description; // Business description/services
  double price; // Representative price or starting price
  String imageUrl; // Business logo/storefront
  String location; // Business address
  String category; // Business category (e.g., Restaurant, Retail)
  DateTime postedDate; // Date listing was added

  BusinessListing({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.location,
    required this.category,
    required this.postedDate,
  });

  BusinessListing copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    String? imageUrl,
    String? location,
    String? category,
    DateTime? postedDate,
  }) {
    return BusinessListing(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      category: category ?? this.category,
      postedDate: postedDate ?? this.postedDate,
    );
  }
}

class BusinessCategory {
  final String name;
  final IconData icon;

  BusinessCategory({required this.name, required this.icon});
}

class BizzConnectData extends ChangeNotifier {
  final List<BusinessCategory> _categories = [
    BusinessCategory(name: 'All', icon: Icons.grid_view), // Added 'All category for filtering
    BusinessCategory(name: 'Manufacturing Materials', icon: Icons.factory),
    BusinessCategory(name: 'Industrial Equipment', icon: Icons.settings),
    BusinessCategory(name: 'Consumer Goods', icon: Icons.shopping_bag),
    BusinessCategory(name: 'Foods and Beverages', icon: Icons.restaurant),
    BusinessCategory(name: 'Pharmaceuticals', icon: Icons.medication),
    BusinessCategory(name: 'Textiles and Apparel', icon: Icons.checkroom),
    BusinessCategory(name: 'Electronics', icon: Icons.devices_other),
    BusinessCategory(name: 'Agriculture', icon: Icons.agriculture),
    BusinessCategory(name: 'Financial Services', icon: Icons.account_balance),
    BusinessCategory(name: 'Logistics and Transportation', icon: Icons.local_shipping),
    BusinessCategory(name: 'Information Technology', icon: Icons.computer),
    BusinessCategory(name: 'Marketing and Advertising', icon: Icons.campaign),
    BusinessCategory(name: 'Consulting', icon: Icons.people),
    BusinessCategory(name: 'Legal Services', icon: Icons.gavel),
    BusinessCategory(name: 'Healthcare', icon: Icons.local_hospital),
  ];

  final List<BusinessListing> _listings = [
    BusinessListing(
      id: 'b1',
      title: 'The Grand Diner',
      description: 'Classic American diner with a modern twist. Breakfast, lunch, and dinner served all day.',
      price: 15.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '123 Main St, New York',
      category: 'Restaurants',
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
    ),
    BusinessListing(
      id: 'b2',
      title: 'Chic Hair Salon',
      description: 'Expert haircuts, coloring, and styling for all hair types. Book your appointment today!',
      price: 60.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '456 Oak Ave, Los Angeles',
      category: 'Salons',
      postedDate: DateTime.now().subtract(const Duration(days: 5)),
    ),
    BusinessListing(
      id: 'b3',
      title: 'Precision Auto Repair',
      description: 'Reliable car repair and maintenance services. Trust us with your vehicle.',
      price: 120.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '789 Pine Ln, Chicago',
      category: 'Repair Shops',
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
    ),
    BusinessListing(
      id: 'b4',
      title: 'Urban Outfitters Store',
      description: 'Trendy clothing, accessories, and home decor for the modern individual.',
      price: 45.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '101 Elm Blvd, Austin',
      category: 'Retail Stores',
      postedDate: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    BusinessListing(
      id: 'b5',
      title: 'Luxury Real Estate Miami',
      description: 'Find your dream home in Miami\'s most exclusive neighborhoods. Experienced agents.',
      price: 750000.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '202 Ocean Dr, Miami',
      category: 'Real Estate',
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
    ),
    BusinessListing(
      id: 'b6',
      title: 'Speedy Oil Change',
      description: 'Quick and efficient oil change services to keep your engine running smoothly.',
      price: 35.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '303 Market St, Boston',
      category: 'Automotive',
      postedDate: DateTime.now().subtract(const Duration(days: 7)),
    ),
    BusinessListing(
      id: 'b7',
      title: 'Legal Counsel Solutions',
      description: 'Comprehensive legal services for individuals and businesses. Consultations available.',
      price: 250.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '404 Court St, Denver',
      category: 'Professional Services',
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
    ),
    BusinessListing(
      id: 'b8',
      title: 'Zen Yoga Studio',
      description: 'Relax and rejuvenate with our variety of yoga classes. All levels welcome.',
      price: 20.00,
      imageUrl: 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
      location: '505 Serenity Way, Seattle',
      category: 'Health & Wellness',
      postedDate: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  String _searchQuery = '';
  String _selectedCategory = 'All'; // Default to 'All'

  List<BusinessListing> get listings {
    List<BusinessListing> filteredListings = _listings.where((BusinessListing listing) {
      final bool matchesSearch = listing.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          listing.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final bool matchesCategory = _selectedCategory == 'All' || listing.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
    return filteredListings;
  }

  List<BusinessCategory> get categories => List<BusinessCategory>.unmodifiable(_categories);
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  void addListing(BusinessListing listing) {
    // This method is kept in the data model for potential future use or internal operations,
    // even if the UI for adding is removed.
    _listings.add(listing);
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String categoryName) {
    _selectedCategory = categoryName;
    notifyListeners();
  }
}

// UI Implementation - Merged Home Page
class BizzConnectHomePage extends StatefulWidget {
  const BizzConnectHomePage({super.key});

  @override
  State<BizzConnectHomePage> createState() => _BizzConnectHomePageState();
}

class _BizzConnectHomePageState extends State<BizzConnectHomePage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // Changed length from 3 to 2
    _tabController.addListener(_handleTabSelection);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection() {
    setState(() {
      // Rebuild the app bar to reflect changes, e.g., actions visibility
    });
  }

  Widget _buildListingsTabContent(BuildContext context) {
    final BizzConnectData bizzConnectData = Provider.of<BizzConnectData>(context);
    final List<BusinessListing> listings = bizzConnectData.listings;
    final List<BusinessCategory> categories = bizzConnectData.categories;

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search businesses...',
              prefixIcon: const Icon(Icons.search, color: Color(0xFFE26119)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: const Color(0xFF93CBD5).withOpacity(0.5), // Changed
              contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
            ),
            onChanged: (String query) {
              bizzConnectData.updateSearchQuery(query);
            },
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: categories.map<Widget>((BusinessCategory category) {
              final bool isSelected = bizzConnectData.selectedCategory == category.name;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilterChip(
                  label: Text(category.name),
                  avatar: Icon(category.icon, size: 18, color: isSelected ? const Color(0xFF28373B) : const Color(0xFF28373B)),
                  selected: isSelected,
                  onSelected: (bool selected) {
                    bizzConnectData.selectCategory(category.name);
                  },
                  selectedColor: const Color(0xFFF7CE8E), // Changed
                  backgroundColor: const Color(0xFF93CBD5), // Changed
                  labelStyle: TextStyle(
                    color: isSelected ? const Color(0xFF28373B) : const Color(0xFF28373B),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  checkmarkColor: const Color(0xFF28373B),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: listings.isEmpty
              ? const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(Icons.business_center_outlined, size: 80, color: Color(0xFF93CBD5)), // Changed
                  SizedBox(height: 16.0),
                  Text(
                    'No businesses found matching your criteria.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18.0, color: Color(0xFF93CBD5)), // Changed
                  ),
                ],
              ),
            ),
          )
              : GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 0.75, // Adjust to fit content well
            ),
            itemCount: listings.length,
            itemBuilder: (BuildContext context, int index) {
              final BusinessListing listing = listings[index];
              return BusinessListingCard(listing: listing);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesTabContent(BuildContext context) {
    final BizzConnectData bizzConnectData = Provider.of<BizzConnectData>(context);
    // Exclude the "All" category from the grid, it's primarily for filtering on Explore screen
    final List<BusinessCategory> categories = bizzConnectData.categories.where((BusinessCategory cat) => cat.name != 'All').toList();

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 1.1,
      ),
      itemCount: categories.length,
      itemBuilder: (BuildContext context, int index) {
        final BusinessCategory category = categories[index];
        return BusinessCategoryCard(
          category: category,
          onTap: () {
            bizzConnectData.selectCategory(category.name);
            _tabController.animateTo(0); // Switch to the "Listings" tab
          },
        );
      },
    );
  }

  // Removed _buildPostAdTabContent and _submitForm methods along with associated form state.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BizzConnect', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFE26119), // Changed
        foregroundColor: Colors.white,
        actions: <Widget>[
          if (_tabController.index == 0) // Show location icon only on Listings tab
            IconButton(
              icon: const Icon(Icons.location_on),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Location filtering coming soon!')),
                );
              },
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const <Tab>[
            Tab(text: 'Listings', icon: Icon(Icons.travel_explore)),
            Tab(text: 'Categories', icon: Icon(Icons.category)),
            // Removed 'Post Ad' tab
          ],
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: <Widget>[
          _buildListingsTabContent(context),
          _buildCategoriesTabContent(context),
          // Removed _buildPostAdTabContent
        ],
      ),
    );
  }
}

class BusinessListingCard extends StatelessWidget {
  final BusinessListing listing;

  const BusinessListingCard({required this.listing, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => BusinessDetailScreen(listing: listing),
          ),
        );
      },
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: Image.network(
                      listing.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                        return const Center(child: Icon(Icons.broken_image, size: 50, color: Color(0xFF93CBD5))); // Changed
                      },
                    ),
                  ),
                  Positioned(
                    top: 8.0,
                    right: 8.0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFF28373B).withOpacity(0.5), // Changed
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Text(
                        listing.category,
                        style: const TextStyle(color: Colors.white, fontSize: 10.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    listing.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                      color: Color(0xFF28373B), // Changed
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6.0),
                  Row(
                    children: <Widget>[
                      Icon(Icons.location_on, size: 14.0, color: const Color(0xFF28373B).withOpacity(0.6)), // Changed
                      const SizedBox(width: 4.0),
                      Expanded(
                        child: Text(
                          listing.location,
                          style: TextStyle(fontSize: 12.0, color: const Color(0xFF28373B).withOpacity(0.6)), // Changed
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    '₹${listing.price.toStringAsFixed(2)}', // Changed to Rupee symbol
                    style: TextStyle(
                      color: const Color(0xFFE26119), // Changed
                      fontWeight: FontWeight.bold,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BusinessDetailScreen extends StatelessWidget {
  final BusinessListing listing;

  const BusinessDetailScreen({required this.listing, super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(listing.title),
        backgroundColor: const Color(0xFFE26119), // Changed
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Image.network(
              listing.imageUrl,
              height: 280.0,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: SizedBox(
                    height: 280.0,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  ),
                );
              },
              errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                return const Center(
                    child: SizedBox(
                        height: 280.0,
                        child: Icon(Icons.broken_image, size: 100, color: Color(0xFF93CBD5)))); // Changed
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    listing.title,
                    style: const TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF28373B), // Changed
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Starting from: ₹${listing.price.toStringAsFixed(2)}', // Changed to Rupee symbol
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFE26119), // Changed
                    ),
                  ),
                  const Divider(height: 32.0),
                  const Text(
                    'About This Business:',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF28373B), // Changed
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    listing.description,
                    style: const TextStyle(fontSize: 16.0, height: 1.5, color: Color(0xFF28373B)), // Changed
                  ),
                  const SizedBox(height: 24.0),
                  _buildDetailRow(Icons.location_on, 'Location: ${listing.location}'),
                  const SizedBox(height: 12.0),
                  _buildDetailRow(Icons.category, 'Category: ${listing.category}'),
                  const SizedBox(height: 12.0),
                  _buildDetailRow(
                      Icons.access_time, 'Listed: ${listing.postedDate.toLocal().toString().split(' ')[0]}'),
                  const SizedBox(height: 32.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      _buildActionButton(
                        context,
                        Icons.call,
                        'Call',
                            () {
                          _launchUrl('tel:+15551234567').catchError((Object error) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Could not make call: $error')),
                            );
                          });
                        },
                      ),
                      _buildActionButton(
                        context,
                        Icons.message,
                        'Message',
                            () {
                          _launchUrl('sms:+15551234567').catchError((Object error) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Could not send message: $error')),
                            );
                          });
                        },
                      ),
                      _buildActionButton(
                        context,
                        Icons.directions,
                        'Directions',
                            () {
                          _launchUrl('https://maps.google.com/?q=${Uri.encodeComponent(listing.location)}')
                              .catchError((Object error) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Could not get directions: $error')),
                            );
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 20.0, color: const Color(0xFFE26119)), // Changed
        const SizedBox(width: 12.0),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16.0, color: Color(0xFF28373B)), // Changed
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String label, VoidCallback onPressed) {
    return Column(
      children: <Widget>[
        RawMaterialButton(
          onPressed: onPressed,
          elevation: 2.0,
          fillColor: const Color(0xFFE26119), // Changed
          padding: const EdgeInsets.all(15.0),
          shape: const CircleBorder(),
          child: Icon(
            icon,
            size: 28.0,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8.0),
        Text(
          label,
          style: const TextStyle(color: Color(0xFFE26119), fontWeight: FontWeight.bold), // Changed
        ),
      ],
    );
  }
}

class BusinessCategoryCard extends StatelessWidget {
  final BusinessCategory category;
  final VoidCallback? onTap;

  const BusinessCategoryCard({required this.category, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 6.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              category.icon,
              size: 55.0,
              color: const Color(0xFFE26119), // Changed
            ),
            const SizedBox(height: 12.0),
            Text(
              category.name,
              style: const TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF28373B), // Changed
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider<BizzConnectData>(
      create: (BuildContext context) => BizzConnectData(),
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          title: 'BizzConnect App',
          theme: ThemeData(
            primarySwatch: const MaterialColor(
              0xFFE26119, // Hot Cinnamon
              <int, Color>{
                50: Color(0xFFFBECE6),
                100: Color(0xFFF7CEB3),
                200: Color(0xFFF0AC86),
                300: Color(0xFFE98959),
                400: Color(0xFFE57138),
                500: Color(0xFFE26119),
                600: Color(0xFFDE5515),
                700: Color(0xFFD94611),
                800: Color(0xFFD4370D),
                900: Color(0xFFCB1F05),
              },
            ),
            scaffoldBackgroundColor: const Color(0xFF93CBD5), // Changed
            visualDensity: VisualDensity.adaptivePlatformDensity,
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFE26119), // Changed
              foregroundColor: Colors.white,
              centerTitle: false,
              elevation: 0,
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Color(0xFFE26119), width: 2.0), // Changed
                borderRadius: BorderRadius.circular(8.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Color(0xFF93CBD5), width: 1.0), // Changed
                borderRadius: BorderRadius.circular(8.0),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.red, width: 1.0),
                borderRadius: BorderRadius.circular(8.0),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.red, width: 2.0),
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
          home: const BizzConnectHomePage(),
        );
      },
    ),
  );
}