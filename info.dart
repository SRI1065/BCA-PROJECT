import 'package:flutter/material.dart';

// Define a custom color scheme
final ThemeData customTheme = ThemeData(
  // Use Material 3
  useMaterial3: true,
  // Define a color scheme from a single seed color
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE26119),
    brightness: Brightness.light,
    primary: const Color(0xFF4395a3),
    onPrimary: Colors.white,
    secondary: const Color(0xFFE26119),
    onSecondary: Colors.white,
    background: const Color(0xFFFEFEFE),
    onBackground: const Color(0xFF28373b),
    surface: const Color(0xFFFEFEFE),
    onSurface: const Color(0xFF28373b),
  ),
  // Customize the AppBar theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF4395a3),
    foregroundColor: Colors.white,
    centerTitle: true,
  ),
  // Customize button themes
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFE26119),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      textStyle: const TextStyle(fontSize: 16),
    ),
  ),
  // Customize the InputDecoration for text fields
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide.none,
    ),
    filled: true,
    fillColor: const Color(0xFFF0F0F0),
    labelStyle: const TextStyle(color: Color(0xFF424242)),
  ),
  // Customize the CheckboxListTile and RadioListTile
  checkboxTheme: CheckboxThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const Color(0xFFE26119);
      }
      return Colors.grey[400];
    }),
  ),
  radioTheme: RadioThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const Color(0xFFE26119);
      }
      return Colors.grey[400];
    }),
  ),
);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Business Contact Form",
      theme: customTheme,
      home: InfoPage(),
    );
  }
}

class InfoPage extends StatefulWidget {
  @override
  _InfoPageState createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  String? selectedBusinessType;
  bool isSeasonal = false;
  String? preferredContact;
  List<String> selectedNetworks = [];
  List<String> selectedMarketing = [];
  String? budgetRange;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Business Contact Form"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                ),
                validator: (value) {
                  if (value == null || !value.contains("@")) {
                    return "Please enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: "Phone Number",
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Business Type",
                ),
                value: selectedBusinessType,
                items: [
                  "Retail",
                  "Service",
                  "Manufacturing",
                  "Other"
                ].map((type) => DropdownMenuItem(
                  value: type,
                  child: Text(type),
                )).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedBusinessType = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text("Is your business seasonal?"),
                value: isSeasonal,
                onChanged: (value) {
                  setState(() {
                    isSeasonal = value;
                  });
                },
                activeColor: const Color(0xFFE26119),
                activeTrackColor: const Color(0xFFF7CE8E),
              ),
              const SizedBox(height: 16),
              Text("Preferred Method of Contact", style: Theme.of(context).textTheme.bodyLarge),
              RadioListTile<String>(
                title: const Text("Email"),
                value: "Email",
                groupValue: preferredContact,
                onChanged: (value) {
                  setState(() {
                    preferredContact = value;
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              RadioListTile<String>(
                title: const Text("Phone"),
                value: "Phone",
                groupValue: preferredContact,
                onChanged: (value) {
                  setState(() {
                    preferredContact = value;
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              const SizedBox(height: 16),
              Text("Professional Networks (Select all that apply)", style: Theme.of(context).textTheme.bodyLarge),
              CheckboxListTile(
                title: const Text("LinkedIn"),
                value: selectedNetworks.contains("LinkedIn"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedNetworks.add("LinkedIn") : selectedNetworks.remove("LinkedIn");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              CheckboxListTile(
                title: const Text("Facebook"),
                value: selectedNetworks.contains("Facebook"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedNetworks.add("Facebook") : selectedNetworks.remove("Facebook");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              CheckboxListTile(
                title: const Text("Instagram"),
                value: selectedNetworks.contains("Instagram"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedNetworks.add("Instagram") : selectedNetworks.remove("Instagram");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              const SizedBox(height: 16),
              Text("Marketing Preferences (Select all that apply)", style: Theme.of(context).textTheme.bodyLarge),
              CheckboxListTile(
                title: const Text("Email Campaigns"),
                value: selectedMarketing.contains("Email Campaigns"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedMarketing.add("Email Campaigns") : selectedMarketing.remove("Email Campaigns");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              CheckboxListTile(
                title: const Text("Social Media"),
                value: selectedMarketing.contains("Social Media"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedMarketing.add("Social Media") : selectedMarketing.remove("Social Media");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              CheckboxListTile(
                title: const Text("Print Media"),
                value: selectedMarketing.contains("Print Media"),
                onChanged: (value) {
                  setState(() {
                    value == true ? selectedMarketing.add("Print Media") : selectedMarketing.remove("Print Media");
                  });
                },
                activeColor: const Color(0xFFE26119),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Annual Revenue Range (₹)",
                ),
                value: budgetRange,
                items: [
                  "Less than ₹1 Lakh",
                  "₹1 Lakh - ₹5 Lakh",
                  "₹5 Lakh - ₹10 Lakh",
                  "₹10 Lakh - ₹50 Lakh",
                  "Above ₹50 Lakh",
                  "Above ₹1 Crore"
                ].map((range) => DropdownMenuItem(
                  value: range,
                  child: Text(range),
                )).toList(),
                onChanged: (value) {
                  setState(() {
                    budgetRange = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: messageController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Message",
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Show a confirmation message
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Form Submitted Successfully!")),
                      );
                      // Navigate back to the previous screen (ProfilePage)
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}