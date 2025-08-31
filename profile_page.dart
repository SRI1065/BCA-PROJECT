import 'package:flutter/material.dart';
import 'info.dart';
import 'product_info.dart';// Import the InfoPage file

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Sample profile data - in a real app, this would come from a database or API
  static const Map<String, dynamic> _profileData = {
    'name': 'John Smith',
    'email': 'john.smith@business.com',
    'phone': '+91 98765 43210',
    'businessType': 'Retail',
    'isSeasonal': true,
    'preferredContact': 'Email',
    'networks': ['LinkedIn', 'Instagram'],
    'marketing': ['Email Campaigns', 'Social Media'],
    'revenueRange': '₹5,00,000 - ₹10,00,000',
    'message': 'Looking forward to expanding our retail business and exploring new marketing opportunities.'
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A192F), // Dark navy background
      appBar: AppBar(
        title: const Text("Business Profile", style: TextStyle(color: Color(0xFF64FFDA))),
        centerTitle: true,
        backgroundColor: const Color(0xFF172A45), // Darker navy
        iconTheme: const IconThemeData(color: Color(0xFF64FFDA)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFF64FFDA)),
            onPressed: () {
              // Navigate to edit page
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Edit functionality not implemented yet"),
                  backgroundColor: Color(0xFF64FFDA),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF172A45), // Lighter navy for container
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF233554), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xFF64FFDA).withOpacity(0.2),
                      child: Text(
                        _profileData['name']!.toString().split(' ').map((e) => e[0]).join().toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64FFDA),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _profileData['name']!.toString(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFCCD6F6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF233554),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _profileData['businessType']!.toString(),
                        style: const TextStyle(
                          color: Color(0xFF8892B0),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Contact Information Section
              _buildSectionHeader("Contact Information"),
              const SizedBox(height: 16),
              _buildInfoCard([
                _buildInfoRow(Icons.email, "Email", _profileData['email']!.toString()),
                _buildInfoRow(Icons.phone, "Phone", _profileData['phone']!.toString()),
                _buildInfoRow(Icons.contact_mail, "Preferred Contact", _profileData['preferredContact']!.toString()),
              ]),
              const SizedBox(height: 24),

              // Business Information Section
              _buildSectionHeader("Business Information"),
              const SizedBox(height: 16),
              _buildInfoCard([
                _buildInfoRow(Icons.business, "Business Type", _profileData['businessType']!.toString()),
                _buildInfoRow(
                    Icons.calendar_today,
                    "Seasonal Business",
                    (_profileData['isSeasonal'] as bool) ? "Yes" : "No"
                ),
                _buildInfoRow(Icons.attach_money, "Revenue Range", _profileData['revenueRange']!.toString()),
              ]),
              const SizedBox(height: 24),

              // Professional Networks Section
              _buildSectionHeader("Professional Networks"),
              const SizedBox(height: 16),
              _buildTagsCard((_profileData['networks'] as List<dynamic>).cast<String>()),
              const SizedBox(height: 24),

              // Marketing Preferences Section
              _buildSectionHeader("Marketing Preferences"),
              const SizedBox(height: 16),
              _buildTagsCard((_profileData['marketing'] as List<dynamic>).cast<String>()),
              const SizedBox(height: 24),

              // Additional Message Section
              if (_profileData['message']!.toString().isNotEmpty) ...[
                _buildSectionHeader("Additional Information"),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF233554),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF8892B0), width: 1),
                  ),
                  child: Text(
                    _profileData['message']!.toString(),
                    style: const TextStyle(
                      color: Color(0xFFCCD6F6),
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF64FFDA),
        onPressed: () {
          // Add functionality for quick actions
          _showQuickActions(context);
        },
        child: const Icon(Icons.add, color: Color(0xFF0A192F)),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF64FFDA),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF233554),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF8892B0), width: 1),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF64FFDA), size: 24),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF8892B0),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFFCCD6F6),
                fontSize: 16,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagsCard(List<String> tags) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF233554),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF8892B0), width: 1),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: tags.map((tag) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF64FFDA).withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF64FFDA)),
          ),
          child: Text(
            tag,
            style: const TextStyle(
              color: Color(0xFF64FFDA),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        )).toList(),
      ),
    );
  }

  void _showQuickActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF172A45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF64FFDA),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Quick Actions",
              style: TextStyle(
                color: Color(0xFF64FFDA),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.share, color: Color(0xFF64FFDA)),
              title: const Text("Share Profile", style: TextStyle(color: Color(0xFFCCD6F6))),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Share functionality not implemented yet"),
                    backgroundColor: Color(0xFF64FFDA),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: Color(0xFF64FFDA)),
              title: const Text("Export Profile", style: TextStyle(color: Color(0xFFCCD6F6))),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Export functionality not implemented yet"),
                    backgroundColor: Color(0xFF64FFDA),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xFF64FFDA)),
              title: const Text("Profile Settings", style: TextStyle(color: Color(0xFFCCD6F6))),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Settings functionality not implemented yet"),
                    backgroundColor: Color(0xFF64FFDA),
                  ),
                );
              },
            ),
            // NEW: Added this button to navigate to the info page
            ListTile(
              leading: const Icon(Icons.info, color: Color(0xFF64FFDA)),
              title: const Text("Add Product Information", style: TextStyle(color: Color(0xFFCCD6F6))),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductInfoPage(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Color(0xFF64FFDA)),
              title: const Text("Add Business Information", style: TextStyle(color: Color(0xFFCCD6F6))),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InfoPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}